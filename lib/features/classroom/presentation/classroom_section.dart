import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';

import '../../../core/database/app_database.dart';
import '../../../core/l10n/l10n.dart';
import '../../../core/providers.dart';
import '../../../core/theme/age_style.dart';
import '../../../core/theme/omni_theme_data.dart';
import '../../family_club/domain/family_club.dart';
import '../../family_club/presentation/family_club_section.dart';
import '../../onboarding/data/app_settings_repository.dart';
import '../../profiles/domain/avatars.dart';
import '../../profiles/presentation/profile_editor_screen.dart';
import '../../progress_share/data/progress_share_service.dart';
import '../../progress_share/presentation/import_progress_screen.dart';
import '../../session/app_session.dart';
import '../../tutor/presentation/tutor_path_screen.dart';
import '../data/classroom_repository.dart';
import '../domain/classroom.dart';
import 'assign_concepts_screen.dart';

/// « Dernière séance : … » en jours civils.
String lastSessionLabel(AppLocalizations l10n, DateTime? last, DateTime now) {
  if (last == null) return l10n.classLastNever;
  // Jours civils comparés en UTC : insensible aux changements d'heure.
  final days = DateTime.utc(now.year, now.month, now.day)
      .difference(DateTime.utc(last.year, last.month, last.day))
      .inDays;
  return switch (days) {
    <= 0 => l10n.classLastToday,
    1 => l10n.classLastYesterday,
    final n => l10n.classLastDaysAgo(n),
  };
}

/// « Ma Classe » (T6.2) : en tête de l'accueil d'un profil tuteur.
class ClassroomSection extends ConsumerWidget {
  const ClassroomSection({super.key, required this.tutorId});

  final String tutorId;

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final l10n = context.l10n;
    final theme = Theme.of(context);
    final locale = ref.watch(appLocaleProvider);
    final key = (tutorId, locale);
    final board = ref.watch(classroomBoardProvider(key)).valueOrNull;
    if (board == null) return const SizedBox.shrink();
    final classroom =
        ref.watch(usageModeProvider).valueOrNull == UsageMode.classroom;
    final repo = ref.read(classroomRepositoryProvider);
    void refresh() => ref.invalidate(classroomBoardProvider(key));

    Future<void> setGoal(int value) async {
      await repo.setWeeklyClassGoal(
        tutorId,
        value.clamp(FamilyClub.minGoal, FamilyClub.maxGoal),
      );
      refresh();
    }

    Future<void> assign([LearnerProfileRow? apprentice]) async {
      await Navigator.of(context).push(
        MaterialPageRoute<bool>(
          builder: (_) =>
              AssignConceptsScreen(tutorId: tutorId, apprentice: apprentice),
        ),
      );
      refresh();
    }

    final challenge = board.challenge;
    return Column(
      key: const Key('my_class'),
      crossAxisAlignment: CrossAxisAlignment.stretch,
      children: [
        Text(l10n.classTitle, style: theme.textTheme.titleLarge),
        const SizedBox(height: 8),
        // Objectif collectif : coopératif, jamais de classement.
        Card(
          key: const Key('class_goal'),
          child: Padding(
            padding: const EdgeInsets.all(12),
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.stretch,
              children: [
                Text(l10n.classGoalTitle, style: theme.textTheme.titleSmall),
                const SizedBox(height: 8),
                LinearProgressIndicator(
                  value: challenge.fraction,
                  semanticsLabel: l10n.classGoalTitle,
                  semanticsValue: l10n.classGoalProgress(
                      challenge.progress, challenge.goal),
                ),
                const SizedBox(height: 4),
                Row(
                  children: [
                    IconButton.outlined(
                      key: const Key('class_goal_less'),
                      tooltip: l10n.parentGoalLess,
                      onPressed: challenge.goal > FamilyClub.minGoal
                          ? () => setGoal(challenge.goal - FamilyClub.goalStep)
                          : null,
                      icon: const Icon(Icons.remove),
                    ),
                    Expanded(
                      child: Text(
                        challenge.reached
                            ? l10n.classGoalReached
                            : l10n.classGoalProgress(
                                challenge.progress,
                                challenge.goal,
                              ),
                        key: const Key('class_goal_progress'),
                        textAlign: TextAlign.center,
                      ),
                    ),
                    IconButton.outlined(
                      key: const Key('class_goal_more'),
                      tooltip: l10n.parentGoalMore,
                      onPressed: challenge.goal < FamilyClub.maxGoal
                          ? () => setGoal(challenge.goal + FamilyClub.goalStep)
                          : null,
                      icon: const Icon(Icons.add),
                    ),
                  ],
                ),
              ],
            ),
          ),
        ),
        Wrap(
          spacing: 8,
          runSpacing: 8,
          children: [
            // Mode Classe : le tuteur ajoute lui-même ses apprentis.
            if (classroom)
              FilledButton.tonalIcon(
                key: const Key('add_apprentice'),
                onPressed: () async {
                  await Navigator.of(context).push(
                    MaterialPageRoute<void>(
                      builder: (_) => ProfileEditorScreen(tutor: board.tutor),
                    ),
                  );
                  refresh();
                },
                icon: const Icon(Icons.person_add_alt),
                label: Text(l10n.classAddApprentice),
              ),
            if (board.apprentices.isNotEmpty)
              OutlinedButton.icon(
                key: const Key('assign_class'),
                onPressed: assign,
                icon: const Icon(Icons.push_pin_outlined),
                label: Text(l10n.classAssignAll),
              ),
          ],
        ),
        const SizedBox(height: 8),
        if (board.apprentices.isEmpty)
          Text(
            classroom ? l10n.classNoApprentices : l10n.tutorNoTutees,
            key: const Key('tutor_no_tutees'),
          )
        else
          for (final a in board.apprentices)
            _ApprenticeCard(
              summary: a,
              tutorId: tutorId,
              onAssign: () => assign(a.profile),
              onChanged: refresh,
            ),
        const SizedBox(height: 16),
        _RemoteSection(tutorId: tutorId),
      ],
    );
  }
}

/// Élèves suivis à distance par fichiers `.omniprogress` (T6.3).
class _RemoteSection extends ConsumerWidget {
  const _RemoteSection({required this.tutorId});

  final String tutorId;

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final l10n = context.l10n;
    final theme = Theme.of(context);
    final locale = ref.watch(appLocaleProvider);
    final now = ref.watch(clockProvider)();
    final remote =
        ref.watch(remoteLearnersProvider((tutorId, locale))).valueOrNull ??
            const <RemoteLearner>[];
    return Column(
      key: const Key('remote_section'),
      crossAxisAlignment: CrossAxisAlignment.stretch,
      children: [
        Text(l10n.classRemoteTitle, style: theme.textTheme.titleMedium),
        const SizedBox(height: 8),
        Align(
          alignment: AlignmentDirectional.centerStart,
          child: OutlinedButton.icon(
            key: const Key('import_progress'),
            onPressed: () async {
              await Navigator.of(context).push(
                MaterialPageRoute<void>(
                  builder: (_) => ImportProgressScreen(tutorId: tutorId),
                ),
              );
              ref.invalidate(remoteLearnersProvider);
            },
            icon: const Icon(Icons.file_open_outlined),
            label: Text(l10n.classRemoteImport),
          ),
        ),
        if (remote.isEmpty)
          Padding(
            padding: const EdgeInsets.only(top: 8),
            child: Text(l10n.classRemoteEmpty, key: const Key('remote_empty')),
          ),
        for (final r in remote)
          Builder(
            builder: (context) {
              final s = r.summary;
              final key = s.learnerKey;
              final band = l10n.ageBandLabel(s.ageBand);
              return Card(
                key: Key('remote_$key'),
                child: Padding(
                  padding: const EdgeInsets.all(12),
                  child: Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      Row(
                        children: [
                          Text(
                            Avatars.glyph(s.avatarId),
                            style:
                                TextStyle(fontSize: context.omni.avatarSmall),
                          ),
                          const SizedBox(width: 8),
                          Expanded(
                            child: Text(
                              s.displayName,
                              style: theme.textTheme.titleMedium,
                            ),
                          ),
                          IconButton(
                            key: Key('remote_remove_$key'),
                            tooltip: l10n.classRemoteRemove,
                            icon: const Icon(Icons.delete_outline),
                            onPressed: () async {
                              await ref
                                  .read(progressShareServiceProvider)
                                  .removeRemote(tutorId, key);
                              ref.invalidate(remoteLearnersProvider);
                            },
                          ),
                        ],
                      ),
                      Text(
                        l10n.classRemoteExported(s.exportedAt),
                        style: theme.textTheme.bodySmall,
                      ),
                      Text(
                        r.currentConceptName == null
                            ? l10n.classLevelDone(band)
                            : l10n.classLevel(band, r.currentConceptName!),
                      ),
                      Text(
                        l10n.classMastery(s.globalMasteryPct.round()),
                        key: Key('remote_mastery_$key'),
                      ),
                      Text(l10n.classStreak(s.streakDays)),
                      Text(lastSessionLabel(l10n, s.lastSessionAt, now)),
                      if (s.assignments.isNotEmpty)
                        Text(
                          l10n.classRemoteHomework(
                            s.assignmentsDone,
                            s.assignments.length,
                          ),
                          key: Key('remote_homework_$key'),
                        ),
                      Text(
                        r.misconceptions.isEmpty
                            ? l10n.classNoErrors
                            : l10n.classErrors(
                                r.misconceptions
                                    .take(Classroom.topMisconceptions)
                                    .map((m) => '${m.$1} (×${m.$2})')
                                    .join(' · '),
                              ),
                      ),
                    ],
                  ),
                ),
              );
            },
          ),
      ],
    );
  }
}

/// Carte d'un apprenti : niveau, maîtrise, série, dernière séance, erreurs
/// fréquentes, devoirs et actions (guider, attribuer, kudos).
class _ApprenticeCard extends ConsumerWidget {
  const _ApprenticeCard({
    required this.summary,
    required this.tutorId,
    required this.onAssign,
    required this.onChanged,
  });

  final ApprenticeSummary summary;
  final String tutorId;
  final VoidCallback onAssign;
  final VoidCallback onChanged;

  Future<void> _kudos(BuildContext context, WidgetRef ref) async {
    final l10n = context.l10n;
    final profile = summary.profile;
    final message = await showDialog<KudosMessage>(
      context: context,
      builder: (dialogContext) => SimpleDialog(
        title: Text(l10n.classKudosTitle(profile.displayName)),
        children: [
          for (final m in KudosMessage.values)
            SimpleDialogOption(
              key: Key('class_kudos_${m.code}'),
              onPressed: () => Navigator.pop(dialogContext, m),
              child: Padding(
                padding: const EdgeInsets.symmetric(vertical: 8),
                child: Text('${m.emoji}  ${kudosLabel(l10n, m)}'),
              ),
            ),
        ],
      ),
    );
    if (message == null) return;
    await ref
        .read(classroomRepositoryProvider)
        .sendKudos(tutorId, profile.profileId, message);
    if (!context.mounted) return;
    ScaffoldMessenger.of(context)
      ..hideCurrentSnackBar()
      ..showSnackBar(
        SnackBar(content: Text(l10n.clubKudosSent(profile.displayName))),
      );
    onChanged();
  }

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final l10n = context.l10n;
    final theme = Theme.of(context);
    final locale = ref.watch(appLocaleProvider);
    final now = ref.watch(clockProvider)();
    final profile = summary.profile;
    final band = l10n.ageBandLabel(profile.ageBand);
    final current = summary.currentConcept;
    final id = profile.profileId;
    return Card(
      key: Key('apprentice_$id'),
      child: Padding(
        padding: const EdgeInsets.all(12),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Row(
              children: [
                Text(
                  Avatars.glyph(profile.avatarId),
                  style: TextStyle(fontSize: context.omni.avatarSmall),
                ),
                const SizedBox(width: 8),
                Expanded(
                  child: Text(
                    profile.displayName,
                    style: theme.textTheme.titleMedium,
                  ),
                ),
              ],
            ),
            const SizedBox(height: 4),
            Text(
              current == null
                  ? l10n.classLevelDone(band)
                  : l10n.classLevel(band, current.nameFor(locale)),
              key: Key('apprentice_level_$id'),
            ),
            Text(
              l10n.classMastery(summary.globalMasteryPct.round()),
              key: Key('apprentice_mastery_$id'),
            ),
            Text(
              l10n.classStreak(summary.streakDays),
              key: Key('apprentice_streak_$id'),
            ),
            Text(
              lastSessionLabel(l10n, summary.lastSessionAt, now),
              key: Key('apprentice_last_$id'),
            ),
            Text(
              summary.misconceptions.isEmpty
                  ? l10n.classNoErrors
                  : l10n.classErrors(
                      summary.misconceptions
                          .map((m) => '${m.description} (×${m.count})')
                          .join(' · '),
                    ),
              key: Key('apprentice_errors_$id'),
            ),
            if (summary.assignments.isNotEmpty) ...[
              const SizedBox(height: 4),
              Text(l10n.classAssigned, style: theme.textTheme.titleSmall),
              Wrap(
                spacing: 6,
                runSpacing: 6,
                children: [
                  for (final a in summary.assignments)
                    Chip(
                      key: Key('apprentice_assigned_${id}_${a.conceptId}'),
                      avatar: Icon(
                        a.done ? Icons.check_circle : Icons.push_pin_outlined,
                        size: 18,
                      ),
                      label: Text(a.concept.nameFor(locale)),
                    ),
                ],
              ),
            ],
            const SizedBox(height: 8),
            Wrap(
              spacing: 8,
              runSpacing: 8,
              children: [
                FilledButton.icon(
                  key: Key('tutee_$id'),
                  onPressed: () => Navigator.of(context).push(
                    MaterialPageRoute<void>(
                      // « Guider » : bascule vers l'ambiance de l'élève.
                      builder: (_) => AgeThemeScope(
                        style: AgeStyle.fromBand(profile.ageBand),
                        child:
                            TutorPathScreen(tutorId: tutorId, tutee: profile),
                      ),
                    ),
                  ),
                  icon: const Icon(Icons.school_outlined),
                  label: Text(l10n.tutorGuideOne(profile.displayName)),
                ),
                OutlinedButton.icon(
                  key: Key('assign_$id'),
                  onPressed: onAssign,
                  icon: const Icon(Icons.push_pin_outlined),
                  label: Text(l10n.classAssign),
                ),
                OutlinedButton.icon(
                  key: Key('class_kudos_$id'),
                  onPressed: () => _kudos(context, ref),
                  icon: const Icon(Icons.favorite_border),
                  label: Text(l10n.classKudos),
                ),
              ],
            ),
          ],
        ),
      ),
    );
  }
}
