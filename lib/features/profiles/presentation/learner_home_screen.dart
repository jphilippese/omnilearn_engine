import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';

import '../../../core/database/app_database.dart';
import '../../../core/l10n/l10n.dart';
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
  });

  /// Séance interrompue à reprendre (null = aucune).
  final SessionSnapshot? snapshot;

  /// 1 à 3 révisions espacées dues (FSRS).
  final List<String> warmUpItemIds;
  final ScreenTimeBudget budget;

  /// Concepts du fil accessibles à la tranche d'âge, dans l'ordre.
  final List<ConceptProgress> path;
}

final learnerDashboardProvider =
    FutureProvider.autoDispose.family<LearnerDashboard, String>(
  (ref, profileId) async {
    final repo = ref.watch(learningRepositoryProvider);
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
    final (snapshot, warmUp, used, path) = await (
      repo.loadSnapshot(profileId),
      repo.warmUpItemIds(profileId),
      repo.screenTimeToday(profileId),
      repo.conceptPath(profileId, profile.ageBand),
    ).wait;
    return LearnerDashboard(
      snapshot: snapshot,
      warmUpItemIds: warmUp,
      budget: ScreenTimeBudget(limit: limit, used: used),
      path: path,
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
                      style: const TextStyle(fontSize: 64),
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
                  ...dashboard.when(
                    loading: () => const [
                      Center(child: CircularProgressIndicator()),
                    ],
                    error: (e, _) => [Text('$e')],
                    data: (data) => _actions(context, ref, data),
                  ),
                ],
              ),
      ),
    );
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
        Text(l10n.homePath, style: theme.textTheme.titleMedium),
        const SizedBox(height: 8),
        for (final concept in data.path)
          _ConceptTile(
            concept: concept,
            onTap: () async {
              final ids = await ref
                  .read(learningRepositoryProvider)
                  .practiceItemIds(profileId, concept.conceptId);
              if (ids.isEmpty || !context.mounted) return;
              await _open(
                context,
                ref,
                SessionPlan(mode: SessionMode.practice, itemIds: ids),
              );
            },
          ),
      ],
    ];
  }
}

/// Étape du fil : nom localisé, maîtrise, prérequis conseillés.
class _ConceptTile extends ConsumerWidget {
  const _ConceptTile({required this.concept, required this.onTap});

  final ConceptProgress concept;
  final VoidCallback onTap;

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
        trailing: const Icon(Icons.chevron_right),
      ),
    );
  }
}
