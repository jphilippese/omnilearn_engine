import 'dart:math' as math;

/// Note de rappel FSRS.
enum FsrsRating {
  again(1),
  hard(2),
  good(3),
  easy(4);

  const FsrsRating(this.value);

  final int value;
}

/// Mémoire d'un concept selon FSRS : stabilité (jours), difficulté (1–10).
class FsrsMemory {
  const FsrsMemory({
    required this.stability,
    required this.difficulty,
    required this.reps,
    required this.lapses,
  });

  static const unseen = FsrsMemory(
    stability: 0,
    difficulty: 0,
    reps: 0,
    lapses: 0,
  );

  final double stability;
  final double difficulty;
  final int reps;
  final int lapses;

  bool get isNew => reps == 0;
}

/// Résultat d'une planification : nouvelle mémoire et prochaine échéance.
class FsrsSchedule {
  const FsrsSchedule({required this.memory, required this.nextReviewAt});

  final FsrsMemory memory;
  final DateTime nextReviewAt;
}

/// Planificateur FSRS-4.5 local (aucun service distant), avec les poids
/// par défaut publiés par le projet open-spaced-repetition.
class FsrsScheduler {
  const FsrsScheduler({
    this.weights = defaultWeights,
    this.requestRetention = 0.9,
    this.maximumIntervalDays = 365,
  });

  static const defaultWeights = <double>[
    0.4872, 1.4003, 3.7145, 13.8206, 5.1618, 1.2298, 0.8975, 0.031, //
    1.6474, 0.1367, 1.0461, 2.1072, 0.0793, 0.3246, 1.587, 0.2272, 2.8755,
  ];

  static const _decay = -0.5;
  static const _factor = 19 / 81;

  final List<double> weights;

  /// Probabilité de rappel visée à l'échéance.
  final double requestRetention;
  final int maximumIntervalDays;

  double _w(int i) => weights[i];

  /// Probabilité de rappel après [elapsedDays] pour une stabilité donnée.
  double retrievability(double elapsedDays, double stability) => stability <= 0
      ? 0
      : math.pow(1 + _factor * elapsedDays / stability, _decay).toDouble();

  /// Intervalle (jours entiers ≥ 1) pour atteindre [requestRetention].
  int intervalDays(double stability) {
    final raw = stability /
        _factor *
        (math.pow(requestRetention, 1 / _decay).toDouble() - 1);
    return raw.round().clamp(1, maximumIntervalDays);
  }

  double _initialDifficulty(FsrsRating g) =>
      (_w(4) - _w(5) * (g.value - 3)).clamp(1, 10).toDouble();

  double _nextDifficulty(double d, FsrsRating g) {
    final next = d - _w(6) * (g.value - 3);
    // Retour à la moyenne vers la difficulté initiale d'une note « good ».
    final reverted =
        _w(7) * _initialDifficulty(FsrsRating.good) + (1 - _w(7)) * next;
    return reverted.clamp(1, 10).toDouble();
  }

  double _recallStability(double d, double s, double r, FsrsRating g) {
    final hardPenalty = g == FsrsRating.hard ? _w(15) : 1.0;
    final easyBonus = g == FsrsRating.easy ? _w(16) : 1.0;
    return s *
        (math.exp(_w(8)) *
                (11 - d) *
                math.pow(s, -_w(9)) *
                (math.exp(_w(10) * (1 - r)) - 1) *
                hardPenalty *
                easyBonus +
            1);
  }

  double _forgetStability(double d, double s, double r) {
    final next = _w(11) *
        math.pow(d, -_w(12)) *
        (math.pow(s + 1, _w(13)) - 1) *
        math.exp(_w(14) * (1 - r));
    return math.min(next, s);
  }

  /// Met à jour la mémoire après une révision notée [rating] à [now].
  FsrsSchedule review({
    required FsrsMemory memory,
    required FsrsRating rating,
    required DateTime now,
    DateTime? lastReviewedAt,
  }) {
    final FsrsMemory next;
    if (memory.isNew || memory.stability <= 0) {
      next = FsrsMemory(
        stability: _w(rating.value - 1),
        difficulty: _initialDifficulty(rating),
        reps: 1,
        lapses: rating == FsrsRating.again ? 1 : 0,
      );
    } else {
      final elapsed = lastReviewedAt == null
          ? 0.0
          : math.max(0, now.difference(lastReviewedAt).inHours / 24).toDouble();
      final r = retrievability(elapsed, memory.stability);
      final d = _nextDifficulty(memory.difficulty, rating);
      final s = rating == FsrsRating.again
          ? _forgetStability(memory.difficulty, memory.stability, r)
          : _recallStability(memory.difficulty, memory.stability, r, rating);
      next = FsrsMemory(
        stability: s,
        difficulty: d,
        reps: memory.reps + 1,
        lapses: memory.lapses + (rating == FsrsRating.again ? 1 : 0),
      );
    }
    // Un échec revient dès le lendemain ; sinon intervalle FSRS.
    final days = rating == FsrsRating.again ? 1 : intervalDays(next.stability);
    return FsrsSchedule(
      memory: next,
      nextReviewAt: now.add(Duration(days: days)),
    );
  }
}
