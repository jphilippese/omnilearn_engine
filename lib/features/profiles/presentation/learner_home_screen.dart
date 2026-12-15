import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';

import '../../mock_test/data/mock_test_repository.dart';
import '../../mock_test/presentation/mock_test_hub_screen.dart';
import '../../../core/config/feature_flags.dart';
import '../../../core/theme/omni_theme_data.dart';
import '../../family_club/domain/family_club.dart';
import '../../family_club/presentation/family_club_section.dart';
import '../../../core/database/app_database.dart';
import '../../../core/l10n/l10n.dart';
import '../../assessment/data/assessment_repository.dart';
import '../../assessment/domain/concept_assessment.dart';
import '../../../core/widgets/mastery_ring.dart';
import '../../../core/widgets/omni_badge.dart';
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
    this.mockTests = false,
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

  /// Tests blancs proposés (parcours ASVAB avec au moins une forme, TA.2).
  final bool mockTests;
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
      // Parcours dédié (ASVAB…) : le positionnement porte sur le fil
      // principal, il n'est donc pas proposé.
      placementItemIds: needsPlacement &&
              !FeatureFlags.effectiveTrack(profile.learningTrack).isDedicated
          ? await assessments.placementItemIds(profile.ageBand)
          : const [],
      // Tests blancs : ASVAB, et AR seul pour le mode GT (AFCT, TA.3).
      mockTests:
          FeatureFlags.effectiveTrack(profile.learningTrack).isDedicated &&
              (await ref.watch(mockTestRepositoryProvider).availableForms())
                  .isNotEmpty,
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
                padding: EdgeInsets.all(context.omni.spacing.l),
                children: [
                  _Header(profile: profile),
                  SizedBox(height: context.omni.spacing.l),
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
  /// Pictogramme d'abord (l'enfant ne lit pas encore), couleur propre à
  /// chaque activité, libellé en appui pour l'adulte.
  List<Widget> _earlyActions(BuildContext context) {
    final l10n = context.l10n;
    final theme = Theme.of(context);
    final omni = context.omni;
    final p = omni.palette;
    Widget card(
      EarlyActivityKind kind,
      IconData icon,
      String label,
      Color bg,
      Color fg,
    ) =>
        Card(
          color: bg,
          clipBehavior: Clip.antiAlias,
          child: InkWell(
            key: Key('early_${kind.name}'),
            onTap: () => Navigator.of(context).push(
              MaterialPageRoute<void>(
                builder: (_) =>
                    EarlyActivityScreen(profileId: profileId, kind: kind),
              ),
            ),
            child: Padding(
              padding: EdgeInsets.all(omni.spacing.l),
              child: Column(
                children: [
                  Icon(icon, size: omni.avatarLarge, color: fg),
                  SizedBox(height: omni.spacing.s),
                  Text(
                    label,
                    textAlign: TextAlign.center,
                    style: theme.textTheme.headlineSmall?.copyWith(color: fg),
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
      SizedBox(height: omni.spacing.m),
      card(
        EarlyActivityKind.count,
        Icons.looks_one_outlined,
        l10n.earlyCount,
        p.primaryContainer,
        p.onPrimaryContainer,
      ),
      card(
        EarlyActivityKind.compare,
        Icons.balance,
        l10n.earlyCompare,
        p.accentContainer,
        p.onAccentContainer,
      ),
      card(
        EarlyActivityKind.sort,
        Icons.category_outlined,
        l10n.earlySort,
        p.badgeContainer,
        p.onBadgeContainer,
      ),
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
      if (data.mockTests)
        Padding(
          padding: const EdgeInsets.only(bottom: 12),
          child: FilledButton.tonalIcon(
            key: const Key('home_mock_tests'),
            onPressed: () => Navigator.of(context).push(
              MaterialPageRoute<void>(
                builder: (_) => MockTestHubScreen(profileId: profileId),
              ),
            ),
            icon: const Icon(Icons.assignment_outlined),
            label: Text(l10n.mockTests),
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
            color: context.palette.badgeContainer,
            child: Padding(
              padding: EdgeInsets.all(context.omni.spacing.m),
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.stretch,
                children: [
                  Row(
                    children: [
                      Icon(
                        Icons.push_pin,
                        color: context.palette.onBadgeContainer,
                      ),
                      SizedBox(width: context.omni.spacing.s),
                      Expanded(
                        child: Text(
                          l10n.homeAssigned,
                          style: theme.textTheme.titleMedium?.copyWith(
                            color: context.palette.onBadgeContainer,
                          ),
                        ),
                      ),
                    ],
                  ),
                  SizedBox(height: context.omni.spacing.s),
                  for (final a in data.assigned)
                    _ConceptTile(
                      tileKey: Key('assigned_concept_${a.conceptId}'),
                      concept: a.concept,
                      done: a.done,
                      compact: true,
                      onTap: () => _startConcept(context, ref, a.concept),
                    ),
                ],
              ),
            ),
          ),
          SizedBox(height: context.omni.spacing.l),
        ],
        _PathHeader(path: data.path),
        SizedBox(height: context.omni.spacing.s),
        for (final (i, concept) in data.path.indexed)
          _ConceptTile(
            concept: concept,
            current: i == _currentIndex(data.path),
            assigned:
                data.assigned.any((a) => a.conceptId == concept.conceptId),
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

  /// Repère « Tu en es ici » : premier concept du fil non encore maîtrisé.
  static int _currentIndex(List<ConceptProgress> path) => path.indexWhere(
        (c) => c.masteryPct < ConceptAssessment.masteryPassPct,
      );
}

/// En-tête de l'accueil : avatar, salutation.
class _Header extends StatelessWidget {
  const _Header({required this.profile});

  final LearnerProfileRow profile;

  @override
  Widget build(BuildContext context) {
    final omni = context.omni;
    return Column(
      children: [
        Container(
          padding: EdgeInsets.all(omni.spacing.m),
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
          context.l10n.hello(profile.displayName),
          key: const Key('learner_greeting'),
          textAlign: TextAlign.center,
          style: Theme.of(context).textTheme.headlineSmall,
        ),
      ],
    );
  }
}

/// Titre du parcours et résumé « N concepts maîtrisés sur M ».
class _PathHeader extends StatelessWidget {
  const _PathHeader({required this.path});

  final List<ConceptProgress> path;

  @override
  Widget build(BuildContext context) {
    final l10n = context.l10n;
    final theme = Theme.of(context);
    final done = path
        .where((c) => c.masteryPct >= ConceptAssessment.masteryPassPct)
        .length;
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        Text(l10n.homePath, style: theme.textTheme.titleLarge),
        Text(
          l10n.homePathSummary(done, path.length),
          key: const Key('home_path_summary'),
          style: theme.textTheme.bodyMedium?.copyWith(
            color: context.palette.textMuted,
          ),
        ),
      ],
    );
  }
}

/// Étape du fil : anneau de maîtrise, nom localisé, repères (en cours,
/// devoir, maîtrisé), prérequis conseillés et accès à la leçon.
class _ConceptTile extends ConsumerWidget {
  const _ConceptTile({
    required this.concept,
    required this.onTap,
    this.tileKey,
    this.current = false,
    this.assigned = false,
    this.done = false,
    this.compact = false,
    this.onLesson,
  });

  /// Clé de la zone touchable (défaut : `concept_<id>`).
  final Key? tileKey;

  /// Devoir terminé (coche lue « Terminé »).
  final bool done;

  /// Version des devoirs : sans repères ni prérequis.
  final bool compact;

  final ConceptProgress concept;
  final VoidCallback onTap;

  /// Premier concept non maîtrisé du fil (« Tu en es ici »).
  final bool current;

  /// Attribué par un tuteur.
  final bool assigned;

  /// Ouvre la micro-leçon (null : pas de leçon affichable).
  final VoidCallback? onLesson;

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final l10n = context.l10n;
    final theme = Theme.of(context);
    final omni = context.omni;
    final p = omni.palette;
    final locale = ref.watch(appLocaleProvider);
    final mastery = concept.masteryPct.round();
    final mastered = concept.masteryPct >= ConceptAssessment.masteryPassPct;
    final missing =
        compact ? const <ConceptRow>[] : concept.missingPrerequisites;
    final badges = [
      if (done)
        OmniBadge(
          label: l10n.homeAssignedDone,
          icon: Icons.check_circle_outline,
          tone: BadgeTone.success,
        ),
      if (current)
        OmniBadge(
          key: Key('concept_current_${concept.conceptId}'),
          label: l10n.homeYouAreHere,
          icon: Icons.place_outlined,
        ),
      if (assigned)
        OmniBadge(
          label: l10n.homeAssignedBadge,
          icon: Icons.push_pin_outlined,
          tone: BadgeTone.highlight,
        ),
      if (mastered && !compact)
        OmniBadge(
          label: l10n.homeMasteredBadge,
          icon: Icons.verified_outlined,
          tone: BadgeTone.success,
        ),
    ];
    // Texte agrandi : l'anneau passe au-dessus du nom, pour que le texte
    // garde toute la largeur (aucun mot coupé à 360 dp).
    final stacked = MediaQuery.textScalerOf(context).scale(1) > 1.3;
    final ring = MasteryRing(
      percent: concept.masteryPct,
      semanticLabel: l10n.homeMastery(mastery),
    );
    final Widget action = onLesson == null
        ? Icon(Icons.chevron_right, color: p.textMuted)
        : IconButton(
            key: Key('concept_lesson_${concept.conceptId}'),
            tooltip: l10n.lessonOpen,
            icon: const Icon(Icons.menu_book_outlined),
            onPressed: onLesson,
          );
    final Widget info = Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        Text(
          concept.nameFor(locale),
          style: theme.textTheme.titleMedium,
        ),
        if (badges.isNotEmpty) ...[
          SizedBox(height: omni.spacing.xs),
          Wrap(
            spacing: omni.spacing.xs,
            runSpacing: omni.spacing.xs,
            children: badges,
          ),
        ],
        SizedBox(height: omni.spacing.xs),
        Text(
          l10n.homeMastery(mastery),
          style: theme.textTheme.bodySmall?.copyWith(
            color: p.textMuted,
          ),
        ),
        if (missing.isNotEmpty)
          Text(
            l10n.homeRecommendedFirst(
              missing
                  .map(
                    (c) =>
                        LearningItem.decodeI18n(
                          c.nameI18nJson,
                        )[locale.code] ??
                        c.conceptId,
                  )
                  .join(', '),
            ),
            key: Key('concept_hint_${concept.conceptId}'),
            style: theme.textTheme.bodySmall?.copyWith(
              color: p.textMuted,
            ),
          ),
      ],
    );
    return Card(
      // Le concept en cours se détache : contour primaire épais.
      shape: current
          ? RoundedRectangleBorder(
              borderRadius: BorderRadius.circular(omni.radiusCard),
              side: BorderSide(color: p.primary, width: 2),
            )
          : null,
      clipBehavior: Clip.antiAlias,
      child: InkWell(
        key: tileKey ?? Key('concept_${concept.conceptId}'),
        onTap: onTap,
        child: Padding(
          padding: EdgeInsets.symmetric(
            horizontal: omni.spacing.m,
            vertical: omni.spacing.m,
          ),
          child: stacked
              ? Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    Row(children: [ring, const Spacer(), action]),
                    SizedBox(height: omni.spacing.s),
                    info,
                  ],
                )
              : Row(
                  children: [
                    ring,
                    SizedBox(width: omni.spacing.m),
                    Expanded(child: info),
                    action,
                  ],
                ),
        ),
      ),
    );
  }
}
