import '../../../core/content/misconception_ids.dart';
import 'formula.dart';
import 'formula_task.dart';

/// Diagnostic d'une formule soumise.
enum FormulaFeedback {
  /// Rien n'a été assemblé.
  empty,

  /// Formule à l'envers (`n = M / m` au lieu de `n = m / M`).
  inverted,

  /// Une grandeur nécessaire manque.
  missingVariable,

  /// Une grandeur inutile a été ajoutée.
  extraVariable,

  /// Bonnes grandeurs, mais mal placées (haut/bas) ou mauvaise puissance.
  wrongPlacement,

  correct;

  bool get isCorrect => this == correct;
}

/// Soumission évaluée, à journaliser dans `attempt_events`.
class FormulaAttempt {
  const FormulaAttempt({
    required this.submitted,
    required this.feedback,
    required this.hintLevel,
    this.misconceptionId,
  });

  /// `attempt_events.step_id` de ce gabarit.
  static const stepId = 'formula';

  final Map<String, Object?> submitted;
  final FormulaFeedback feedback;
  final int hintLevel;
  final String? misconceptionId;

  bool get isCorrect => feedback.isCorrect;
}

enum FormulaSide {
  top,
  bottom;

  static FormulaSide fromName(Object? name) => name == 'bottom' ? bottom : top;
}

/// État immuable et sérialisable (reprise instantanée).
class FormulaState {
  FormulaState({
    List<FormulaTerm> numerator = const [],
    List<FormulaTerm> denominator = const [],
    this.hintLevel = 0,
    this.lastFeedback,
    this.done = false,
  })  : numerator = List.unmodifiable(numerator),
        denominator = List.unmodifiable(denominator);

  factory FormulaState.fromJson(Map<String, Object?> json) {
    final expr = FormulaExpression.fromJson(json);
    final feedback = json['feedback'];
    return FormulaState(
      numerator: expr.numerator,
      denominator: expr.denominator,
      hintLevel: (json['hintLevel'] as int? ?? 0).clamp(0, maxHintLevel),
      lastFeedback: feedback is String
          ? FormulaFeedback.values.where((f) => f.name == feedback).firstOrNull
          : null,
      done: json['done'] == true,
    );
  }

  static const maxHintLevel = 3;

  final List<FormulaTerm> numerator;
  final List<FormulaTerm> denominator;
  final int hintLevel;
  final FormulaFeedback? lastFeedback;
  final bool done;

  FormulaExpression get expression =>
      FormulaExpression(numerator: numerator, denominator: denominator);

  bool isPlaced(String symbol) =>
      [...numerator, ...denominator].any((t) => t.symbol == symbol);

  List<FormulaTerm> side(FormulaSide s) =>
      s == FormulaSide.top ? numerator : denominator;

  FormulaState copyWith({
    List<FormulaTerm>? numerator,
    List<FormulaTerm>? denominator,
    int? hintLevel,
    FormulaFeedback? lastFeedback,
    bool clearFeedback = false,
    bool? done,
  }) =>
      FormulaState(
        numerator: numerator ?? this.numerator,
        denominator: denominator ?? this.denominator,
        hintLevel: hintLevel ?? this.hintLevel,
        lastFeedback: clearFeedback ? null : lastFeedback ?? this.lastFeedback,
        done: done ?? this.done,
      );

  Map<String, Object?> toJson() => {
        ...expression.toJson(),
        'hintLevel': hintLevel,
        'feedback': lastFeedback?.name,
        'done': done,
      };
}

/// Moteur du gabarit `FORMULA_REBUILDER` : assemblage par blocs (aucune
/// saisie libre) et équivalence algébrique par monômes.
abstract final class FormulaEngine {
  /// Ajoute une tuile en haut ou en bas (une seule fois par variable).
  static FormulaState add(
    FormulaTask task,
    FormulaState state,
    String symbol,
    FormulaSide side,
  ) {
    if (state.done ||
        state.isPlaced(symbol) ||
        !task.tiles.any((v) => v.symbol == symbol)) {
      return state;
    }
    final term = FormulaTerm(symbol);
    return side == FormulaSide.top
        ? state.copyWith(
            numerator: [...state.numerator, term],
            clearFeedback: true,
          )
        : state.copyWith(
            denominator: [...state.denominator, term],
            clearFeedback: true,
          );
  }

  /// Puissance suivante (1 → 2 → … → maxPower → 1).
  static FormulaState cyclePower(
    FormulaTask task,
    FormulaState state,
    FormulaSide side,
    int index,
  ) {
    final terms = [...state.side(side)];
    if (state.done || index < 0 || index >= terms.length) return state;
    final t = terms[index];
    terms[index] = t.withPower(t.power >= task.maxPower ? 1 : t.power + 1);
    return _replace(state, side, terms);
  }

  /// Change une tuile de côté (haut ↔ bas).
  static FormulaState move(FormulaState state, FormulaSide side, int index) {
    final from = [...state.side(side)];
    if (state.done || index < 0 || index >= from.length) return state;
    final term = from.removeAt(index);
    final other =
        side == FormulaSide.top ? FormulaSide.bottom : FormulaSide.top;
    final to = [...state.side(other), term];
    return side == FormulaSide.top
        ? state.copyWith(numerator: from, denominator: to, clearFeedback: true)
        : state.copyWith(numerator: to, denominator: from, clearFeedback: true);
  }

  static FormulaState remove(FormulaState state, FormulaSide side, int index) {
    final terms = [...state.side(side)];
    if (state.done || index < 0 || index >= terms.length) return state;
    terms.removeAt(index);
    return _replace(state, side, terms);
  }

  static FormulaState _replace(
    FormulaState state,
    FormulaSide side,
    List<FormulaTerm> terms,
  ) =>
      side == FormulaSide.top
          ? state.copyWith(numerator: terms, clearFeedback: true)
          : state.copyWith(denominator: terms, clearFeedback: true);

  static FormulaState revealHint(FormulaState state) =>
      state.hintLevel >= FormulaState.maxHintLevel || state.done
          ? state
          : state.copyWith(hintLevel: state.hintLevel + 1);

  /// Diagnostic d'une expression contre la formule attendue.
  static (FormulaFeedback, String?) evaluate(
    FormulaTask task,
    FormulaExpression submitted,
  ) {
    if (submitted.isEmpty) return (FormulaFeedback.empty, null);
    final got = submitted.monomial;
    final want = task.expected.monomial;
    if (sameMonomial(got, want)) return (FormulaFeedback.correct, null);
    final inverse = {for (final e in want.entries) e.key: -e.value};
    if (sameMonomial(got, inverse)) {
      return (FormulaFeedback.inverted, MisconceptionIds.invertedFormula);
    }
    if (want.keys.any((k) => !got.containsKey(k))) {
      return (FormulaFeedback.missingVariable, null);
    }
    if (got.keys.any((k) => !want.containsKey(k))) {
      return (FormulaFeedback.extraVariable, null);
    }
    return (FormulaFeedback.wrongPlacement, null);
  }

  /// Soumet la formule assemblée.
  static ({FormulaState state, FormulaAttempt? attempt}) check(
    FormulaTask task,
    FormulaState state,
  ) {
    if (state.done) return (state: state, attempt: null);
    final (feedback, misconception) = evaluate(task, state.expression);
    final next = state.copyWith(
      lastFeedback: feedback,
      done: feedback.isCorrect,
    );
    return (
      state: next,
      attempt: FormulaAttempt(
        submitted: state.expression.toJson(),
        feedback: feedback,
        hintLevel: state.hintLevel,
        misconceptionId: misconception,
      ),
    );
  }
}
