import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';

import '../../../core/database/enums.dart';
import '../../../core/l10n/l10n.dart';
import '../../session/app_session.dart';
import '../data/mock_test_repository.dart';
import 'mock_test_hub_screen.dart';
import 'mock_test_screen.dart';

final mockReportProvider =
    FutureProvider.autoDispose.family<MockTestReport, String>(
  (ref, runId) => ref.watch(mockTestRepositoryProvider).report(runId),
);

/// Résultat d'un test blanc (TA.2) : score de pratique, erreurs fréquentes,
/// concepts à revoir, et la mention d'estimation (jamais officiel).
class MockTestResultScreen extends ConsumerWidget {
  const MockTestResultScreen({
    super.key,
    required this.profileId,
    required this.runId,
    this.timeUp = false,
  });

  final String profileId;
  final String runId;
  final bool timeUp;

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final l10n = context.l10n;
    final theme = Theme.of(context);
    final code = ref.watch(appLocaleProvider).code;
    String pick(Map<String, String>? texts, String fallback) =>
        texts?[code] ?? texts?['en'] ?? fallback;

    final report = ref.watch(mockReportProvider(runId));
    final track = ref.watch(mockTrackProvider(profileId)).valueOrNull;
    return Scaffold(
      appBar: AppBar(title: Text(l10n.mockResults)),
      body: SafeArea(
        child: switch (report) {
          AsyncData(value: final r) => ListView(
              key: const Key('mock_results'),
              padding: const EdgeInsets.all(16),
              children: [
                Text(
                  r.run.subtest.label(l10n),
                  style: theme.textTheme.titleMedium,
                ),
                if (timeUp)
                  Padding(
                    padding: const EdgeInsets.only(top: 8),
                    child: Text(
                      l10n.mockTimeUp,
                      key: const Key('mock_time_up'),
                    ),
                  ),
                const SizedBox(height: 8),
                Text(
                  l10n.mockScore(
                    r.score.correct,
                    r.score.total,
                    r.score.percent,
                  ),
                  key: const Key('mock_score'),
                  style: theme.textTheme.headlineSmall,
                ),
                // Mention obligatoire, juste sous le score.
                Text(
                  mockDisclaimerFor(l10n, track),
                  key: const Key('mock_disclaimer'),
                  style: theme.textTheme.bodyMedium
                      ?.copyWith(fontWeight: FontWeight.bold),
                ),
                if (track == LearningTrack.afct)
                  Text(
                    l10n.gtOfficialSource,
                    key: const Key('gt_official_source'),
                  ),
                const SizedBox(height: 8),
                if (r.score.unanswered > 0)
                  Text(l10n.mockUnanswered(r.score.unanswered)),
                if (r.timeUsed case final used?)
                  Text(l10n.mockTimeUsed(MockTestScreenClock.format(used))),
                const SizedBox(height: 16),
                if (r.score.conceptsToReview.isEmpty)
                  Text(l10n.mockNoMistakes, key: const Key('mock_perfect'))
                else ...[
                  if (r.score.frequentErrors.isNotEmpty) ...[
                    Text(
                      l10n.mockFrequentErrors,
                      style: theme.textTheme.titleMedium,
                    ),
                    for (final e in r.score.frequentErrors)
                      ListTile(
                        key: Key('mock_error_${e.id}'),
                        leading: const Icon(Icons.lightbulb_outline),
                        title: Text(pick(r.errorTexts[e.id], e.id)),
                        subtitle: Text(l10n.mockErrorCount(e.count)),
                      ),
                    const SizedBox(height: 8),
                  ],
                  Text(
                    l10n.mockConceptsToReview,
                    style: theme.textTheme.titleMedium,
                  ),
                  for (final id in r.score.conceptsToReview)
                    ListTile(
                      key: Key('mock_review_$id'),
                      leading: const Icon(Icons.menu_book_outlined),
                      title: Text(pick(r.conceptNames[id], id)),
                    ),
                ],
                const SizedBox(height: 16),
                FilledButton(
                  key: const Key('mock_back'),
                  style:
                      FilledButton.styleFrom(minimumSize: const Size(48, 48)),
                  onPressed: () => Navigator.of(context).maybePop(),
                  child: Text(l10n.mockBack),
                ),
              ],
            ),
          AsyncError(:final error) => Center(child: Text('$error')),
          _ => const Center(child: CircularProgressIndicator()),
        },
      ),
    );
  }
}
