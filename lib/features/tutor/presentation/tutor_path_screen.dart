import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';

import '../../../core/database/app_database.dart';
import '../../../core/l10n/l10n.dart';
import '../../profiles/data/profile_repository.dart';
import '../../profiles/domain/avatars.dart';
import '../../session/app_session.dart';
import '../../session/data/learning_repository.dart';
import '../../session/domain/screen_time.dart';
import '../../session/domain/session_plan.dart';
import '../../session/presentation/learning_session_screen.dart';

/// Profils qu'un tuteur peut guider.
final tutoredProfilesProvider =
    FutureProvider.autoDispose.family<List<LearnerProfileRow>, String>(
  (ref, tutorId) {
    // Relu quand le parent modifie les liens de tutorat.
    ref.watch(profilesProvider);
    return ref.watch(profileRepositoryProvider).tutoredProfiles(tutorId);
  },
);

/// Parcours et temps d'écran restant de l'enfant guidé.
final _tuteePathProvider = FutureProvider.autoDispose
    .family<(List<ConceptProgress>, ScreenTimeBudget), LearnerProfileRow>(
  (ref, tutee) async {
    final repo = ref.watch(learningRepositoryProvider);
    final (path, used) = await (
      repo.conceptPath(tutee.profileId, tutee.ageBand),
      repo.screenTimeToday(tutee.profileId),
    ).wait;
    return (
      path,
      ScreenTimeBudget(
        limit: Duration(minutes: tutee.dailyLimitMinutes),
        used: used,
      ),
    );
  },
);

/// Mode Tuteur : le tuteur choisit un concept du parcours de l'enfant
/// guidé, puis lance une séance accompagnée.
class TutorPathScreen extends ConsumerWidget {
  const TutorPathScreen({
    super.key,
    required this.tutorId,
    required this.tutee,
  });

  final String tutorId;
  final LearnerProfileRow tutee;

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final l10n = context.l10n;
    final locale = ref.watch(appLocaleProvider);
    final data = ref.watch(_tuteePathProvider(tutee));
    return Scaffold(
      appBar: AppBar(
        title: Text(
          '${Avatars.glyph(tutee.avatarId)} '
          '${l10n.tutorGuideOne(tutee.displayName)}',
        ),
      ),
      body: data.when(
        loading: () => const Center(child: CircularProgressIndicator()),
        error: (e, _) => Center(child: Text('$e')),
        data: (value) {
          final (path, budget) = value;
          if (budget.isExhausted) {
            return Center(
              child: Text(
                l10n.tutorTuteeTimeUp(tutee.displayName),
                key: const Key('tutee_time_up'),
              ),
            );
          }
          if (path.isEmpty) {
            return Center(child: Text(l10n.learnerHomeSoon));
          }
          return ListView(
            padding: const EdgeInsets.all(16),
            children: [
              Text(
                l10n.homeTimeLeft(budget.remainingMinutes),
                textAlign: TextAlign.center,
              ),
              const SizedBox(height: 8),
              for (final concept in path)
                Card(
                  child: ListTile(
                    key: Key('tutor_concept_${concept.conceptId}'),
                    title: Text(concept.nameFor(locale)),
                    subtitle:
                        Text(l10n.homeMastery(concept.masteryPct.round())),
                    trailing: const Icon(Icons.chevron_right),
                    onTap: () async {
                      final ids = await ref
                          .read(learningRepositoryProvider)
                          .practiceItemIds(tutee.profileId, concept.conceptId);
                      if (ids.isEmpty || !context.mounted) return;
                      await Navigator.of(context).push(
                        MaterialPageRoute<void>(
                          builder: (_) => LearningSessionScreen(
                            profileId: tutee.profileId,
                            tutorProfileId: tutorId,
                            plan: SessionPlan(
                              mode: SessionMode.practice,
                              itemIds: ids,
                            ),
                          ),
                        ),
                      );
                      ref.invalidate(_tuteePathProvider(tutee));
                    },
                  ),
                ),
            ],
          );
        },
      ),
    );
  }
}

/// Section « Guider un plus jeune » de l'accueil d'un tuteur.
class TutorSection extends ConsumerWidget {
  const TutorSection({super.key, required this.tutorId});

  final String tutorId;

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final l10n = context.l10n;
    final tutees = ref.watch(tutoredProfilesProvider(tutorId)).valueOrNull;
    if (tutees == null) return const SizedBox.shrink();
    return Column(
      key: const Key('tutor_section'),
      crossAxisAlignment: CrossAxisAlignment.stretch,
      children: [
        const SizedBox(height: 16),
        Text(
          l10n.tutorGuideSection,
          style: Theme.of(context).textTheme.titleMedium,
        ),
        const SizedBox(height: 8),
        if (tutees.isEmpty)
          Text(l10n.tutorNoTutees, key: const Key('tutor_no_tutees'))
        else
          for (final tutee in tutees)
            Card(
              child: ListTile(
                key: Key('tutee_${tutee.profileId}'),
                leading: Text(
                  Avatars.glyph(tutee.avatarId),
                  style: const TextStyle(fontSize: 28),
                ),
                title: Text(l10n.tutorGuideOne(tutee.displayName)),
                trailing: const Icon(Icons.school_outlined),
                onTap: () => Navigator.of(context).push(
                  MaterialPageRoute<void>(
                    builder: (_) =>
                        TutorPathScreen(tutorId: tutorId, tutee: tutee),
                  ),
                ),
              ),
            ),
      ],
    );
  }
}
