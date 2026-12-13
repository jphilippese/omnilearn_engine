import '../../../core/math/exact_value.dart';
import '../../../core/math/number_entry.dart';
import '../../../core/math/rational.dart';
import 'numeric_task.dart';

/// Diagnostic d'une réponse numérique.
enum NumericFeedback {
  /// Bonne réponse à une sous-étape : question suivante.
  stepCompleted,

  /// Bonne réponse à la question finale.
  solved,

  /// Case vide ou écriture incomplète (`3/`, `□√□`).
  incomplete,

  /// Réponse égale à un distracteur prévu par l'auteur.
  knownError,

  /// Autre réponse fausse.
  wrong;

  bool get isCorrect => this == stepCompleted || this == solved;
}

/// Case active du clavier en forme `□ √□`.
enum NumericSlot { coefficient, radicand }

/// État immuable et sérialisable (reprise instantanée).
class NumericState {
  const NumericState({
    this.partIndex = 0,
    this.coefficient = NumberEntry.empty,
    this.radicand = NumberEntry.empty,
    this.slot = NumericSlot.coefficient,
    this.choice,
    this.hintLevel = 0,
    this.lastFeedback,
    this.done = false,
  });

  factory NumericState.fromJson(Map<String, Object?> json) {
    final feedback = json['feedback'];
    final choice = json['choice'];
    return NumericState(
      partIndex: json['partIndex'] as int? ?? 0,
      coefficient:
          NumberEntry.parseCanonical(json['coefficient'] as String? ?? ''),
      radicand: NumberEntry.parseCanonical(json['radicand'] as String? ?? ''),
      slot: json['slot'] == NumericSlot.radicand.name
          ? NumericSlot.radicand
          : NumericSlot.coefficient,
      choice: choice is int && choice >= 0 && choice < 4 ? choice : null,
      hintLevel: (json['hintLevel'] as int? ?? 0).clamp(0, maxHintLevel),
      lastFeedback: feedback is String
          ? NumericFeedback.values.where((f) => f.name == feedback).firstOrNull
          : null,
      done: json['done'] == true,
    );
  }

  static const maxHintLevel = 3;

  final int partIndex;
  final NumberEntry coefficient;
  final NumberEntry radicand;
  final NumericSlot slot;

  /// Choix sélectionné (0–3 = A–D) en mode 4 choix.
  final int? choice;
  final int hintLevel;
  final NumericFeedback? lastFeedback;
  final bool done;

  Map<String, Object?> toJson() => {
        'partIndex': partIndex,
        'coefficient': coefficient.toCanonical(),
        'radicand': radicand.toCanonical(),
        'slot': slot.name,
        'choice': choice,
        'hintLevel': hintLevel,
        'feedback': lastFeedback?.name,
        'done': done,
      };

  NumericState copyWith({
    NumberEntry? coefficient,
    NumberEntry? radicand,
    NumericSlot? slot,
    int? choice,
    int? hintLevel,
    NumericFeedback? lastFeedback,
    bool clearFeedback = false,
  }) =>
      NumericState(
        partIndex: partIndex,
        coefficient: coefficient ?? this.coefficient,
        radicand: radicand ?? this.radicand,
        slot: slot ?? this.slot,
        choice: choice ?? this.choice,
        hintLevel: hintLevel ?? this.hintLevel,
        lastFeedback: clearFeedback ? null : lastFeedback ?? this.lastFeedback,
        done: done,
      );
}

/// Tentative à journaliser dans `attempt_events`.
class NumericAttempt {
  const NumericAttempt({
    required this.stepId,
    required this.submitted,
    required this.feedback,
    required this.hintLevel,
    this.misconceptionId,
  });

  final String stepId;
  final Map<String, Object?> submitted;
  final NumericFeedback feedback;
  final int hintLevel;
  final String? misconceptionId;

  bool get isCorrect => feedback.isCorrect;
  bool get completesItem => feedback == NumericFeedback.solved;
}

typedef NumericTransition = ({NumericState state, NumericAttempt? attempt});

/// Moteur pur (sans Flutter) du gabarit `NUMERIC_RESPONSE`.
abstract final class NumericEngine {
  static NumericPart part(NumericTask task, NumericState state) =>
      task.parts[state.partIndex.clamp(0, task.parts.length - 1)];

  /// Les 4 choix A–D : la réponse et les 3 distracteurs, rangés par ordre
  /// croissant (ordre stable, indépendant de l'appareil et de la langue).
  static List<ExactValue> choices(NumericTask task) {
    if (!task.supportsChoices) {
      throw StateError('Item sans 4 choix (3 distracteurs requis)');
    }
    final p = task.finalPart;
    final values = [p.expected, for (final d in p.distractors) d.value];
    values.sort((a, b) {
      final byValue = a.compareTo(b);
      return byValue != 0 ? byValue : a.toString().compareTo(b.toString());
    });
    return values;
  }

  /// Valeur saisie au clavier, selon la forme attendue ; null si incomplète.
  static ExactValue? entryValue(NumericPart part, NumericState state) {
    final coefficient = state.coefficient.toRational();
    switch (part.form) {
      case NumericForm.number:
        return coefficient == null ? null : ExactValue(coefficient);
      case NumericForm.pi:
        return coefficient == null ? null : ExactValue(coefficient, pi: true);
      case NumericForm.sqrt:
        final radicand = state.radicand.toRational();
        if (radicand == null ||
            !radicand.isInteger ||
            radicand.numerator < 1 ||
            radicand.numerator > ExactValue.maxRadicand) {
          return null;
        }
        // `√7` : coefficient vide = 1.
        final c = state.coefficient.isEmpty ? Rational.one : coefficient;
        return c == null ? null : ExactValue(c, radicand: radicand.numerator);
    }
  }

  static NumericState edit(NumericState s, NumberEntry entry) =>
      s.slot == NumericSlot.radicand
          ? s.copyWith(radicand: entry, clearFeedback: true)
          : s.copyWith(coefficient: entry, clearFeedback: true);

  static NumericState selectSlot(NumericState s, NumericSlot slot) =>
      s.copyWith(slot: slot);

  static NumericState selectChoice(NumericState s, int index) {
    if (index < 0 || index > 3) throw RangeError.range(index, 0, 3);
    return s.copyWith(choice: index, clearFeedback: true);
  }

  static NumericState revealHint(NumericState s) => s.copyWith(
        hintLevel: (s.hintLevel + 1).clamp(0, NumericState.maxHintLevel),
      );

  /// Évalue la saisie au clavier de la question courante.
  static NumericTransition submitEntry(NumericTask task, NumericState state) {
    if (state.done) return (state: state, attempt: null);
    final p = part(task, state);
    final value = entryValue(p, state);
    final submitted = <String, Object?>{
      'mode': 'keypad',
      'coefficient': state.coefficient.toCanonical(),
      if (p.form == NumericForm.sqrt) 'radicand': state.radicand.toCanonical(),
      if (value != null) 'value': value.toString(),
    };
    return _judge(task, state, p, value, submitted);
  }

  /// Évalue le choix A–D sélectionné (question unique).
  static NumericTransition submitChoice(NumericTask task, NumericState state) {
    if (state.done) return (state: state, attempt: null);
    final index = state.choice;
    final value = index == null ? null : choices(task)[index];
    final submitted = <String, Object?>{
      'mode': 'choice',
      'choice': index == null ? null : 'ABCD'[index],
      if (value != null) 'value': value.toString(),
    };
    return _judge(task, state, task.finalPart, value, submitted);
  }

  static NumericTransition _judge(
    NumericTask task,
    NumericState state,
    NumericPart p,
    ExactValue? value,
    Map<String, Object?> submitted,
  ) {
    final NumericFeedback feedback;
    String? misconception;
    if (value == null) {
      feedback = NumericFeedback.incomplete;
    } else if (value == p.expected) {
      feedback = state.partIndex >= task.parts.length - 1
          ? NumericFeedback.solved
          : NumericFeedback.stepCompleted;
    } else if (p.distractorFor(value) case final d?) {
      feedback = NumericFeedback.knownError;
      misconception = d.misconceptionId;
    } else {
      feedback = NumericFeedback.wrong;
    }

    final NumericState next = switch (feedback) {
      NumericFeedback.solved => NumericState(
          partIndex: state.partIndex,
          coefficient: state.coefficient,
          radicand: state.radicand,
          choice: state.choice,
          hintLevel: state.hintLevel,
          lastFeedback: feedback,
          done: true,
        ),
      NumericFeedback.stepCompleted => NumericState(
          partIndex: state.partIndex + 1,
          lastFeedback: feedback,
        ),
      _ => state.copyWith(lastFeedback: feedback),
    };
    return (
      state: next,
      attempt: NumericAttempt(
        stepId: p.stepId,
        submitted: submitted,
        feedback: feedback,
        hintLevel: state.hintLevel,
        misconceptionId: misconception,
      ),
    );
  }
}
