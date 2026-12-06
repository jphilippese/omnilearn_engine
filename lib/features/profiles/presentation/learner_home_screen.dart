import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';

import '../../../core/theme/omni_theme_data.dart';
import '../../family_club/domain/family_club.dart';
import '../../family_club/presentation/family_club_section.dart';
import '../../../core/database/app_database.dart';
import '../../../core/l10n/l10n.dart';
import '../../assessment/data/assessment_repository.dart';
import '../../classroom/data/classroom_repository.dart';
import '../../classroom/domain/classroom.dart';
import '../../classroom/presentation/classroom_section.dart';
import '../../early/domain/early_activity.dart';
import '../../early/presentation/early_activity_screen.dart';
import '../../lesson/data/lesson_repository.dart';
import '../../lesson/presentation/concept_lesson_screen.dart';
import '../../progress_share/presentation/share_progress_screen.dart';
import '../../session/app_session.dart';
import '../../session/data/learning_repository.dart';
import '../../session/domain/learning_item.dart';
import '../../session/domain/screen_time.dart';
import '../../session/domain/session_plan.dart';
import '../../session/presentation/learning_session_screen.dart';
import '../data/profile_repository.dart';
import '../domain/avatars.dart';

/// Données de l'accueil apprenant, lues en une fois à l'ouverture.
class LearnerDashboard {
  const LearnerDashboard({
    required this.snapshot,
    required this.warmUpItemIds,
    required this.budget,
    this.path = const [],
    this.placementItemIds = const [],
    this.lessonConceptIds = const {},
    this.assigned = const [],
  });

  /// Séance interrompue à reprendre (null = aucune).
  final SessionSnapshot? snapshot;

  /// 1 à 3 révisions espacées dues (FSRS).
  final List<String> warmUpItemIds;
  final ScreenTimeBudget budget;

  /// Concepts du fil accessibles à la tranche d'âge, dans l'ordre.
  final List<ConceptProgress> path;

  /// Test de positionnement proposé à la première séance (vide = non).
  final List<String> placementItemIds;

  /// Concepts dont la micro-leçon est affichable (T5.3).
  final Set<String> lessonConceptIds;

  /// Concepts « À travailler » attribués par un tuteur (T6.2).
  final List<AssignedConcept> assigned;
}

final learnerDashboardProvider =
    FutureProvider.autoDispose.family<LearnerDashboard, String>(
  (ref, profileId) async {
    final repo = ref.watch(learningRepositoryProvider);
    final assessments = ref.watch(assessmentRepositoryProvider);
    final profile =
        await ref.watch(profileRepositoryProvider).findById(profileId);
    final limit = Duration(minutes: profile?.dailyLimitMinutes ?? 15);
    if (profile == null || profile.role == LearnerRole.early) {
      // Éveil : aucune donnée enregistrée, donc ni reprise ni révision.
      return LearnerDashboard(
        snapshot: null,
        warmUpItemIds: const [],
        budget: ScreenTimeBudget(limit: limit, used: Duration.zero),
      );
    }
    final (snapshot, warmUp, used, path, needsPlacement, lessons) = await (
      repo.loadSnapshot(profileId),
      assessments.warmUpItemIds(profileId),
      repo.screenTimeToday(profileId),
      repo.conceptPath(profileId, profile.ageBand),
      assessments.needsPlacement(profileId, profile.ageBand),
      ref.watch(lessonRepositoryProvider).conceptsWithLesson(),
    ).wait;
    return LearnerDashboard(
      snapshot: snapshot,
      warmUpItemIds: warmUp,
      budget: ScreenTimeBudget(limit: limit, used: used),
      path: path,
      assigned: ClassroomRepository.assignmentsIn(profile, path),
      lessonConceptIds: lessons,
      placementItemIds: needsPlacement
          ? await assessments.placementItemIds(profile.ageBand)
          : const [],
    );
  },
);

/// Accueil d'un apprenant, affiché dans SA langue d'apprentissage.
class LearnerHomeScreen extends ConsumerWidget {
  const LearnerHomeScreen({super.key, required this.profileId});

  final String profileId;

  Future<void> _open(
    BuildContext context,
    WidgetRef ref,
    SessionPlan plan, {
    SessionSnapshot? resume,
  }) async {
    await Navigator.of(context).push(
      MaterialPageRoute<void>(
        builder: (_) => LearningSessionScreen(
          profileId: profileId,
          plan: plan,
          resume: resume,
        ),
      ),
    );
    ref.invalidate(learnerDashboardProvider(profileId));
  }

  /// Pré-test → pratique (la micro-leçon d'un nouveau concept s'ouvre
  /// avant la première pratique, T5.3), puis post-test une fois maîtrisé.
  Future<void> _startConcept(
    BuildContext context,
    WidgetRef ref,
    ConceptProgress concept,
  ) async {
    final plan = await ref.read(assessmentRepositoryProvider).conceptPlan(
          profileId,
          concept.conceptId,
          masteryPct: concept.masteryPct,
        );
    if (plan == null || !context.mounted) return;
    await _open(context, ref, plan);
  }

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final l10n = context.l10n;
    final theme = Theme.of(context);
    final profiles = ref.watch(profilesProvider).valueOrNull ?? const [];
    final matches = profiles.where((p) => p.profileId == profileId);
    final profile = matches.isEmpty ? null : matches.first;
    final dashboard = ref.watch(learnerDashboardProvider(profileId));

    return PopScope(
      onPopInvokedWithResult: (didPop, _) {
        if (didPop) ref.read(activeProfileIdProvider.notifier).state = null;
      },
      child: Scaffold(
        appBar: AppBar(
          leading: BackButton(
            key: const Key('back_to_profiles'),
            onPressed: () => Navigator.of(context).maybePop(),
          ),
          title: Text(l10n.appTitle),
        ),
        body: profile == null
            ? const Center(child: CircularProgressIndicator())
            : ListView(
                padding: const EdgeInsets.all(16),
                children: [
                  Center(
                    child: Text(
                      Avatars.glyph(profile.avatarId),
                      style: TextStyle(fontSize: context.omni.avatarLarge),
                    ),
                  ),
                  const SizedBox(height: 8),
                  Text(
                    l10n.hello(profile.displayName),
                    key: const Key('learner_greeting'),
                    textAlign: TextAlign.center,
                    style: theme.textTheme.headlineMedium,
                  ),
                  const SizedBox(height: 16),
                  // Club Famille : encouragements reçus (jamais en Éveil).
                  if (FamilyClub.takesPart(profile.role))
                    KudosInbox(profileId: profile.profileId),
                  // « Ma Classe » en tête de l'accueil d'un tuteur (T6.2) :
                  // il peut guider même quand son propre temps est épuisé,
                  // c'est le temps de l'apprenti guidé qui compte.
                  if (profile.role == LearnerRole.tutor) ...[
                    ClassroomSection(tutorId: profile.profileId),
                    const SizedBox(height: 24),
                  ],
                  ...dashboard.when(
                    loading: () => const [
                      Center(child: CircularProgressIndicator()),
                    ],
                    error: (e, _) => [Text('$e')],
                    data: (data) => profile.role == LearnerRole.early
                        ? _earlyActions(context)
                        : _actions(context, ref, data),
                  ),
                  // Suivi à distance par un tuteur (T6.3), même quand le
                  // temps du jour est épuisé.
                  if (profile.role == LearnerRole.learner)
                    Padding(
                      padding: const EdgeInsets.only(top: 16),
                      child: OutlinedButton.icon(
                        key: const Key('share_progress'),
                        onPressed: () => Navigator.of(context).push(
                          MaterialPageRoute<void>(
                            builder: (_) =>
                                ShareProgressScreen(profileId: profileId),
                          ),
                        ),
                        icon: const Icon(Icons.ios_share),
                        label: Text(l10n.shareProgress),
                      ),
                    ),
                ],
              ),
      ),
    );
  }

  /// Éveil : trois activités accompagnées, sans aucune donnée enregistrée.
  List<Widget> _earlyActions(BuildContext context) {
    final l10n = context.l10n;
    final theme = Theme.of(context);
    Widget card(EarlyActivityKind kind, IconData icon, String label) => Card(
          child: InkWell(
            key: Key('early_${kind.name}'),
            borderRadius: BorderRadius.circular(12),
            onTap: () => Navigator.of(context).push(
              MaterialPageRoute<void>(
                builder: (_) =>
                    EarlyActivityScreen(profileId: profileId, kind: kind),
              ),
            ),
            child: Padding(
              padding: const EdgeInsets.all(20),
              child: Row(
                children: [
                  Icon(icon, size: 48),
                  const SizedBox(width: 16),
                  Expanded(
                    child: Text(label, style: theme.textTheme.headlineSmall),
                  ),
                ],
              ),
            ),
          ),
        );
    return [
      Text(
        l10n.earlyActivities,
        textAlign: TextAlign.center,
        style: theme.textTheme.titleLarge,
      ),
      Text(
        l10n.earlyWithAdult,
        key: const Key('early_with_adult'),
        textAlign: TextAlign.center,
      ),
      const SizedBox(height: 12),
      card(EarlyActivityKind.count, Icons.looks_one_outlined, l10n.earlyCount),
      card(EarlyActivityKind.compare, Icons.balance, l10n.earlyCompare),
      card(EarlyActivityKind.sort, Icons.category_outlined, l10n.earlySort),
    ];
  }

  List<Widget> _actions(
    BuildContext context,
    WidgetRef ref,
    LearnerDashboard data,
  ) {
    final l10n = context.l10n;
    final theme = Theme.of(context);
    if (data.budget.isExhausted) {
      return [
        Card(
          key: const Key('home_time_up'),
          color: theme.colorScheme.secondaryContainer,
          child: ListTile(
            leading: const Icon(Icons.bedtime_outlined),
            title: Text(l10n.homeTimeUp),
          ),
        ),
      ];
    }
    final snapshot = data.snapshot;
    return [
      Text(
        l10n.homeTimeLeft(data.budget.remainingMinutes),
        key: const Key('home_time_left'),
        textAlign: TextAlign.center,
        style: theme.textTheme.bodyMedium,
      ),
      const SizedBox(height: 16),
      if (snapshot != null)
        Padding(
          padding: const EdgeInsets.only(bottom: 12),
          child: FilledButton.icon(
            key: const Key('resume_session'),
            onPressed: () =>
                _open(context, ref, snapshot.plan, resume: snapshot),
            icon: const Icon(Icons.play_arrow),
            label: Text(l10n.homeResume),
          ),
        ),
      if (data.placementItemIds.isNotEmpty && snapshot == null) ...[
        FilledButton.icon(
          key: const Key('start_placement'),
          onPressed: () => _open(
            context,
            ref,
            SessionPlan(
              mode: SessionMode.placement,
              itemIds: data.placementItemIds,
            ),
          ),
          icon: const Icon(Icons.flag_outlined),
          label: Text(l10n.homePlacement),
        ),
        Padding(
          padding: const EdgeInsets.only(top: 4, bottom: 12),
          child: Text(
            l10n.homePlacementSkipInfo,
            textAlign: TextAlign.center,
            style: theme.textTheme.bodySmall,
          ),
        ),
      ],
      if (data.warmUpItemIds.isNotEmpty && snapshot == null)
        Padding(
          padding: const EdgeInsets.only(bottom: 12),
          child: FilledButton.tonalIcon(
            key: const Key('start_warm_up'),
            onPressed: () => _open(
              context,
              ref,
              SessionPlan(
                mode: SessionMode.warmUp,
                itemIds: data.warmUpItemIds,
              ),
            ),
            icon: const Icon(Icons.bolt),
            label: Text(l10n.homeWarmUp(data.warmUpItemIds.length)),
          ),
        ),
      const SizedBox(height: 8),
      if (data.path.isEmpty)
        Text(
          l10n.learnerHomeSoon,
          key: const Key('home_no_content'),
          textAlign: TextAlign.center,
        )
      else ...[
        // Devoirs du tuteur, épinglés en tête du parcours.
        if (data.assigned.isNotEmpty) ...[
          Card(
            key: const Key('assigned_section'),
            color: theme.colorScheme.tertiaryContainer,
            child: Padding(
              padding: const EdgeInsets.all(8),
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.stretch,
                children: [
                  Row(
                    children: [
                      const Icon(Icons.push_pin),
                      const SizedBox(width: 8),
                      Expanded(
                        child: Text(
                          l10n.homeAssigned,
                          style: theme.textTheme.titleMedium,
                        ),
                      ),
                    ],
                  ),
                  for (final a in data.assigned)
                    ListTile(
                      key: Key('assigned_concept_${a.conceptId}'),
                      title: Text(
                        a.concept.nameFor(ref.watch(appLocaleProvider)),
                      ),
                      subtitle: Text(
                        l10n.homeMastery(a.concept.masteryPct.round()),
                      ),
                      trailing: a.done
                          ? Icon(
                              Icons.check_circle,
                              semanticLabel: l10n.homeAssignedDone,
                            )
                          : const Icon(Icons.chevron_right),
                      onTap: () => _startConcept(context, ref, a.concept),
                    ),
                ],
              ),
            ),
          ),
          const SizedBox(height: 8),
        ],
        Text(l10n.homePath, style: theme.textTheme.titleMedium),
        const SizedBox(height: 8),
        for (final concept in data.path)
          _ConceptTile(
            concept: concept,
            onTap: () => _startConcept(context, ref, concept),
            // Leçon consultable à tout moment ; « Passer à la pratique »
            // lance ensuite la séance du concept.
            onLesson: data.lessonConceptIds.contains(concept.conceptId)
                ? () async {
                    final practise = await Navigator.of(context).push(
                      MaterialPageRoute<bool>(
                        builder: (_) => ConceptLessonScreen(
                          profileId: profileId,
                          conceptId: concept.conceptId,
                        ),
                      ),
                    );
                    if (practise == true && context.mounted) {
                      await _startConcept(context, ref, concept);
                    }
                  }
                : null,
          ),
      ],
    ];
  }
}

/// Étape du fil : nom localisé, maîtrise, prérequis conseillés.
class _ConceptTile extends ConsumerWidget {
  const _ConceptTile({
    required this.concept,
    required this.onTap,
    this.onLesson,
  });

  final ConceptProgress concept;
  final VoidCallback onTap;

  /// Ouvre la micro-leçon (null : pas de leçon affichable).
  final VoidCallback? onLesson;

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final l10n = context.l10n;
    final locale = ref.watch(appLocaleProvider);
    final mastery = concept.masteryPct.round();
    final missing = concept.missingPrerequisites;
    return Card(
      child: ListTile(
        key: Key('concept_${concept.conceptId}'),
        onTap: onTap,
        title: Text(concept.nameFor(locale)),
        subtitle: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            const SizedBox(height: 4),
            LinearProgressIndicator(value: mastery / 100),
            const SizedBox(height: 4),
            Text(l10n.homeMastery(mastery)),
            if (missing.isNotEmpty)
              Text(
                l10n.homeRecommendedFirst(
                  missing
                      .map(
                        (c) =>
                            LearningItem.decodeI18n(
                                c.nameI18nJson)[locale.code] ??
                            c.conceptId,
                      )
                      .join(', '),
                ),
                key: Key('concept_hint_${concept.conceptId}'),
                style: Theme.of(context).textTheme.bodySmall,
              ),
          ],
        ),
        trailing: onLesson == null
            ? const Icon(Icons.chevron_right)
            : IconButton(
                key: Key('concept_lesson_${concept.conceptId}'),
                tooltip: l10n.lessonOpen,
                constraints: const BoxConstraints(minWidth: 48, minHeight: 48),
                icon: const Icon(Icons.menu_book_outlined),
                onPressed: onLesson,
              ),
      ),
    );
  }
}
