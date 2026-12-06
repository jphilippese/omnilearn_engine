import '../../../core/content/misconception_ids.dart';
import '../../../core/math/number_entry.dart';
import '../../../core/math/rational.dart';
import 'da_task.dart';

/// Position d'une unité affichée : `slot` = -1 pour la grandeur de départ,
/// sinon l'indice du facteur dans la chaîne.
typedef UnitRef = ({int slot, bool numerator, int index});

/// Analyse d'une chaîne `départ × f1 × f2 …` : simplifications d'unités,
/// unités restantes, valeur exacte et facteurs mal orientés.
class DaAnalysis {
  const DaAnalysis({
    required this.struck,
    required this.remainingUnits,
    required this.remainingPer,
    required this.value,
    required this.invertedSlots,
    required this.unrelatedSlots,
    required this.matchesTarget,
  });

  /// Unités rayées (simplifiées numérateur/dénominateur).
  final Set<UnitRef> struck;
  final List<String> remainingUnits;
  final List<String> remainingPer;
  final Rational value;

  /// Facteurs posés à l'envers (`MC_INVERTED_FACTOR`).
  final List<int> invertedSlots;

  /// Facteurs qui ne simplifient aucune unité, dans aucun sens.
  final List<int> unrelatedSlots;

  /// Les unités restantes sont exactement celles demandées.
  final bool matchesTarget;
}

/// Phase de l'exercice : construire la chaîne, puis calculer la valeur.
enum DaPhase {
  build('build'),
  compute('compute'),
  done('done');

  const DaPhase(this.code);

  final String code;

  static DaPhase fromCode(String code) => values.firstWhere(
        (p) => p.code == code,
        orElse: () => throw FormatException('Phase inconnue : $code'),
      );
}

enum DaFeedback {
  /// Facteur posé à l'envers : ses unités ne se simplifient pas.
  invertedFactor,

  /// Facteur sans rapport avec les unités en jeu.
  unrelatedFactor,

  /// Chaîne vide.
  emptyChain,

  /// Les unités restantes ne sont pas celles demandées.
  unitsMismatch,

  /// Chaîne correcte : calculer la valeur.
  unitsOk,

  /// Saisie incomplète.
  incomplete,

  /// Valeur hors tolérance.
  wrongValue,

  /// Valeur juste, mauvais nombre de chiffres significatifs.
  wrongSigFigs,

  correct;

  bool get isCorrect => this == unitsOk || this == correct;
}

/// Tentative à journaliser dans `attempt_events`.
class DaAttempt {
  const DaAttempt({
    required this.stepId,
    required this.submitted,
    required this.feedback,
    this.misconceptionId,
  });

  /// `chain` (construction) ou `value` (calcul).
  final String stepId;
  final Map<String, Object?> submitted;
  final DaFeedback feedback;
  final String? misconceptionId;

  bool get isCorrect => feedback.isCorrect;
}

/// État immuable et sérialisable (reprise instantanée).
class DaState {
  const DaState({
    this.chain = const [],
    this.phase = DaPhase.build,
    this.answer = NumberEntry.empty,
    this.lastFeedback,
  });

  factory DaState.fromJson(Map<String, Object?> json) {
    final chain = json['chain'];
    final feedback = json['feedback'];
    return DaState(
      chain: [
        if (chain is List)
          for (final p in chain) PlacedFactor.fromJson(p),
      ],
      phase: DaPhase.fromCode(json['phase'] as String? ?? 'build'),
      answer: NumberEntry.parseCanonical(json['answer'] as String? ?? ''),
      lastFeedback: feedback is String
          ? DaFeedback.values.where((f) => f.name == feedback).firstOrNull
          : null,
    );
  }

  final List<PlacedFactor> chain;
  final DaPhase phase;
  final NumberEntry answer;
  final DaFeedback? lastFeedback;

  bool get isDone => phase == DaPhase.done;

  Map<String, Object?> toJson() => {
        'chain': [for (final p in chain) p.toJson()],
        'phase': phase.code,
        'answer': answer.toCanonical(),
        'feedback': lastFeedback?.name,
      };

  DaState copyWith({
    List<PlacedFactor>? chain,
    DaPhase? phase,
    NumberEntry? answer,
    DaFeedback? lastFeedback,
    bool clearFeedback = false,
  }) =>
      DaState(
        chain: chain ?? this.chain,
        phase: phase ?? this.phase,
        answer: answer ?? this.answer,
        lastFeedback: clearFeedback ? null : lastFeedback ?? this.lastFeedback,
      );
}

typedef DaTransition = ({DaState state, DaAttempt? attempt});

/// Moteur pur (sans Flutter) du gabarit `DIMENSIONAL_ANALYSIS_BUILDER`.
abstract final class DaEngine {
  static const chainStepId = 'chain';
  static const valueStepId = 'value';

  /// Unités effectives d'un facteur posé : (numérateur, dénominateur).
  static (DaMeasure, DaMeasure) orient(DaTask task, PlacedFactor placed) {
    final f = task.factor(placed.factorId);
    return placed.flipped ? (f.bottom, f.top) : (f.top, f.bottom);
  }

  /// Contrôle du contenu : la solution de référence aboutit aux unités
  /// demandées sans facteur inversé. Lève [FormatException] sinon.
  static DaAnalysis checkContent(DaTask task) {
    final analysis = analyze(task, task.solution);
    if (!analysis.matchesTarget || analysis.invertedSlots.isNotEmpty) {
      throw FormatException(
        'Solution incohérente : reste ${analysis.remainingUnits} / '
        '${analysis.remainingPer}',
      );
    }
    return analysis;
  }

  static DaAnalysis analyze(DaTask task, List<PlacedFactor> chain) {
    final struck = <UnitRef>{};
    // Unités non simplifiées, dans l'ordre d'apparition.
    final openTop = <(UnitRef, String)>[];
    final openBottom = <(UnitRef, String)>[];

    for (final (i, u) in task.start.units.indexed) {
      openTop.add(((slot: -1, numerator: true, index: i), u));
    }
    for (final (i, u) in task.startPer.indexed) {
      openBottom.add(((slot: -1, numerator: false, index: i), u));
    }

    /// Nombre de simplifications que produirait (top, bottom) sur l'état
    /// courant, sans le modifier.
    int cancellations(List<String> top, List<String> bottom) {
      var count = 0;
      final tops = [for (final (_, u) in openTop) u];
      final bottoms = [for (final (_, u) in openBottom) u];
      for (final u in bottom) {
        if (tops.remove(u)) count++;
      }
      for (final u in top) {
        if (bottoms.remove(u)) count++;
      }
      return count;
    }

    var value = task.start.value;
    final inverted = <int>[];
    final unrelated = <int>[];

    for (final (slot, placed) in chain.indexed) {
      final (top, bottom) = orient(task, placed);
      final asPlaced = cancellations(top.units, bottom.units);
      final flipped = cancellations(bottom.units, top.units);
      if (flipped > asPlaced) {
        inverted.add(slot);
      } else if (asPlaced == 0) {
        unrelated.add(slot);
      }

      for (final (i, u) in bottom.units.indexed) {
        final ref = (slot: slot, numerator: false, index: i);
        final match = openTop.indexWhere((e) => e.$2 == u);
        if (match >= 0) {
          struck
            ..add(openTop.removeAt(match).$1)
            ..add(ref);
        } else {
          openBottom.add((ref, u));
        }
      }
      for (final (i, u) in top.units.indexed) {
        final ref = (slot: slot, numerator: true, index: i);
        final match = openBottom.indexWhere((e) => e.$2 == u);
        if (match >= 0) {
          struck
            ..add(openBottom.removeAt(match).$1)
            ..add(ref);
        } else {
          openTop.add((ref, u));
        }
      }
      value = value * top.value / bottom.value;
    }

    final remainingUnits = [for (final (_, u) in openTop) u];
    final remainingPer = [for (final (_, u) in openBottom) u];
    bool sameMultiset(List<String> a, List<String> b) =>
        a.length == b.length &&
        ([...a]..sort()).join('\u0000') == ([...b]..sort()).join('\u0000');

    return DaAnalysis(
      struck: struck,
      remainingUnits: remainingUnits,
      remainingPer: remainingPer,
      value: value,
      invertedSlots: inverted,
      unrelatedSlots: unrelated,
      matchesTarget: sameMultiset(remainingUnits, task.targetUnits) &&
          sameMultiset(remainingPer, task.targetPer),
    );
  }

  /// Facteurs encore disponibles dans le plateau (chacun utilisable 1 fois).
  static List<ConversionFactor> available(DaTask task, DaState state) {
    final used = {for (final p in state.chain) p.factorId};
    return [
      for (final f in task.factors)
        if (!used.contains(f.id)) f,
    ];
  }

  /// Pose un facteur en fin de chaîne. Détection immédiate d'un facteur
  /// inversé : une tentative `MC_INVERTED_FACTOR` est alors journalisée.
  static DaTransition place(DaTask task, DaState state, String factorId) {
    if (state.phase != DaPhase.build ||
        state.chain.length >= task.maxFactors ||
        state.chain.any((p) => p.factorId == factorId)) {
      return (state: state, attempt: null);
    }
    task.factor(factorId); // Lève une erreur pour un identifiant inconnu.
    return _afterChainChange(
      task,
      state,
      [...state.chain, PlacedFactor(factorId)],
      state.chain.length,
    );
  }

  /// Retourne le facteur `slot` (numérateur ↔ dénominateur).
  static DaTransition flip(DaTask task, DaState state, int slot) {
    if (state.phase != DaPhase.build ||
        slot < 0 ||
        slot >= state.chain.length) {
      return (state: state, attempt: null);
    }
    final chain = [...state.chain];
    chain[slot] = chain[slot].toggled();
    return _afterChainChange(task, state, chain, slot);
  }

  static DaState remove(DaState state, int slot) {
    if (state.phase != DaPhase.build ||
        slot < 0 ||
        slot >= state.chain.length) {
      return state;
    }
    return state.copyWith(
      chain: [...state.chain]..removeAt(slot),
      clearFeedback: true,
    );
  }

  static DaTransition _afterChainChange(
    DaTask task,
    DaState state,
    List<PlacedFactor> chain,
    int changedSlot,
  ) {
    final analysis = analyze(task, chain);
    final inverted = analysis.invertedSlots.contains(changedSlot);
    final next = state.copyWith(
      chain: chain,
      lastFeedback: inverted ? DaFeedback.invertedFactor : null,
      clearFeedback: !inverted,
    );
    return (
      state: next,
      attempt: inverted
          ? DaAttempt(
              stepId: chainStepId,
              submitted: _chainJson(chain),
              feedback: DaFeedback.invertedFactor,
              misconceptionId: MisconceptionIds.invertedFactor,
            )
          : null,
    );
  }

  /// Valide la chaîne : unités restantes = unités demandées.
  static DaTransition checkChain(DaTask task, DaState state) {
    if (state.phase != DaPhase.build) return (state: state, attempt: null);
    final analysis = analyze(task, state.chain);
    final (feedback, misconception) = switch (analysis) {
      _ when state.chain.isEmpty => (DaFeedback.emptyChain, null),
      DaAnalysis(invertedSlots: [_, ...]) => (
          DaFeedback.invertedFactor,
          MisconceptionIds.invertedFactor,
        ),
      DaAnalysis(matchesTarget: true) => (DaFeedback.unitsOk, null),
      DaAnalysis(unrelatedSlots: [_, ...]) => (
          DaFeedback.unrelatedFactor,
          MisconceptionIds.unrelatedFactor,
        ),
      _ => (DaFeedback.unitsMismatch, null),
    };
    return (
      state: state.copyWith(
        phase: feedback == DaFeedback.unitsOk ? DaPhase.compute : null,
        lastFeedback: feedback,
      ),
      attempt: DaAttempt(
        stepId: chainStepId,
        submitted: _chainJson(state.chain),
        feedback: feedback,
        misconceptionId: misconception,
      ),
    );
  }

  static DaState editAnswer(DaState state, NumberEntry entry) =>
      state.copyWith(answer: entry, clearFeedback: true);

  /// Revenir à la construction de la chaîne depuis la phase de calcul.
  static DaState backToBuild(DaState state) => state.phase == DaPhase.compute
      ? state.copyWith(phase: DaPhase.build, clearFeedback: true)
      : state;

  /// Valide la valeur calculée : tolérance relative puis chiffres
  /// significatifs.
  static DaTransition submitAnswer(DaTask task, DaState state) {
    if (state.phase != DaPhase.compute) return (state: state, attempt: null);
    final feedback = evaluateValue(
      task,
      analyze(task, state.chain).value,
      state.answer,
    );
    return (
      state: state.copyWith(
        phase: feedback == DaFeedback.correct ? DaPhase.done : null,
        lastFeedback: feedback,
      ),
      attempt: DaAttempt(
        stepId: valueStepId,
        submitted: {'value': state.answer.toCanonical()},
        feedback: feedback,
        misconceptionId: feedback == DaFeedback.wrongSigFigs
            ? MisconceptionIds.significantFigures
            : null,
      ),
    );
  }

  static DaFeedback evaluateValue(
    DaTask task,
    Rational expected,
    NumberEntry answer,
  ) {
    final value = answer.toRational();
    if (value == null) return DaFeedback.incomplete;
    final exact = expected.toDouble();
    final error = (value.toDouble() - exact).abs();
    final allowed = exact.abs() * task.tolerancePct / 100;
    // Marge d'arrondi : la valeur exacte arrondie aux chiffres demandés est
    // toujours acceptée, même si la tolérance est plus stricte.
    final rounding =
        task.sigFigs == null ? 0.0 : _halfUnitInLastPlace(exact, task.sigFigs!);
    if (error > allowed + 1e-12 && error > rounding + 1e-12) {
      return DaFeedback.wrongValue;
    }
    final required = task.sigFigs;
    if (required != null) {
      final figs = answer.significantFigures;
      if (figs == null || required < figs.min || required > figs.max) {
        return DaFeedback.wrongSigFigs;
      }
    }
    return DaFeedback.correct;
  }

  /// Demi-unité du dernier chiffre significatif de [x] arrondi à [sig].
  static double _halfUnitInLastPlace(double x, int sig) {
    if (x == 0) return 0;
    var magnitude = 1.0;
    final a = x.abs();
    var exponent = 0;
    while (magnitude * 10 <= a) {
      magnitude *= 10;
      exponent++;
    }
    while (magnitude > a) {
      magnitude /= 10;
      exponent--;
    }
    var unit = 1.0;
    final power = exponent - sig + 1;
    for (var i = 0; i < power.abs(); i++) {
      unit = power >= 0 ? unit * 10 : unit / 10;
    }
    return unit / 2;
  }

  static Map<String, Object?> _chainJson(List<PlacedFactor> chain) => {
        'chain': [for (final p in chain) p.toJson()],
      };
}
