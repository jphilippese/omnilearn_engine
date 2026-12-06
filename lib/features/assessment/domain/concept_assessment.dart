/// Résultats d'évaluation d'un concept pour un profil, dérivés de
/// `attempt_events` (séances non tutorées uniquement).
///
/// Un item de test est « réussi » si toutes ses tentatives sont justes :
/// pas d'indice possible en test, la première erreur le fait échouer.
class ConceptAssessment {
  const ConceptAssessment({
    required this.conceptId,
    this.preTotal = 0,
    this.prePassed = 0,
    this.postTotal = 0,
    this.postPassed = 0,
    this.postLastAt,
    this.practiceLastAt,
    this.jPlus7LastAt,
    this.placementTotal = 0,
    this.placementPassed = 0,
  });

  /// Seuil de réussite d'un post-test (maîtrise confirmée).
  static const masteryPassPct = 80.0;

  /// Délai du rappel après la maîtrise confirmée.
  static const jPlus7Delay = Duration(days: 7);

  final String conceptId;
  final int preTotal;
  final int prePassed;
  final int postTotal;
  final int postPassed;
  final DateTime? postLastAt;
  final DateTime? practiceLastAt;
  final DateTime? jPlus7LastAt;
  final int placementTotal;
  final int placementPassed;

  bool get preDone => preTotal > 0;
  bool get postDone => postTotal > 0;

  double? get prePct => preTotal == 0 ? null : 100 * prePassed / preTotal;
  double? get postPct => postTotal == 0 ? null : 100 * postPassed / postTotal;

  /// Gain pré → post en points de pourcentage (null sans les deux tests).
  double? get gainPts {
    final pre = prePct;
    final post = postPct;
    return pre == null || post == null ? null : post - pre;
  }

  /// Maîtrise confirmée par le post-test.
  bool get mastered => (postPct ?? 0) >= masteryPassPct;

  /// Date de la maîtrise confirmée (dernier post-test réussi).
  DateTime? get masteredAt => mastered ? postLastAt : null;

  /// Rappel J+7 dû à [now] : 7 jours après la maîtrise, pas encore fait
  /// depuis.
  bool jPlus7DueAt(DateTime now) {
    final at = masteredAt;
    if (at == null || now.isBefore(at.add(jPlus7Delay))) return false;
    final last = jPlus7LastAt;
    return last == null || last.isBefore(at);
  }

  /// Post-test à (re)passer : jamais fait, ou échoué puis pratique reprise.
  bool postTestWanted({required double masteryPct}) {
    if (mastered || masteryPct < masteryPassPct) return false;
    final last = postLastAt;
    if (last == null) return true;
    final practice = practiceLastAt;
    return practice != null && practice.isAfter(last);
  }
}
