/// Fraction positive exacte `numerator / denominator` (non simplifiée).
///
/// L'égalité `==` est structurelle (2/4 != 1/2) ; l'égalité de valeur passe
/// par [isEquivalentTo].
class Fraction {
  const Fraction(this.numerator, this.denominator)
      : assert(numerator >= 0, 'numérateur négatif'),
        assert(denominator > 0, 'dénominateur nul ou négatif');

  /// Lit `{"num": a, "den": b}` (format des `params_json`).
  factory Fraction.fromJson(Map<String, Object?> json) {
    final num = json['num'];
    final den = json['den'];
    if (num is! int || den is! int || num < 0 || den <= 0) {
      throw FormatException('Fraction invalide : $json');
    }
    return Fraction(num, den);
  }

  final int numerator;
  final int denominator;

  Map<String, Object?> toJson() => {'num': numerator, 'den': denominator};

  bool isEquivalentTo(Fraction other) =>
      numerator * other.denominator == other.numerator * denominator;

  Fraction get reduced {
    if (numerator == 0) return Fraction(0, 1);
    final g = numerator.gcd(denominator);
    return Fraction(numerator ~/ g, denominator ~/ g);
  }

  /// Somme exacte, simplifiée.
  Fraction operator +(Fraction other) => Fraction(
        numerator * other.denominator + other.numerator * denominator,
        denominator * other.denominator,
      ).reduced;

  /// Somme erronée `(a+c)/(b+d)` produite par l'erreur type MC_ADD_NUM_DEN.
  Fraction naiveSum(Fraction other) => Fraction(
        numerator + other.numerator,
        denominator + other.denominator,
      );

  double get value => numerator / denominator;

  @override
  bool operator ==(Object other) =>
      other is Fraction &&
      other.numerator == numerator &&
      other.denominator == denominator;

  @override
  int get hashCode => Object.hash(numerator, denominator);

  @override
  String toString() => '$numerator/$denominator';
}
