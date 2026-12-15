import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';

import '../../../core/database/enums.dart';
import '../../../core/l10n/l10n.dart';
import '../data/mock_test_repository.dart';
import '../domain/mock_test.dart';
import 'mock_test_screen.dart';

typedef MockHubData = ({
  List<MockForm> forms,
  Map<(PracticeSubtest, String), MockTestScore> last,
});

final mockHubProvider = FutureProvider.autoDispose
    .family<MockHubData, String>((ref, profileId) async {
  final repo = ref.watch(mockTestRepositoryProvider);
  final forms = await repo.availableForms();
  return (forms: forms, last: await repo.lastScores(profileId, forms));
});

extension MockSubtestLabel on PracticeSubtest {
  String label(AppLocalizations l10n) => switch (this) {
        PracticeSubtest.arithmeticReasoning => l10n.mockSubtestAr,
        PracticeSubtest.mathematicsKnowledge => l10n.mockSubtestMk,
      };
}

/// Choix d'un test blanc (TA.2) : sous-test, forme, chronométré ou non.
class MockTestHubScreen extends ConsumerWidget {
  const MockTestHubScreen({super.key, required this.profileId});

  final String profileId;

  Future<void> _start(
    BuildContext context,
    WidgetRef ref,
    MockForm form,
    MockTestMode mode,
  ) async {
    final runId = await ref
        .read(mockTestRepositoryProvider)
        .start(profileId: profileId, form: form, mode: mode);
    if (!context.mounted) return;
    await Navigator.of(context).push(
      MaterialPageRoute<void>(
        builder: (_) => MockTestScreen(profileId: profileId, runId: runId),
      ),
    );
    ref.invalidate(mockHubProvider(profileId));
  }

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final l10n = context.l10n;
    final theme = Theme.of(context);
    final data = ref.watch(mockHubProvider(profileId));
    return Scaffold(
      appBar: AppBar(title: Text(l10n.mockTests)),
      body: SafeArea(
        child: switch (data) {
          AsyncData(value: final hub) => ListView(
              key: const Key('mock_hub'),
              padding: const EdgeInsets.all(16),
              children: [
                Text(l10n.mockTestsIntro, style: theme.textTheme.bodyLarge),
                const SizedBox(height: 8),
                Text(
                  l10n.mockDisclaimer,
                  key: const Key('mock_disclaimer'),
                  style: theme.textTheme.bodyMedium
                      ?.copyWith(fontWeight: FontWeight.bold),
                ),
                const SizedBox(height: 16),
                if (hub.forms.isEmpty)
                  Text(l10n.mockNoForms, key: const Key('mock_no_forms')),
                for (final subtest in PracticeSubtest.values)
                  if (hub.forms.any((f) => f.subtest == subtest)) ...[
                    Text(subtest.label(l10n),
                        style: theme.textTheme.titleLarge),
                    Text(
                      l10n.mockSubtestInfo(
                        MockTestSpec.questionCount,
                        MockTestSpec.timeLimit(subtest).inMinutes,
                      ),
                      style: theme.textTheme.bodySmall,
                    ),
                    const SizedBox(height: 8),
                    for (final form in hub.forms)
                      if (form.subtest == subtest)
                        _FormCard(
                          form: form,
                          last: hub.last[(form.subtest, form.form)],
                          onStart: (mode) => _start(context, ref, form, mode),
                        ),
                    const SizedBox(height: 16),
                  ],
              ],
            ),
          AsyncError() => Center(child: Text(l10n.mockNoForms)),
          _ => const Center(child: CircularProgressIndicator()),
        },
      ),
    );
  }
}

class _FormCard extends StatelessWidget {
  const _FormCard({
    required this.form,
    required this.last,
    required this.onStart,
  });

  final MockForm form;
  final MockTestScore? last;
  final ValueChanged<MockTestMode> onStart;

  @override
  Widget build(BuildContext context) {
    final l10n = context.l10n;
    final theme = Theme.of(context);
    final id = '${form.subtest.code}_${form.form}';
    return Card(
      child: Padding(
        padding: const EdgeInsets.all(12),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Text(l10n.mockForm(form.form), style: theme.textTheme.titleMedium),
            if (last case final score?)
              Text(
                l10n.mockLastScore(score.correct, score.total),
                key: Key('mock_last_$id'),
                style: theme.textTheme.bodySmall,
              ),
            const SizedBox(height: 8),
            Wrap(
              spacing: 8,
              runSpacing: 8,
              children: [
                FilledButton.icon(
                  key: Key('mock_timed_$id'),
                  onPressed: () => onStart(MockTestMode.timed),
                  icon: const Icon(Icons.timer_outlined),
                  label: Text(l10n.mockStartTimed),
                ),
                OutlinedButton.icon(
                  key: Key('mock_practice_$id'),
                  onPressed: () => onStart(MockTestMode.practice),
                  icon: const Icon(Icons.school_outlined),
                  label: Text(l10n.mockStartPractice),
                ),
              ],
            ),
          ],
        ),
      ),
    );
  }
}
