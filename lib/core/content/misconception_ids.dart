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

  /// Inéquation multipliée ou divisée par un négatif sans inverser le sens
  /// (`-2x < 6 → x < -3`). Sprint A ; déclarée dans le contenu avec les
  /// items d'inéquations (TA.1b).
  static const inequalityNoFlip = 'MC_INEQUALITY_NO_FLIP';

  // --- Module ASVAB (TA.1b) : erreurs types citées par les distracteurs
  // `NUMERIC_RESPONSE`, rédigées en anglais (concepts réservés).

  /// Reste d'une division mal interprété (50 personnes, vans de 12 → 4).
  static const remainderIgnored = 'MC_REMAINDER_IGNORED';

  /// Compare les prix totaux au lieu des prix unitaires.
  static const unitPriceTotal = 'MC_UNIT_PRICE_TOTAL';

  /// Intérêt simple : mois utilisés comme des années.
  static const interestMonths = 'MC_INTEREST_MONTHS';

  /// Travail combiné : moyenne des durées au lieu de la somme des débits.
  static const workRatesAveraged = 'MC_WORK_RATES_AVERAGED';

  /// Moyenne divisée par un mauvais effectif.
  static const meanWrongCount = 'MC_MEAN_WRONG_COUNT';

  /// Unités américaines traitées en base 10 (1 ft = 10 in).
  static const customaryDecimal = 'MC_CUSTOMARY_DECIMAL';

  /// PGCD et PPCM inversés.
  static const gcfLcmSwap = 'MC_GCF_LCM_SWAP';

  /// −3² lu comme (−3)².
  static const negativeSquare = 'MC_NEGATIVE_SQUARE';

  /// x³ · x⁴ = x¹² : exposants multipliés au lieu d'être additionnés.
  static const exponentProduct = 'MC_EXPONENT_PRODUCT';

  /// √64 = 32 : moitié au lieu de racine carrée.
  static const sqrtHalf = 'MC_SQRT_HALF';

  /// 3(x + 4) = 3x + 4 : distributivité sur le premier terme seulement.
  static const distributeFirstOnly = 'MC_DISTRIBUTE_FIRST_ONLY';

  /// (x − 3)(x + 5) = 0 → x = −3 ou 5 : signe des racines inversé.
  static const rootSign = 'MC_ROOT_SIGN';

  /// Complémentaire et supplémentaire confondus (90° / 180°).
  static const supplementComplement = 'MC_SUPPLEMENT_COMPLEMENT';

  /// Périmètre donné quand l'aire est demandée, ou l'inverse.
  static const areaPerimeter = 'MC_AREA_PERIMETER';

  /// Pythagore : côtés additionnés sans les carrés (6 et 8 → 14).
  static const pythagorasNoSquare = 'MC_PYTHAGORAS_NO_SQUARE';

  /// Diamètre utilisé comme rayon.
  static const radiusDiameter = 'MC_RADIUS_DIAMETER';

  /// Arêtes doublées → volume doublé (au lieu de × 8).
  static const volumeLinearScale = 'MC_VOLUME_LINEAR_SCALE';

  /// Probabilité : cas favorables ÷ cas défavorables.
  static const probabilityOdds = 'MC_PROBABILITY_ODDS';

  /// Erreurs types du module ASVAB.
  static const asvab = {
    remainderIgnored,
    unitPriceTotal,
    interestMonths,
    workRatesAveraged,
    meanWrongCount,
    customaryDecimal,
    gcfLcmSwap,
    negativeSquare,
    exponentProduct,
    sqrtHalf,
    distributeFirstOnly,
    rootSign,
    supplementComplement,
    areaPerimeter,
    pythagorasNoSquare,
    radiusDiameter,
    volumeLinearScale,
    probabilityOdds,
  };

  /// Erreurs types du fil principal : toutes déclarées dans le seed du
  /// pilote, avec indices et question tuteur.
  static const core = {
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

  /// Tous les identifiants connus des moteurs (contrôle du seed).
  static const all = {...core, inequalityNoFlip, ...asvab};
}
