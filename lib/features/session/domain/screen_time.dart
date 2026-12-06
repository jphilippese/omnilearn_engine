/// Budget quotidien de temps d'écran d'un profil (limite fixée par le
/// parent ; 10 min max en Éveil).
class ScreenTimeBudget {
  const ScreenTimeBudget({required this.limit, required this.used});

  final Duration limit;
  final Duration used;

  Duration get remaining {
    final left = limit - used;
    return left.isNegative ? Duration.zero : left;
  }

  bool get isExhausted => remaining == Duration.zero;

  /// Minutes restantes, arrondies au supérieur pour l'affichage.
  int get remainingMinutes => (remaining.inSeconds / 60).ceil();
}
