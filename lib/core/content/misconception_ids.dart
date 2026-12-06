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

  /// Facteur de conversion sans rapport avec les unités en jeu (`L → mL`
  /// dans une conversion de masse).
  static const unrelatedFactor = 'MC_UNRELATED_FACTOR';

  /// Valeur juste mais nombre de chiffres significatifs incorrect
  /// (`146.1 g` au lieu de `146 g` pour une donnée à 3 chiffres).
  static const significantFigures = 'MC_SIG_FIGS';

  /// Formule reconstruite à l'envers (`n = M / m` au lieu de `n = m / M`).
  static const invertedFormula = 'MC_INVERTED_FORMULA';

  /// Modifie l'indice d'une formule au lieu du coefficient (H2O → H2O2).
  static const changeSubscript = 'MC_CHANGE_SUBSCRIPT';

  /// Équation équilibrée avec des coefficients non réduits (4, 2, 4).
  static const notLowestTerms = 'MC_NOT_LOWEST_TERMS';

  /// Tous les identifiants connus du moteur (contrôle du seed).
  static const all = {
    addNumeratorsAndDenominators,
    inverseOperation,
    oneSideOnly,
    divideAsSubtract,
    invertedFactor,
    unrelatedFactor,
    significantFigures,
    invertedFormula,
    changeSubscript,
    notLowestTerms,
  };
}
