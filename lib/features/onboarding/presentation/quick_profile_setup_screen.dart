import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';

import '../../../core/theme/omni_theme_data.dart';
import '../../../core/config/feature_flags.dart';
import '../../../core/database/app_database.dart';
import '../../../core/l10n/l10n.dart';
import '../../profiles/presentation/track_selector.dart';
import '../../profiles/data/profile_repository.dart';
import '../../profiles/domain/avatars.dart';
import '../../profiles/domain/profile_draft.dart';
import '../../profiles/presentation/learner_home_screen.dart';
import '../../session/app_session.dart';
import '../data/app_settings_repository.dart';

/// Création directe, sans code PIN, du profil d'un apprenant autonome
/// ([UsageMode.solo]) ou du tuteur principal ([UsageMode.classroom]).
class QuickProfileSetupScreen extends ConsumerStatefulWidget {
  const QuickProfileSetupScreen({super.key, required this.mode})
      : assert(mode != UsageMode.family);

  final UsageMode mode;

  /// Tranches proposées : 13–14 ans correspond à la tranche Collège.
  static List<AgeBand> bandsFor(UsageMode mode) => mode == UsageMode.solo
      ? const [AgeBand.middle11to14, AgeBand.high15to18, AgeBand.adult]
      : const [AgeBand.high15to18, AgeBand.adult];

  /// Temps quotidien par défaut d'un profil qui se gère seul.
  static const defaultDailyLimit = 60;

  @override
  ConsumerState<QuickProfileSetupScreen> createState() =>
      _QuickProfileSetupScreenState();
}

class _QuickProfileSetupScreenState
    extends ConsumerState<QuickProfileSetupScreen> {
  final _name = TextEditingController();
  late AgeBand _band;
  late AppLocale _locale;
  String _avatar = 'owl';
  LearningTrack _track = LearningTrack.core;
  bool _showErrors = false;
  bool _saving = false;

  bool get _tutor => widget.mode == UsageMode.classroom;

  @override
  void initState() {
    super.initState();
    _band = _tutor ? AgeBand.adult : AgeBand.high15to18;
    _locale = ref.read(appLocaleProvider);
  }

  @override
  void dispose() {
    _name.dispose();
    super.dispose();
  }

  ProfileDraft get _draft => ProfileDraft(
        displayName: _name.text,
        avatarId: _avatar,
        ageBand: _band,
        role: _tutor ? LearnerRole.tutor : LearnerRole.learner,
        learningLocale: _locale,
        decimalSeparator: _locale.defaultDecimalSeparator,
        dailyLimitMinutes: QuickProfileSetupScreen.defaultDailyLimit,
        learningTrack: _tutor || !ProfileDraft.allowsDedicatedTrack(_band)
            ? LearningTrack.core
            : _track,
      );

  Future<void> _save() async {
    final draft = _draft;
    if (draft.validate().isNotEmpty) {
      setState(() => _showErrors = true);
      return;
    }
    setState(() => _saving = true);
    try {
      final id = await ref.read(profileRepositoryProvider).save(draft);
      await ref.read(appSettingsRepositoryProvider).setMode(widget.mode);
      if (!mounted) return;
      ref.read(activeProfileIdProvider.notifier).state = id;
      // L'accueil (désormais la sélection des profils) reste en dessous.
      final navigator = Navigator.of(context)..popUntil((r) => r.isFirst);
      await navigator.push(
        MaterialPageRoute<void>(
          builder: (_) => LearnerHomeScreen(profileId: id),
        ),
      );
    } finally {
      if (mounted) setState(() => _saving = false);
    }
  }

  @override
  Widget build(BuildContext context) {
    final l10n = context.l10n;
    final theme = Theme.of(context);
    final nameInvalid = _showErrors &&
        _draft.validate().contains(ProfileValidationError.displayNameInvalid);
    String bandLabel(AgeBand band) => switch (band) {
          AgeBand.middle11to14 => l10n.setupBand13to14,
          AgeBand.high15to18 => l10n.setupBand15to18,
          _ => l10n.ageBandLabel(band),
        };
    Widget section(String title, Widget child) => Padding(
          padding: const EdgeInsets.only(top: 20),
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              Text(title, style: theme.textTheme.titleSmall),
              const SizedBox(height: 8),
              child,
            ],
          ),
        );

    return Scaffold(
      appBar: AppBar(
        title: Text(_tutor ? l10n.tutorSetupTitle : l10n.soloSetupTitle),
      ),
      body: ListView(
        padding: const EdgeInsets.all(16),
        children: [
          TextField(
            key: const Key('setup_name'),
            controller: _name,
            maxLength: ProfileDraft.maxDisplayNameLength,
            textCapitalization: TextCapitalization.words,
            autocorrect: false,
            enableSuggestions: false,
            decoration: InputDecoration(
              labelText: l10n.displayNameLabel,
              helperText: l10n.displayNameHelper,
              errorText: nameInvalid ? l10n.displayNameRequired : null,
            ),
          ),
          section(
            l10n.avatar,
            Wrap(
              spacing: 8,
              runSpacing: 8,
              children: [
                for (final entry in Avatars.all.entries)
                  ChoiceChip(
                    key: Key('setup_avatar_${entry.key}'),
                    label: Text(
                      entry.value,
                      style: TextStyle(fontSize: context.omni.avatarSmall),
                    ),
                    selected: _avatar == entry.key,
                    onSelected: (_) => setState(() => _avatar = entry.key),
                  ),
              ],
            ),
          ),
          section(
            l10n.ageBand,
            Wrap(
              spacing: 8,
              runSpacing: 8,
              children: [
                for (final band in QuickProfileSetupScreen.bandsFor(
                  widget.mode,
                ))
                  ChoiceChip(
                    key: Key('setup_age_${band.code}'),
                    label: Text(bandLabel(band)),
                    selected: _band == band,
                    onSelected: (_) => setState(() => _band = band),
                  ),
              ],
            ),
          ),
          if (!_tutor)
            TrackSelector(
              ageBand: _band,
              selected: _draft.learningTrack,
              section: section,
              // Parcours dédié en anglais (Sprint A).
              onChanged: (t) => setState(() {
                _track = t;
                if (t.isDedicated) _locale = AppLocale.en;
              }),
            ),
          section(
            l10n.learningLanguage,
            SegmentedButton<AppLocale>(
              key: const Key('setup_locale'),
              segments: [
                for (final locale in FeatureFlags.selectableLocales)
                  ButtonSegment(
                    value: locale,
                    label: Text(l10n.localeLabel(locale)),
                  ),
              ],
              selected: {_locale},
              onSelectionChanged: (s) => setState(() => _locale = s.single),
            ),
          ),
          const SizedBox(height: 24),
          FilledButton.icon(
            key: const Key('setup_start'),
            onPressed: _saving ? null : _save,
            icon: const Icon(Icons.arrow_forward),
            label: Text(l10n.setupStart),
          ),
        ],
      ),
    );
  }
}
