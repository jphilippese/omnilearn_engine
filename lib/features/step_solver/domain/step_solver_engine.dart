import '../../../core/content/misconception_ids.dart';
import '../../../core/math/number_entry.dart';
import '../../../core/math/rational.dart';
import 'linear_equation.dart';
import 'step_solver_task.dart';

/// Phase d'une étape : choisir l'opération, puis calculer le résultat.
enum StepPhase {
  operation('operation'),
  result('result'),
  done('done');

  const StepPhase(this.code);

  final String code;

  static StepPhase fromCode(String code) => values.firstWhere(
        (p) => p.code == code,
        orElse: () => throw FormatException('Phase inconnue : $code'),
      );
}

/// Diagnostic d'une soumission.
enum StepFeedback {
  /// Opération correcte : passer au calcul du résultat.
  operationAccepted,

  /// Résultat correct : étape suivante.
  stepCompleted,

  /// Dernière étape réussie : inconnue isolée.
  solved,

  /// Bloc incomplet (opérateur ou nombre manquant).
  incomplete,

  /// Même opération au lieu de l'opération réciproque (`+5` au lieu de `−5`).
  inverseOperation,

  /// Bon opérateur, mauvais nombre.
  wrongOperand,

  /// Opération valide mais qui n'isole pas l'inconnue à cette étape.
  notStrategic,

  /// `× 0` ou `÷ 0`.
  zeroOperand,

  /// Le membre de droite n'a pas été modifié.
  oneSideOnly,

  /// `3x = 15 → x = 12` : coefficient soustrait au lieu de diviser.
  divideAsSubtract,

  /// Inéquation : × ou ÷ par un négatif sans inverser le sens.
  inequalityNotFlipped,

  /// Inéquation : sens choisi incorrect (autre cas).
  wrongRelation,

  /// Erreur de calcul non classée.
  wrongResult;

  bool get isCorrect =>
      this == operationAccepted || this == stepCompleted || this == solved;
}

/// Soumission évaluée, à journaliser dans `attempt_events`.
class StepSolverAttempt {
  const StepSolverAttempt({
    required this.stepId,
    required this.phase,
    required this.submitted,
    required this.feedback,
    required this.hintLevel,
    this.misconceptionId,
  });

  final String stepId;
  final StepPhase phase;

  /// `submitted_blocks_json` : blocs assemblés (forme canonique).
  final Map<String, Object?> submitted;
  final StepFeedback feedback;
  final String? misconceptionId;

  /// Niveau d'indice consulté au moment de la soumission (0–3).
  final int hintLevel;

  bool get isCorrect => feedback.isCorrect;
}

/// État immuable et sérialisable d'une résolution (reprise instantanée).
class StepSolverState {
  const StepSolverState({
    this.stepIndex = 0,
    this.phase = StepPhase.operation,
    this.selectedOperator,
    this.operand = NumberEntry.empty,
    this.result = NumberEntry.empty,
    this.hintLevel = 0,
    this.lastFeedback,
    this.relation,
  });

  factory StepSolverState.fromJson(Map<String, Object?> json) {
    final op = json['operator'];
    final feedback = json['feedback'];
    final relation = json['relation'];
    return StepSolverState(
      stepIndex: json['stepIndex'] as int? ?? 0,
      phase: StepPhase.fromCode(json['phase'] as String? ?? 'operation'),
      selectedOperator: op is String ? StepOperator.fromCode(op) : null,
      operand: NumberEntry.parseCanonical(json['operand'] as String? ?? ''),
      result: NumberEntry.parseCanonical(json['result'] as String? ?? ''),
      hintLevel: (json['hintLevel'] as int? ?? 0).clamp(0, maxHintLevel),
      lastFeedback: feedback is String
          ? StepFeedback.values.where((f) => f.name == feedback).firstOrNull
          : null,
      relation: relation is String ? EquationRelation.fromCode(relation) : null,
    );
  }

  static const maxHintLevel = 3;

  final int stepIndex;
  final StepPhase phase;
  final StepOperator? selectedOperator;
  final NumberEntry operand;
  final NumberEntry result;
  final int hintLevel;
  final StepFeedback? lastFeedback;

  /// Sens choisi pour le membre transformé d'une inéquation (phase
  /// résultat) ; pré-rempli avec le sens actuel.
  final EquationRelation? relation;

  bool get isDone => phase == StepPhase.done;

  Map<String, Object?> toJson() => {
        'stepIndex': stepIndex,
        'phase': phase.code,
        'operator': selectedOperator?.code,
        'operand': operand.toCanonical(),
        'result': result.toCanonical(),
        'hintLevel': hintLevel,
        'feedback': lastFeedback?.name,
        if (relation != null) 'relation': relation!.code,
      };

  StepSolverState copyWith({
    int? stepIndex,
    StepPhase? phase,
    StepOperator? selectedOperator,
    bool clearOperator = false,
    NumberEntry? operand,
    NumberEntry? result,
    int? hintLevel,
    StepFeedback? lastFeedback,
    bool clearFeedback = false,
    EquationRelation? relation,
  }) =>
      StepSolverState(
        stepIndex: stepIndex ?? this.stepIndex,
        phase: phase ?? this.phase,
        selectedOperator:
            clearOperator ? null : selectedOperator ?? this.selectedOperator,
        operand: operand ?? this.operand,
        result: result ?? this.result,
        hintLevel: hintLevel ?? this.hintLevel,
        lastFeedback: clearFeedback ? null : lastFeedback ?? this.lastFeedback,
        relation: relation ?? this.relation,
      );
}

/// Résultat d'une soumission : nouvel état + tentative à journaliser.
typedef StepSolverTransition = ({
  StepSolverState state,
  StepSolverAttempt attempt
});

/// Moteur pur (sans Flutter) du gabarit `STEP_SOLVER`.
abstract final class StepSolverEngine {
  /// Équation affichée avant l'étape courante.
  static LinearEquation currentEquation(
    StepSolverTask task,
    StepSolverState state,
  ) =>
      task.equations[state.stepIndex.clamp(0, task.steps.length)];

  /// Équation après l'opération de l'étape courante (phase résultat).
  static LinearEquation nextEquation(
    StepSolverTask task,
    StepSolverState state,
  ) =>
      task.equations[(state.stepIndex + 1).clamp(0, task.steps.length)];

  static StepSolverState selectOperator(
    StepSolverState state,
    StepOperator operator,
  ) =>
      state.copyWith(selectedOperator: operator, clearFeedback: true);

  static StepSolverState editOperand(StepSolverState s, NumberEntry entry) =>
      s.copyWith(operand: entry, clearFeedback: true);

  static StepSolverState editResult(StepSolverState s, NumberEntry entry) =>
      s.copyWith(result: entry, clearFeedback: true);

  /// Choisit le sens du membre transformé (inéquations, phase résultat).
  static StepSolverState selectRelation(
    StepSolverState s,
    EquationRelation relation,
  ) =>
      s.copyWith(relation: relation, clearFeedback: true);

  /// Dévoile le niveau d'indice suivant (1 → 2 → 3).
  static StepSolverState revealHint(StepSolverState state) => state.copyWith(
        hintLevel: (state.hintLevel + 1).clamp(0, StepSolverState.maxHintLevel),
      );

  /// Évalue le bloc d'opération assemblé (phase 1 de l'étape).
  static StepSolverTransition submitOperation(
    StepSolverTask task,
    StepSolverState state,
  ) {
    if (state.phase != StepPhase.operation) {
      throw StateError('Phase ${state.phase} : opération déjà validée');
    }
    final step = task.steps[state.stepIndex];
    final operator = state.selectedOperator;
    final operand = state.operand.toRational();
    final submitted = <String, Object?>{
      'phase': StepPhase.operation.code,
      'op': operator?.code,
      'operand': state.operand.toCanonical(),
    };

    final (feedback, misconception) = operator == null || operand == null
        ? (StepFeedback.incomplete, null)
        : _diagnoseOperation(
            task,
            state,
            StepOperation(operator, operand),
          );

    final next = feedback.isCorrect
        ? state.copyWith(
            phase: StepPhase.result,
            result: NumberEntry.empty,
            hintLevel: 0,
            lastFeedback: feedback,
            // Le sens est recopié tel quel : à l'apprenant de l'inverser
            // quand il le faut.
            relation: currentEquation(task, state).relation,
          )
        : state.copyWith(lastFeedback: feedback);
    return (
      state: next,
      attempt: StepSolverAttempt(
        stepId: step.stepId,
        phase: StepPhase.operation,
        submitted: submitted,
        feedback: feedback,
        misconceptionId: misconception,
        hintLevel: state.hintLevel,
      ),
    );
  }

  static (StepFeedback, String?) _diagnoseOperation(
    StepSolverTask task,
    StepSolverState state,
    StepOperation op,
  ) {
    final expected = task.steps[state.stepIndex].operation;
    if (!op.preservesEquivalence) return (StepFeedback.zeroOperand, null);
    final before = currentEquation(task, state);
    // Toute écriture équivalente est acceptée (`× 4` ≡ `÷ 1/4`, `+ (−5)` ≡
    // `− 5`) : on compare les équations obtenues.
    if (before.apply(op) == before.apply(expected)) {
      return (StepFeedback.operationAccepted, null);
    }
    if (op == expected.inverse ||
        before.apply(op) == before.apply(expected.inverse)) {
      return (
        StepFeedback.inverseOperation,
        MisconceptionIds.inverseOperation,
      );
    }
    if (op.operator.isAdditive == expected.operator.isAdditive) {
      return (StepFeedback.wrongOperand, null);
    }
    return (StepFeedback.notStrategic, null);
  }

  /// Évalue le membre de droite calculé (phase 2 de l'étape).
  static StepSolverTransition submitResult(
    StepSolverTask task,
    StepSolverState state,
  ) {
    if (state.phase != StepPhase.result) {
      throw StateError('Phase ${state.phase} : aucun résultat attendu');
    }
    final step = task.steps[state.stepIndex];
    final value = state.result.toRational();
    final submitted = <String, Object?>{
      'phase': StepPhase.result.code,
      'value': state.result.toCanonical(),
      if (task.isInequality) 'relation': state.relation?.code,
    };

    final (feedback, misconception) = value == null
        ? (StepFeedback.incomplete, null)
        : _diagnoseResult(task, state, value);

    final StepSolverState next;
    if (!feedback.isCorrect) {
      next = state.copyWith(lastFeedback: feedback);
    } else if (feedback == StepFeedback.solved) {
      next = state.copyWith(
        stepIndex: task.steps.length,
        phase: StepPhase.done,
        lastFeedback: feedback,
      );
    } else {
      next = StepSolverState(
        stepIndex: state.stepIndex + 1,
        lastFeedback: feedback,
      );
    }
    return (
      state: next,
      attempt: StepSolverAttempt(
        stepId: step.stepId,
        phase: StepPhase.result,
        submitted: submitted,
        feedback: feedback,
        misconceptionId: misconception,
        hintLevel: state.hintLevel,
      ),
    );
  }

  static (StepFeedback, String?) _diagnoseResult(
    StepSolverTask task,
    StepSolverState state,
    Rational value,
  ) {
    final op = task.steps[state.stepIndex].operation;
    final current = currentEquation(task, state);
    final before = current.c;
    final expected = op.applyTo(before);
    if (value == expected) {
      if (task.isInequality) {
        final wanted = nextEquation(task, state).relation;
        final chosen = state.relation;
        if (chosen == null) return (StepFeedback.incomplete, null);
        if (chosen != wanted) {
          return op.flipsInequality && chosen == current.relation
              ? (
                  StepFeedback.inequalityNotFlipped,
                  MisconceptionIds.inequalityNoFlip,
                )
              : (StepFeedback.wrongRelation, null);
        }
      }
      final last = state.stepIndex == task.steps.length - 1;
      return (last ? StepFeedback.solved : StepFeedback.stepCompleted, null);
    }
    if (value == before) {
      return (StepFeedback.oneSideOnly, MisconceptionIds.oneSideOnly);
    }
    if (value == op.inverse.applyTo(before)) {
      return (
        StepFeedback.inverseOperation,
        MisconceptionIds.inverseOperation,
      );
    }
    if (op.operator == StepOperator.divide && value == before - op.operand) {
      return (
        StepFeedback.divideAsSubtract,
        MisconceptionIds.divideAsSubtract,
      );
    }
    return (StepFeedback.wrongResult, null);
  }
}
