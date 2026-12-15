import '../../../core/database/enums.dart';

/// Test blanc (TA.2) : chronométré comme un sous-test, ou en entraînement
/// sans chronomètre avec la correction après chaque question.
enum MockTestMode { timed, practice }

/// Format d'un sous-test. Durées du CAT-ASVAB, données à titre indicatif.
abstract final class MockTestSpec {
  static const questionCount = 15;

  static Duration timeLimit(PracticeSubtest subtest) => switch (subtest) {
        PracticeSubtest.arithmeticReasoning => const Duration(minutes: 55),
        PracticeSubtest.mathematicsKnowledge => const Duration(minutes: 31),
      };

  /// Phrase obligatoire sous tout score (Sprint A).
  static const disclaimerEn =
      'This is a practice estimate, not an official ASVAB or AFQT score.';
}

/// Une forme de test blanc disponible (ses questions dans l'ordre).
class MockForm {
  const MockForm({
    required this.subtest,
    required this.form,
    required this.itemIds,
  });

  final PracticeSubtest subtest;
  final String form;
  final List<String> itemIds;
}

/// Issue d'une question d'un test (première réponse seulement).
class MockQuestionOutcome {
  const MockQuestionOutcome({
    required this.itemId,
    required this.conceptId,
    required this.answered,
    required this.correct,
    this.misconceptionId,
  });

  final String itemId;
  final String conceptId;
  final bool answered;
  final bool correct;
  final String? misconceptionId;

  bool get missed => !correct;
}

/// Score de pratique d'un test, dérivé des tentatives (`attempt_events`).
class MockTestScore {
  const MockTestScore({
    required this.correct,
    required this.total,
    required this.unanswered,
    required this.frequentErrors,
    required this.conceptsToReview,
  });

  /// Calcule le score. Erreurs fréquentes : 3 au plus, les plus citées par
  /// les distracteurs choisis ; concepts à revoir : ceux des questions
  /// manquées, du plus au moins manqué (puis dans l'ordre du test).
  factory MockTestScore.compute(List<MockQuestionOutcome> outcomes) {
    final errors = <String, int>{};
    final misses = <String, int>{};
    for (final o in outcomes) {
      if (!o.missed) continue;
      misses[o.conceptId] = (misses[o.conceptId] ?? 0) + 1;
      if (o.misconceptionId case final id?) errors[id] = (errors[id] ?? 0) + 1;
    }
    final order = [for (final o in outcomes) o.conceptId];
    final concepts = misses.keys.toList()
      ..sort((a, b) {
        final byCount = misses[b]!.compareTo(misses[a]!);
        return byCount != 0 ? byCount : order.indexOf(a) - order.indexOf(b);
      });
    final frequent = errors.entries.toList()
      ..sort((a, b) {
        final byCount = b.value.compareTo(a.value);
        return byCount != 0 ? byCount : a.key.compareTo(b.key);
      });
    return MockTestScore(
      correct: outcomes.where((o) => o.correct).length,
      total: outcomes.length,
      unanswered: outcomes.where((o) => !o.answered).length,
      frequentErrors: [
        for (final e in frequent.take(3)) (id: e.key, count: e.value),
      ],
      conceptsToReview: concepts,
    );
  }

  final int correct;
  final int total;
  final int unanswered;
  final List<({String id, int count})> frequentErrors;
  final List<String> conceptsToReview;

  /// Pourcentage arrondi (0 si le test est vide).
  int get percent => total == 0 ? 0 : (correct * 100 / total).round();
}
