import '../../../core/content/misconception_ids.dart';
import 'balance_task.dart';

enum BalanceFeedback {
  /// Au moins un élément n'a pas le même nombre d'atomes des deux côtés.
  unbalanced,

  /// Équilibrée, mais les coefficients peuvent être divisés.
  notLowest,

  /// Tentative de modifier un indice (cela change la substance).
  changeSubscript,

  correct;

  bool get isCorrect => this == correct;
}

class BalanceAttempt {
  const BalanceAttempt({
    required this.submitted,
    required this.feedback,
    required this.hintLevel,
    this.misconceptionId,
  });

  /// `attempt_events.step_id` de ce gabarit.
  static const stepId = 'balance';

  final Map<String, Object?> submitted;
  final BalanceFeedback feedback;
  final int hintLevel;
  final String? misconceptionId;

  bool get isCorrect => feedback.isCorrect;
}

/// État immuable et sérialisable (reprise instantanée).
class BalanceState {
  BalanceState({
    required List<int> coefficients,
    this.hintLevel = 0,
    this.lastFeedback,
    this.done = false,
  }) : coefficients = List.unmodifiable(coefficients);

  factory BalanceState.initial(BalanceTask task) =>
      BalanceState(coefficients: List.filled(task.species.length, 1));

  /// Repli sur l'état initial si le JSON ne correspond pas à la consigne.
  factory BalanceState.fromJson(BalanceTask task, Map<String, Object?> json) {
    final raw = json['coefficients'];
    final n = task.species.length;
    final coefficients = raw is List &&
            raw.length == n &&
            raw.every((c) => c is int && c >= 1 && c <= task.maxCoefficient)
        ? raw.cast<int>()
        : List.filled(n, 1);
    final feedback = json['feedback'];
    return BalanceState(
      coefficients: coefficients,
      hintLevel: (json['hintLevel'] as int? ?? 0).clamp(0, maxHintLevel),
      lastFeedback: feedback is String
          ? BalanceFeedback.values.where((f) => f.name == feedback).firstOrNull
          : null,
      done: json['done'] == true,
    );
  }

  static const maxHintLevel = 3;

  final List<int> coefficients;
  final int hintLevel;
  final BalanceFeedback? lastFeedback;
  final bool done;

  BalanceState copyWith({
    List<int>? coefficients,
    int? hintLevel,
    BalanceFeedback? lastFeedback,
    bool clearFeedback = false,
    bool? done,
  }) =>
      BalanceState(
        coefficients: coefficients ?? this.coefficients,
        hintLevel: hintLevel ?? this.hintLevel,
        lastFeedback: clearFeedback ? null : lastFeedback ?? this.lastFeedback,
        done: done ?? this.done,
      );

  Map<String, Object?> toJson() => {
        'coefficients': coefficients,
        'hintLevel': hintLevel,
        'feedback': lastFeedback?.name,
        'done': done,
      };
}

/// Moteur `DYNAMIC_BALANCER` : coefficients ajustés par `+` / `−`, jamais
/// les indices.
abstract final class BalanceEngine {
  static BalanceState adjust(
    BalanceTask task,
    BalanceState state,
    int species,
    int delta,
  ) {
    if (state.done || species < 0 || species >= state.coefficients.length) {
      return state;
    }
    final next = state.coefficients[species] + delta;
    if (next < 1 || next > task.maxCoefficient) return state;
    final coefficients = [...state.coefficients]..[species] = next;
    return state.copyWith(coefficients: coefficients, clearFeedback: true);
  }

  static BalanceState revealHint(BalanceState state) =>
      state.hintLevel >= BalanceState.maxHintLevel || state.done
          ? state
          : state.copyWith(hintLevel: state.hintLevel + 1);

  static (BalanceFeedback, String?) evaluate(
    BalanceTask task,
    List<int> coefficients,
  ) {
    if (!task.isBalanced(coefficients)) {
      return (BalanceFeedback.unbalanced, null);
    }
    var g = 0;
    for (final c in coefficients) {
      g = g.gcd(c);
    }
    if (g > 1) {
      return (BalanceFeedback.notLowest, MisconceptionIds.notLowestTerms);
    }
    return (BalanceFeedback.correct, null);
  }

  static ({BalanceState state, BalanceAttempt? attempt}) check(
    BalanceTask task,
    BalanceState state,
  ) {
    if (state.done) return (state: state, attempt: null);
    final (feedback, misconception) = evaluate(task, state.coefficients);
    return (
      state: state.copyWith(lastFeedback: feedback, done: feedback.isCorrect),
      attempt: BalanceAttempt(
        submitted: {'coefficients': state.coefficients},
        feedback: feedback,
        hintLevel: state.hintLevel,
        misconceptionId: misconception,
      ),
    );
  }

  /// L'élève a touché l'indice d'une formule : on explique pourquoi on ne
  /// le change pas, et l'erreur type est journalisée.
  static ({BalanceState state, BalanceAttempt? attempt}) touchSubscript(
    BalanceState state,
    int species,
    int part,
  ) {
    if (state.done) return (state: state, attempt: null);
    return (
      state: state.copyWith(lastFeedback: BalanceFeedback.changeSubscript),
      attempt: BalanceAttempt(
        submitted: {
          'coefficients': state.coefficients,
          'subscript': [species, part],
        },
        feedback: BalanceFeedback.changeSubscript,
        hintLevel: state.hintLevel,
        misconceptionId: MisconceptionIds.changeSubscript,
      ),
    );
  }

  /// Premier élément déséquilibré (indice 2), dans l'ordre d'apparition.
  static String? firstUnbalanced(BalanceTask task, List<int> coefficients) {
    for (final e in task.count(coefficients).entries) {
      if (e.value.$1 != e.value.$2) return e.key;
    }
    return null;
  }
}
