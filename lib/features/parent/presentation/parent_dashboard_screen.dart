import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';

import '../../../core/widgets/pilot_notice.dart';
import '../../../core/theme/omni_theme_data.dart';
import '../../family_club/data/family_club_repository.dart';
import '../../family_club/domain/family_club.dart';
import '../../../core/config/feature_flags.dart';
import '../../../core/database/app_database.dart';
import '../../../core/l10n/l10n.dart';
import '../../backup/presentation/backup_screen.dart';
import '../../onboarding/data/app_settings_repository.dart';
import '../../profiles/data/profile_repository.dart';
import '../../profiles/domain/avatars.dart';
import '../../profiles/presentation/profile_editor_screen.dart';
import '../../progress/presentation/progress_screen.dart';
import '../../review/data/review_repository.dart';
import '../../review/presentation/review_preview_screen.dart';
import '../../session/app_session.dart';
import '../data/parent_settings_repository.dart';
import '../domain/parent_auth_controller.dart';
import 'pin_screen.dart';

/// Espace parent (protégé par PIN) : gestion des profils et de la langue.
/// Hors Mode Famille, il s'appelle « Réglages » et le PIN est facultatif.
class ParentDashboardScreen extends ConsumerWidget {
  const ParentDashboardScreen({super.key});

  /// Ajoute le PIN facultatif ; renvoie `true` s'il a été créé.
  static Future<bool> createPin(
    BuildContext context, {
    Future<void> Function()? onPinCreated,
  }) async =>
      await Navigator.of(context).push<bool>(
        MaterialPageRoute<bool>(
          builder: (_) => PinScreen(
            mode: PinScreenMode.setup,
            openDashboard: false,
            onPinCreated: onPinCreated,
          ),
        ),
      ) ??
      false;

  Future<void> _changeMode(
    BuildContext context,
    WidgetRef ref,
    UsageMode mode,
  ) async {
    final settings = ref.read(appSettingsRepositoryProvider);
    final hasPin = ref.read(parentSettingsProvider).valueOrNull != null;
    // Le Mode Famille exige un PIN parent : il est créé d'abord.
    if (mode == UsageMode.family && !hasPin) {
      await createPin(context, onPinCreated: () => settings.setMode(mode));
      return;
    }
    await settings.setMode(mode);
  }

  void _lockAndLeave(BuildContext context, WidgetRef ref) {
    ref.read(parentAuthProvider.notifier).lock();
    Navigator.of(context).maybePop();
  }

  Future<void> _confirmDelete(
    BuildContext context,
    WidgetRef ref,
    LearnerProfileRow profile,
  ) async {
    final l10n = context.l10n;
    final confirmed = await showDialog<bool>(
      context: context,
      builder: (dialogContext) => AlertDialog(
        title: Text(l10n.deleteProfile),
        content: Text(l10n.deleteProfileConfirm(profile.displayName)),
        actions: [
          TextButton(
            onPressed: () => Navigator.pop(dialogContext, false),
            child: Text(l10n.cancel),
          ),
          FilledButton(
            key: const Key('confirm_delete'),
            onPressed: () => Navigator.pop(dialogContext, true),
            child: Text(l10n.delete),
          ),
        ],
      ),
    );
    if (confirmed ?? false) {
      await ref.read(profileRepositoryProvider).delete(profile.profileId);
    }
  }

  void _openEditor(BuildContext context, [LearnerProfileRow? profile]) {
    Navigator.of(context).push(
      MaterialPageRoute<void>(
        builder: (_) => ProfileEditorScreen(existing: profile),
      ),
    );
  }

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final l10n = context.l10n;
    final profiles = ref.watch(profilesProvider).valueOrNull ?? const [];
    final parentLocale = ref.watch(appLocaleProvider);
    final mode = ref.watch(usageModeProvider).valueOrNull ?? UsageMode.family;
    final hasPin = ref.watch(parentSettingsProvider).valueOrNull != null;
    final title = mode == UsageMode.family ? l10n.parentArea : l10n.settings;
    final learners = profiles.where((p) => FamilyClub.takesPart(p.role)).length;
    final goal =
        ref.watch(parentSettingsProvider).valueOrNull?.weeklyFamilyGoal ??
            FamilyClub.defaultWeeklyGoal(learners);
    Future<void> setGoal(int value) =>
        ref.read(familyClubRepositoryProvider).setWeeklyGoal(
              value.clamp(FamilyClub.minGoal, FamilyClub.maxGoal),
            );

    return PopScope(
      onPopInvokedWithResult: (didPop, _) {
        if (didPop) ref.read(parentAuthProvider.notifier).lock();
      },
      child: Scaffold(
        appBar: AppBar(
          title: Text(title),
          actions: [
            IconButton(
              key: const Key('open_backup'),
              tooltip: l10n.backup,
              icon: const Icon(Icons.save_alt),
              onPressed: () => Navigator.of(context).push(
                MaterialPageRoute<void>(builder: (_) => const BackupScreen()),
              ),
            ),
            if (ref.watch(reviewPreviewEnabledProvider))
              IconButton(
                key: const Key('open_review_preview'),
                tooltip: l10n.reviewPreview,
                icon: const Icon(Icons.fact_check_outlined),
                onPressed: () => Navigator.of(context).push(
                  MaterialPageRoute<void>(
                    builder: (_) => const ReviewPreviewScreen(),
                  ),
                ),
              ),
            IconButton(
              key: const Key('lock_parent'),
              tooltip: l10n.lockParentArea,
              icon: const Icon(Icons.lock),
              onPressed: () => _lockAndLeave(context, ref),
            ),
          ],
        ),
        floatingActionButton: FloatingActionButton.extended(
          key: const Key('add_profile'),
          onPressed: () => _openEditor(context),
          icon: const Icon(Icons.person_add),
          label: Text(l10n.addProfile),
        ),
        body: ListView(
          padding: const EdgeInsets.fromLTRB(16, 16, 16, 96),
          children: [
            const PilotNotice(),
            if (!hasPin)
              Card(
                key: const Key('pin_protect_card'),
                child: Padding(
                  padding: const EdgeInsets.all(16),
                  child: Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      Text(
                        l10n.pinProtectTitle,
                        style: Theme.of(context).textTheme.titleMedium,
                      ),
                      const SizedBox(height: 4),
                      Text(l10n.pinProtectInfo),
                      const SizedBox(height: 8),
                      FilledButton.tonalIcon(
                        key: const Key('add_pin'),
                        onPressed: () => createPin(context),
                        icon: const Icon(Icons.lock_outline),
                        label: Text(l10n.pinProtectAction),
                      ),
                    ],
                  ),
                ),
              )
            else if (mode != UsageMode.family)
              Text(l10n.pinProtectDone, key: const Key('pin_protect_done')),
            const SizedBox(height: 16),
            Text(
              l10n.usageMode,
              style: Theme.of(context).textTheme.titleMedium,
            ),
            const SizedBox(height: 8),
            SegmentedButton<UsageMode>(
              key: const Key('usage_mode'),
              segments: [
                for (final m in UsageMode.values)
                  ButtonSegment(value: m, label: Text(l10n.usageModeLabel(m))),
              ],
              selected: {mode},
              onSelectionChanged: (s) => _changeMode(context, ref, s.single),
            ),
            const SizedBox(height: 24),
            // Sans PIN, aucune langue « parent » n'est enregistrée :
            // l'interface suit le premier profil.
            if (hasPin) ...[
              Text(
                l10n.parentLanguage,
                style: Theme.of(context).textTheme.titleMedium,
              ),
              const SizedBox(height: 8),
              SegmentedButton<AppLocale>(
                key: const Key('parent_locale'),
                segments: [
                  for (final locale in FeatureFlags.selectableLocales)
                    ButtonSegment(
                      value: locale,
                      label: Text(l10n.localeLabel(locale)),
                    ),
                ],
                selected: {parentLocale},
                onSelectionChanged: (selection) => ref
                    .read(parentSettingsRepositoryProvider)
                    .setParentLocale(selection.single),
              ),
              const SizedBox(height: 24),
            ],
            // Objectif du défi familial : réglé par pas, sans saisie libre.
            if (mode == UsageMode.family) ...[
              Text(
                l10n.parentWeeklyGoal,
                style: Theme.of(context).textTheme.titleMedium,
              ),
              Row(
                children: [
                  IconButton.outlined(
                    key: const Key('family_goal_less'),
                    tooltip: l10n.parentGoalLess,
                    onPressed: goal > FamilyClub.minGoal
                        ? () => setGoal(goal - FamilyClub.goalStep)
                        : null,
                    icon: const Icon(Icons.remove),
                  ),
                  Expanded(
                    child: Text(
                      l10n.parentWeeklyGoalValue(goal),
                      key: const Key('family_goal_value'),
                      textAlign: TextAlign.center,
                    ),
                  ),
                  IconButton.outlined(
                    key: const Key('family_goal_more'),
                    tooltip: l10n.parentGoalMore,
                    onPressed: goal < FamilyClub.maxGoal
                        ? () => setGoal(goal + FamilyClub.goalStep)
                        : null,
                    icon: const Icon(Icons.add),
                  ),
                ],
              ),
              const SizedBox(height: 24),
            ],
            Text(l10n.profiles, style: Theme.of(context).textTheme.titleMedium),
            for (final profile in profiles)
              Card(
                child: ListTile(
                  key: Key('parent_profile_${profile.profileId}'),
                  leading: Text(
                    Avatars.glyph(profile.avatarId),
                    style: TextStyle(fontSize: context.omni.avatarMedium),
                  ),
                  title: Text(profile.displayName),
                  subtitle: Text(
                    '${l10n.ageBandLabel(profile.ageBand)} · '
                    '${l10n.roleLabel(profile.role)} · '
                    '${l10n.localeLabel(profile.learningLocale)}',
                  ),
                  onTap: () => _openEditor(context, profile),
                  trailing: Row(
                    mainAxisSize: MainAxisSize.min,
                    children: [
                      IconButton(
                        key: Key('progress_${profile.profileId}'),
                        tooltip: l10n.progressOpen,
                        icon: const Icon(Icons.insights_outlined),
                        onPressed: () => Navigator.of(context).push(
                          MaterialPageRoute<void>(
                            builder: (_) => ProgressScreen(profile: profile),
                          ),
                        ),
                      ),
                      IconButton(
                        key: Key('delete_${profile.profileId}'),
                        tooltip: l10n.deleteProfile,
                        icon: const Icon(Icons.delete_outline),
                        onPressed: () => _confirmDelete(context, ref, profile),
                      ),
                    ],
                  ),
                ),
              ),
          ],
        ),
      ),
    );
  }
}
