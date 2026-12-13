import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';

import '../../../core/widgets/pilot_notice.dart';
import '../../../core/theme/omni_theme_data.dart';
import '../../../core/database/app_database.dart';
import '../../../core/l10n/l10n.dart';
import '../../family_club/data/family_club_repository.dart';
import '../../family_club/presentation/family_club_section.dart';
import '../../onboarding/data/app_settings_repository.dart';
import '../../parent/data/parent_settings_repository.dart';
import '../../parent/domain/parent_auth_controller.dart';
import '../../parent/presentation/parent_dashboard_screen.dart';
import '../../parent/presentation/pin_pad.dart';
import '../../parent/presentation/pin_screen.dart';
import '../../session/app_session.dart';
import '../data/profile_repository.dart';
import '../domain/avatars.dart';
import 'learner_home_screen.dart';

/// Écran d'accueil : choix du profil (sans e-mail) + accès parent.
class ProfileSelectionScreen extends ConsumerWidget {
  const ProfileSelectionScreen({super.key});

  static UsageMode _mode(WidgetRef ref) =>
      ref.read(usageModeProvider).valueOrNull ?? UsageMode.family;

  /// Mode Famille : toujours derrière le PIN (créé au besoin). Modes
  /// Autonome et Classe : Réglages ouverts directement tant qu'aucun PIN
  /// facultatif n'a été ajouté.
  void _openParentArea(BuildContext context, WidgetRef ref) {
    final hasPin = ref.read(parentSettingsProvider).valueOrNull != null;
    final Widget page = hasPin
        ? const PinScreen(mode: PinScreenMode.verify)
        : _mode(ref) == UsageMode.family
            ? const PinScreen(mode: PinScreenMode.setup)
            : const ParentDashboardScreen();
    Navigator.of(context)
        .push(MaterialPageRoute<void>(builder: (_) => page))
        .then((_) => ref.invalidate(familyClubBoardProvider));
  }

  /// Mode Classe : le profil tuteur (qui gère la classe) demande le PIN
  /// quand un PIN a été ajouté.
  Future<bool> _unlockTutor(BuildContext context, WidgetRef ref) async {
    final controller = ref.read(parentAuthProvider.notifier);
    final ok = await showDialog<bool>(
      context: context,
      builder: (dialogContext) => _PinDialog(
        title: context.l10n.classEnterPin,
        submit: controller.submit,
        lockoutSeconds: controller.remainingLockoutSeconds,
      ),
    );
    controller.lock();
    return ok ?? false;
  }

  Future<void> _openProfile(
    BuildContext context,
    WidgetRef ref,
    LearnerProfileRow profile,
  ) async {
    final hasPin = ref.read(parentSettingsProvider).valueOrNull != null;
    if (hasPin &&
        profile.role == LearnerRole.tutor &&
        _mode(ref) == UsageMode.classroom &&
        !await _unlockTutor(context, ref)) {
      return;
    }
    if (!context.mounted) return;
    ref.read(activeProfileIdProvider.notifier).state = profile.profileId;
    await Navigator.of(context).push(
      MaterialPageRoute<void>(
        builder: (_) => LearnerHomeScreen(profileId: profile.profileId),
      ),
    );
    ref.invalidate(familyClubBoardProvider);
  }

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final l10n = context.l10n;
    final profilesAsync = ref.watch(profilesProvider);
    final mode = ref.watch(usageModeProvider).valueOrNull ?? UsageMode.family;
    final areaLabel =
        mode == UsageMode.family ? l10n.parentArea : l10n.settings;
    final areaIcon =
        mode == UsageMode.family ? Icons.lock_outline : Icons.settings_outlined;

    return Scaffold(
      appBar: AppBar(
        title: Text(l10n.appTitle),
        actions: [
          // Texte agrandi : icône + infobulle (même libellé lu), pour que
          // le titre et l'action tiennent sur une ligne à 360 dp.
          if (MediaQuery.textScalerOf(context).scale(1) > 1.3)
            IconButton(
              key: const Key('open_parent_area'),
              tooltip: areaLabel,
              onPressed: () => _openParentArea(context, ref),
              icon: Icon(areaIcon),
            )
          else
            TextButton.icon(
              key: const Key('open_parent_area'),
              onPressed: () => _openParentArea(context, ref),
              icon: Icon(areaIcon),
              label: Text(areaLabel),
            ),
        ],
      ),
      body: SafeArea(
        child: profilesAsync.when(
          loading: () => const Center(child: CircularProgressIndicator()),
          error: (e, _) => Center(child: Text('$e')),
          data: (profiles) => CustomScrollView(
            slivers: [
              SliverPadding(
                padding: const EdgeInsets.fromLTRB(16, 16, 16, 0),
                sliver: SliverToBoxAdapter(
                  child: Text(
                    l10n.whoIsLearning,
                    style: Theme.of(context).textTheme.headlineSmall,
                    textAlign: TextAlign.center,
                  ),
                ),
              ),
              if (profiles.isEmpty)
                SliverPadding(
                  padding: const EdgeInsets.all(32),
                  sliver: SliverToBoxAdapter(
                    child: Text(
                      l10n.noProfilesYet,
                      key: const Key('no_profiles'),
                      textAlign: TextAlign.center,
                    ),
                  ),
                )
              else
                SliverPadding(
                  padding: EdgeInsets.all(context.omni.spacing.l),
                  sliver: SliverToBoxAdapter(
                    child: _ProfileGrid(
                      profiles: profiles,
                      onTap: (profile) => _openProfile(context, ref, profile),
                    ),
                  ),
                ),
              // Club Famille (T4.7) : défi coopératif et mur des exploits.
              // En Mode Classe, l'objectif et les kudos sont dans « Ma Classe ».
              if (mode == UsageMode.family)
                const SliverPadding(
                  padding: EdgeInsets.fromLTRB(16, 0, 16, 16),
                  sliver: SliverToBoxAdapter(child: FamilyClubSection()),
                ),
              // Mention bêta du pilote (TP.2), en pied d'écran.
              const SliverFillRemaining(
                hasScrollBody: false,
                child: Align(
                  alignment: Alignment.bottomCenter,
                  child: PilotNotice(),
                ),
              ),
            ],
          ),
        ),
      ),
    );
  }
}

/// Grille des profils : colonnes d'environ 170 dp, tuiles d'une même
/// rangée à hauteur égale. Le texte agrandi fait grandir les tuiles au lieu
/// d'être réduit.
class _ProfileGrid extends StatelessWidget {
  const _ProfileGrid({required this.profiles, required this.onTap});

  final List<LearnerProfileRow> profiles;
  final ValueChanged<LearnerProfileRow> onTap;

  @override
  Widget build(BuildContext context) {
    final gap = context.omni.spacing.m;
    return LayoutBuilder(
      builder: (context, constraints) {
        final columns = (constraints.maxWidth / 170).floor().clamp(2, 6);
        return Column(
          children: [
            for (var start = 0; start < profiles.length; start += columns)
              Padding(
                padding: EdgeInsets.only(bottom: gap),
                child: IntrinsicHeight(
                  child: Row(
                    crossAxisAlignment: CrossAxisAlignment.stretch,
                    children: [
                      for (var i = start; i < start + columns; i++) ...[
                        if (i > start) SizedBox(width: gap),
                        Expanded(
                          child: i < profiles.length
                              ? _ProfileTile(
                                  profile: profiles[i],
                                  onTap: () => onTap(profiles[i]),
                                )
                              : const SizedBox.shrink(),
                        ),
                      ],
                    ],
                  ),
                ),
              ),
          ],
        );
      },
    );
  }
}

class _ProfileTile extends StatelessWidget {
  const _ProfileTile({required this.profile, required this.onTap});

  final LearnerProfileRow profile;
  final VoidCallback onTap;

  @override
  Widget build(BuildContext context) {
    final omni = context.omni;
    return Card(
      margin: EdgeInsets.zero,
      clipBehavior: Clip.antiAlias,
      child: InkWell(
        key: Key('profile_${profile.profileId}'),
        onTap: onTap,
        child: Padding(
          padding: EdgeInsets.all(omni.spacing.m),
          child: Column(
            mainAxisAlignment: MainAxisAlignment.center,
            children: [
              Container(
                padding: EdgeInsets.all(omni.spacing.s),
                decoration: BoxDecoration(
                  color: omni.palette.primaryContainer,
                  shape: BoxShape.circle,
                ),
                child: Text(
                  Avatars.glyph(profile.avatarId),
                  style: TextStyle(fontSize: omni.avatarLarge),
                ),
              ),
              SizedBox(height: omni.spacing.s),
              Text(
                profile.displayName,
                textAlign: TextAlign.center,
                style: Theme.of(context).textTheme.titleMedium,
              ),
              SizedBox(height: omni.spacing.xs),
              StreakBadge(profileId: profile.profileId),
            ],
          ),
        ),
      ),
    );
  }
}

/// Saisie du PIN dans une boîte de dialogue ; renvoie `true` si accepté.
class _PinDialog extends StatefulWidget {
  const _PinDialog({
    required this.title,
    required this.submit,
    required this.lockoutSeconds,
  });

  final String title;
  final Future<PinCheckResult> Function(String pin) submit;
  final int Function() lockoutSeconds;

  @override
  State<_PinDialog> createState() => _PinDialogState();
}

class _PinDialogState extends State<_PinDialog> {
  String? _error;
  bool _busy = false;

  Future<void> _onPin(String pin) async {
    final l10n = context.l10n;
    setState(() => _busy = true);
    final result = await widget.submit(pin);
    if (!mounted) return;
    if (result == PinCheckResult.accepted) {
      Navigator.pop(context, true);
      return;
    }
    setState(() {
      _busy = false;
      _error = result == PinCheckResult.lockedOut
          ? l10n.tooManyAttempts(widget.lockoutSeconds())
          : l10n.wrongPin;
    });
  }

  @override
  Widget build(BuildContext context) => AlertDialog(
        title: Text(widget.title, textAlign: TextAlign.center),
        content: SingleChildScrollView(
          child: Column(
            mainAxisSize: MainAxisSize.min,
            children: [
              if (_error != null)
                Text(
                  _error!,
                  key: const Key('pin_dialog_error'),
                  style: TextStyle(color: Theme.of(context).colorScheme.error),
                ),
              PinPad(onCompleted: _onPin, enabled: !_busy),
            ],
          ),
        ),
        actions: [
          TextButton(
            onPressed: () => Navigator.pop(context, false),
            child: Text(context.l10n.cancel),
          ),
        ],
      );
}
