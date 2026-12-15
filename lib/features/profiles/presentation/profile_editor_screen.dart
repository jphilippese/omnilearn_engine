import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';

import '../../../core/theme/omni_theme_data.dart';
import '../../../core/config/feature_flags.dart';
import '../../../core/database/app_database.dart';
import '../../../core/l10n/l10n.dart';
import '../../session/app_session.dart';
import '../data/profile_repository.dart';
import 'track_selector.dart';
import '../domain/avatars.dart';
import '../domain/profile_draft.dart';

/// Création / modification d'un profil (espace parent, ou « Ma Classe »
/// pour ajouter un apprenti en Mode Classe).
class ProfileEditorScreen extends ConsumerStatefulWidget {
  const ProfileEditorScreen({super.key, this.existing, this.tutor});

  final LearnerProfileRow? existing;

  /// Nouvel apprenti d'un tuteur (T6.2) : tranches plus jeunes que le tuteur
  /// (jamais Éveil), rôle apprenant, lié au tuteur à l'enregistrement.
  final LearnerProfileRow? tutor;

  /// Tranches proposées.
  List<AgeBand> get bands {
    final tutor = this.tutor;
    if (tutor == null) return AgeBand.values;
    return [
      for (final b in AgeBand.values)
        // Éveil : accompagné par un adulte, jamais apprenti d'une classe.
        if (b != AgeBand.early3to5 &&
            ProfileDraft.canBeTutoredBy(
              tuteeBand: b,
              tuteeRole: LearnerRole.learner,
              tutorBand: tutor.ageBand,
            ))
          b,
    ];
  }

  @override
  ConsumerState<ProfileEditorScreen> createState() =>
      _ProfileEditorScreenState();
}

class _ProfileEditorScreenState extends ConsumerState<ProfileEditorScreen> {
  late ProfileDraft _draft;
  late final TextEditingController _nameController;
  bool _showErrors = false;
  bool _saving = false;

  @override
  void initState() {
    super.initState();
    final existing = widget.existing;
    final bands = widget.bands;
    _draft = existing != null
        ? ProfileRepository.toDraft(existing)
        : ProfileDraft.initial(
            locale: ref.read(appLocaleProvider),
            ageBand: bands.contains(AgeBand.primary6to10) || bands.isEmpty
                ? AgeBand.primary6to10
                : bands.last,
          );
    _nameController = TextEditingController(text: _draft.displayName);
  }

  @override
  void dispose() {
    _nameController.dispose();
    super.dispose();
  }

  void _update(ProfileDraft draft) => setState(() => _draft = draft);

  Future<void> _save() async {
    final draft = _draft.copyWith(displayName: _nameController.text);
    if (draft.validate().isNotEmpty) {
      setState(() => _showErrors = true);
      return;
    }
    setState(() => _saving = true);
    try {
      final repo = ref.read(profileRepositoryProvider);
      final id = await repo.save(draft);
      if (widget.tutor case final tutor?) {
        await repo.linkTutee(tutor.profileId, id);
      }
      if (mounted) Navigator.of(context).pop();
    } finally {
      if (mounted) setState(() => _saving = false);
    }
  }

  @override
  Widget build(BuildContext context) {
    final l10n = context.l10n;
    final theme = Theme.of(context);
    final nameInvalid = _showErrors &&
        _draft
            .copyWith(displayName: _nameController.text)
            .validate()
            .contains(ProfileValidationError.displayNameInvalid);
    final maxLimit = ProfileDraft.maxDailyLimitFor(_draft.ageBand);
    final otherProfiles = (ref.watch(profilesProvider).valueOrNull ?? const [])
        .where(
          (p) =>
              p.profileId != _draft.profileId &&
              ProfileDraft.canBeTutoredBy(
                tuteeBand: p.ageBand,
                tuteeRole: p.role,
                tutorBand: _draft.ageBand,
              ),
        )
        .toList();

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
        title: Text(
          widget.existing == null ? l10n.addProfile : l10n.editProfile,
        ),
        actions: [
          TextButton.icon(
            key: const Key('save_profile'),
            onPressed: _saving ? null : _save,
            icon: const Icon(Icons.check),
            label: Text(l10n.save),
          ),
        ],
      ),
      body: ListView(
        padding: const EdgeInsets.all(16),
        children: [
          TextField(
            key: const Key('display_name'),
            controller: _nameController,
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
                    key: Key('avatar_${entry.key}'),
                    label: Text(
                      entry.value,
                      style: TextStyle(fontSize: context.omni.avatarSmall),
                    ),
                    selected: _draft.avatarId == entry.key,
                    onSelected: (_) =>
                        _update(_draft.copyWith(avatarId: entry.key)),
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
                for (final band in widget.bands)
                  ChoiceChip(
                    key: Key('age_${band.code}'),
                    label: Text(l10n.ageBandLabel(band)),
                    selected: _draft.ageBand == band,
                    onSelected: (_) => _update(_draft.withAgeBand(band)),
                  ),
              ],
            ),
          ),
          if (_draft.ageBand == AgeBand.early3to5)
            Padding(
              padding: const EdgeInsets.only(top: 8),
              child:
                  Text(l10n.earlyLimitInfo, style: theme.textTheme.bodySmall),
            ),
          if (widget.tutor == null &&
              ProfileDraft.allowedRolesFor(_draft.ageBand).length > 1)
            section(
              l10n.role,
              SegmentedButton<LearnerRole>(
                key: const Key('role'),
                segments: [
                  for (final role
                      in ProfileDraft.allowedRolesFor(_draft.ageBand))
                    ButtonSegment(
                      value: role,
                      label: Text(l10n.roleLabel(role)),
                    ),
                ],
                selected: {_draft.role},
                onSelectionChanged: (s) => _update(
                  _draft.copyWith(
                    role: s.single,
                    tutoredProfileIds:
                        s.single == LearnerRole.tutor ? null : const [],
                  ),
                ),
              ),
            ),
          if (widget.tutor == null &&
              _draft.role == LearnerRole.tutor &&
              otherProfiles.isNotEmpty)
            section(
              l10n.tutoredProfiles,
              Column(
                children: [
                  for (final other in otherProfiles)
                    CheckboxListTile(
                      key: Key('tutor_link_${other.profileId}'),
                      value: _draft.tutoredProfileIds.contains(other.profileId),
                      title: Text(
                        '${Avatars.glyph(other.avatarId)} ${other.displayName}',
                      ),
                      onChanged: (checked) {
                        final ids = [..._draft.tutoredProfileIds]
                          ..remove(other.profileId);
                        if (checked ?? false) ids.add(other.profileId);
                        _update(_draft.copyWith(tutoredProfileIds: ids));
                      },
                    ),
                ],
              ),
            ),
          TrackSelector(
            ageBand: _draft.ageBand,
            selected: _draft.learningTrack,
            section: section,
            onChanged: (t) => _update(_draft.withLearningTrack(t)),
          ),
          section(
            l10n.learningLanguage,
            SegmentedButton<AppLocale>(
              key: const Key('learning_locale'),
              segments: [
                for (final locale in FeatureFlags.selectableLocales)
                  ButtonSegment(
                    value: locale,
                    label: Text(l10n.localeLabel(locale)),
                  ),
              ],
              selected: {_draft.learningLocale},
              onSelectionChanged: (s) =>
                  _update(_draft.withLearningLocale(s.single)),
            ),
          ),
          section(
            l10n.decimalSeparator,
            SegmentedButton<DecimalSeparator>(
              key: const Key('decimal_separator'),
              segments: [
                for (final sep in DecimalSeparator.values)
                  ButtonSegment(value: sep, label: Text(decimalSample(sep))),
              ],
              selected: {_draft.decimalSeparator},
              onSelectionChanged: (s) =>
                  _update(_draft.copyWith(decimalSeparator: s.single)),
            ),
          ),
          if (_draft.role != LearnerRole.early)
            section(
              l10n.interests,
              Wrap(
                spacing: 8,
                runSpacing: 8,
                children: [
                  for (final code in interestCodes)
                    FilterChip(
                      key: Key('interest_$code'),
                      label: Text(l10n.interestLabel(code)),
                      selected: _draft.interests.contains(code),
                      onSelected: (selected) {
                        final list = [..._draft.interests]..remove(code);
                        if (selected) {
                          if (list.length >= ProfileDraft.maxInterests) return;
                          list.add(code);
                        }
                        _update(_draft.copyWith(interests: list));
                      },
                    ),
                ],
              ),
            ),
          section(
            l10n.dailyLimit(_draft.dailyLimitMinutes),
            Slider(
              key: const Key('daily_limit'),
              min: 5,
              max: maxLimit < 60 ? maxLimit.toDouble() : 60,
              divisions: maxLimit < 60 ? 1 : 11,
              value: _draft.dailyLimitMinutes
                  .clamp(5, maxLimit < 60 ? maxLimit : 60)
                  .toDouble(),
              onChanged: (v) =>
                  _update(_draft.copyWith(dailyLimitMinutes: v.round())),
            ),
          ),
          SwitchListTile(
            key: const Key('tts_enabled'),
            contentPadding: EdgeInsets.zero,
            title: Text(l10n.ttsEnabled),
            value: _draft.ttsEnabled,
            onChanged: (v) => _update(_draft.copyWith(ttsEnabled: v)),
          ),
        ],
      ),
    );
  }
}
