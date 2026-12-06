import '../../../core/content/misconception_ids.dart';
import 'fraction.dart';
import 'fraction_model_task.dart';

/// Motif d'une réponse incorrecte, pour un retour localisé.
enum FractionFeedback {
  correct,

  /// Rien n'est colorié.
  empty,

  /// Bonne valeur mais pas le nombre de parts demandé.
  wrongDenominator,

  /// Erreur type `(a+c)/(b+d)`.
  addedNumeratorsAndDenominators,

  /// Valeur incorrecte (trop ou pas assez colorié).
  tooMuch,
  tooLittle,
}

class FractionModelResult {
  const FractionModelResult({
    required this.submitted,
    required this.feedback,
    this.misconceptionId,
  });

  final Fraction submitted;
  final FractionFeedback feedback;

  /// `attempt_events.detected_misconception_id`.
  final String? misconceptionId;

  bool get isCorrect => feedback == FractionFeedback.correct;
}

/// Corrige la fraction construite par l'apprenant pour une consigne donnée.
abstract final class FractionModelEvaluator {
  static FractionModelResult evaluate(
    FractionModelTask task,
    Fraction submitted,
  ) {
    FractionModelResult result(
      FractionFeedback feedback, [
      String? misconceptionId,
    ]) =>
        FractionModelResult(
          submitted: submitted,
          feedback: feedback,
          misconceptionId: misconceptionId,
        );

    final expected = task.expected;

    if (submitted.numerator == 0 && expected.numerator != 0) {
      return result(FractionFeedback.empty);
    }

    if (submitted.isEquivalentTo(expected)) {
      final requiredDen = switch (task) {
        EquivalentTask(:final targetDenominator) => targetDenominator,
        _ => null,
      };
      if (requiredDen != null && submitted.denominator != requiredDen) {
        return result(FractionFeedback.wrongDenominator);
      }
      return result(FractionFeedback.correct);
    }

    if (task case AddTask(operands: (final a, final b))
        when submitted.isEquivalentTo(a.naiveSum(b))) {
      return result(
        FractionFeedback.addedNumeratorsAndDenominators,
        MisconceptionIds.addNumeratorsAndDenominators,
      );
    }

    return result(
      submitted.value > expected.value
          ? FractionFeedback.tooMuch
          : FractionFeedback.tooLittle,
    );
  }
}
