import '../../../core/database/enums.dart';
import '../../../core/math/number_entry.dart';
import '../../../core/math/rational.dart';
import '../../dimensional_analysis/domain/da_task.dart';
import '../../session/domain/learning_item.dart';

/// Ce que le tuteur doit savoir de l'item en cours : réponse finale et
/// geste attendu à l'étape actuelle (jamais montré à l'enfant).
class TutorExpectation {
  const TutorExpectation({required this.answer, this.currentStep});

  /// Réponse finale (`3/4`, `x = 5`, `25 m/s`).
  final String answer;

  /// Geste attendu à l'étape en cours (`− 5 → 15`, chaîne de facteurs).
  final String? currentStep;

  /// Calcule l'attendu d'un item à l'étape [stepIndex].
  static TutorExpectation of(
    LearningItem item,
    int stepIndex,
    DecimalSeparator separator,
  ) {
    String localized(String canonical) =>
        canonical.replaceAll('.', separator.code).replaceAll('-', '−');

    return switch (item.task) {
      FractionModelItemTask() => TutorExpectation(
          answer: '${item.answer['fraction'] ?? '?'}',
        ),
      StepSolverItemTask(:final task) => () {
          final relation = task.solutionRelation.symbol;
          final steps = task.steps;
          final index = stepIndex.clamp(0, steps.length - 1);
          final step = steps[index];
          final decimal = task.preferDecimal;
          final result = step.expectedResult;
          final op = step.operation.display(separator, preferDecimal: decimal);
          final value = item.answer['value'];
          return TutorExpectation(
            answer: '${task.initial.variable} $relation '
                '${value is String ? _plain(value, separator, decimal) : '?'}',
            currentStep: result == null
                ? op
                : '$op → '
                    '${NumberFormatting.plain(result, separator, preferDecimal: decimal)}',
          );
        }(),
      FormulaItemTask(:final task) => TutorExpectation(
          answer: task.expectedPlain,
          currentStep: task.given == null
              ? null
              : '${task.given!.target} = ${task.given!.expression.toPlain()}'
                  ' → ${task.expectedPlain}',
        ),
      BalanceItemTask(:final task) => TutorExpectation(
          answer: task.plain(task.solution),
        ),
      NumericItemTask(:final task) => TutorExpectation(
          answer: localized(task.answer.toString()),
          currentStep: task.parts.length > 1
              ? localized(
                  task.parts[stepIndex.clamp(0, task.parts.length - 1)].expected
                      .toString(),
                )
              : null,
        ),
      DimensionalAnalysisItemTask(:final task) => TutorExpectation(
          answer: [
            localized('${item.answer['value'] ?? '?'}'),
            _units(task.targetUnits, task.targetPer),
          ].join(' '),
          currentStep: [
            '${localized(task.start.text)} ${_units(task.start.units, task.startPer)}',
            for (final placed in task.solution)
              _factor(task, placed, localized),
          ].join(' × '),
        ),
    };
  }

  static String _plain(String canonical, DecimalSeparator sep, bool decimal) {
    try {
      return NumberFormatting.plain(
        Rational.parse(canonical),
        sep,
        preferDecimal: decimal,
      );
    } on FormatException {
      return canonical;
    }
  }

  static String _units(List<String> units, List<String> per) =>
      per.isEmpty ? units.join('·') : '${units.join('·')}/${per.join('·')}';

  static String _factor(
    DaTask task,
    PlacedFactor placed,
    String Function(String) localized,
  ) {
    final f = task.factors.firstWhere((f) => f.id == placed.factorId);
    final (top, bottom) =
        placed.flipped ? (f.bottom, f.top) : (f.top, f.bottom);
    return '(${localized(top.text)} ${top.units.join('·')} / '
        '${localized(bottom.text)} ${bottom.units.join('·')})';
  }
}

/// Erreur type détectée, vue du tuteur : description, question de guidage
/// et indices gradués à donner oralement.
class MisconceptionGuide {
  const MisconceptionGuide({
    required this.id,
    required this.description,
    required this.tutorQuestion,
    required this.hints,
  });

  final String id;
  final String description;
  final String tutorQuestion;
  final List<String> hints;
}
