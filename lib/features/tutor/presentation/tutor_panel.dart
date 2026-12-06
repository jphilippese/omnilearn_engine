import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';

import '../../../core/database/enums.dart';
import '../../../core/l10n/l10n.dart';
import '../../session/domain/learning_item.dart';
import '../data/tutor_repository.dart';
import '../domain/tutor_guide.dart';

/// Panneau repliable du tuteur, dans SA langue : réponse attendue, geste
/// attendu à l'étape en cours, erreur type détectée, question de guidage et
/// indices gradués à donner oralement.
class TutorPanel extends ConsumerWidget {
  const TutorPanel({
    super.key,
    required this.item,
    required this.stepIndex,
    required this.separator,
    required this.tutorLocale,
    this.misconceptionId,
  });

  final LearningItem item;
  final int stepIndex;
  final DecimalSeparator separator;
  final AppLocale tutorLocale;

  /// Dernière erreur type détectée sur l'item (null = aucune).
  final String? misconceptionId;

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final l10n = context.l10n;
    final theme = Theme.of(context);
    final expectation = TutorExpectation.of(item, stepIndex, separator);
    final id = misconceptionId;
    final guide = id == null
        ? null
        : ref.watch(misconceptionGuideProvider((id, tutorLocale)));

    return Card(
      key: const Key('tutor_panel'),
      color: theme.colorScheme.tertiaryContainer,
      child: ExpansionTile(
        key: const Key('tutor_panel_toggle'),
        leading: const Icon(Icons.school_outlined),
        title: Text(l10n.tutorPanel),
        childrenPadding: const EdgeInsets.fromLTRB(16, 0, 16, 12),
        expandedCrossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Text(
            l10n.tutorExpectedAnswer(expectation.answer),
            key: const Key('tutor_expected_answer'),
          ),
          if (expectation.currentStep case final step?)
            Text(
              l10n.tutorExpectedStep(step),
              key: const Key('tutor_expected_step'),
            ),
          const Divider(),
          if (guide == null)
            Text(l10n.tutorNoError, key: const Key('tutor_no_error'))
          else
            ...guide.when(
              loading: () => const [LinearProgressIndicator()],
              error: (e, _) => [Text('$e')],
              data: (g) => g == null
                  ? [Text(l10n.tutorNoError)]
                  : [
                      Text(
                        l10n.tutorDetectedError(g.description),
                        key: const Key('tutor_detected_error'),
                        style: theme.textTheme.bodyMedium
                            ?.copyWith(fontWeight: FontWeight.bold),
                      ),
                      const SizedBox(height: 4),
                      Text(
                        l10n.tutorAsk(g.tutorQuestion),
                        key: const Key('tutor_question'),
                      ),
                      if (g.hints.isNotEmpty) ...[
                        const SizedBox(height: 4),
                        Text(l10n.tutorHints),
                        for (final (i, hint) in g.hints.indexed)
                          Text(
                            '${i + 1}. $hint',
                            key: Key('tutor_hint_${i + 1}'),
                          ),
                      ],
                    ],
            ),
        ],
      ),
    );
  }
}
