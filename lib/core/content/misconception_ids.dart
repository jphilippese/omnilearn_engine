/// Identifiants stables des erreurs types (`misconceptions.misconception_id`).
abstract final class MisconceptionIds {
  /// `a/b + c/d = (a+c)/(b+d)` : additionner numérateurs et dénominateurs.
  static const addNumeratorsAndDenominators = 'MC_ADD_NUM_DEN';

  /// Appliquer la même opération au lieu de sa réciproque
  /// (`3x + 5 = 20 → 3x = 25`).
  static const inverseOperation = 'MC_INVERSE_OPERATION';

  /// Transformer un seul membre de l'équation (`3x + 5 = 20 → 3x = 20`).
  static const oneSideOnly = 'MC_ONE_SIDE_ONLY';

  /// Soustraire le coefficient au lieu de diviser (`3x = 15 → x = 12`).
  static const divideAsSubtract = 'MC_DIVIDE_AS_SUBTRACT';

  /// Facteur de conversion placé à l'envers : les unités ne se simplifient
  /// pas (`g × g/mol` au lieu de `g × mol/g`).
  static const invertedFactor = 'MC_INVERTED_FACTOR';

  /// Tous les identifiants connus du moteur (contrôle du seed).
  static const all = {
    addNumeratorsAndDenominators,
    inverseOperation,
    oneSideOnly,
    divideAsSubtract,
    invertedFactor,
  };
}
