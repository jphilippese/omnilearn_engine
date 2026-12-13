import 'rational.dart';

/// Valeur exacte d'une réponse numérique (gabarit `NUMERIC_RESPONSE`) :
/// `q`, `q·π` ou `q·√n` avec `q` rationnel et `n` entier sans facteur carré.
///
/// Couvre les réponses du niveau visé (aires de disques, Pythagore, racines)
/// sans jamais passer par un flottant : deux écritures d'une même valeur
/// (`√12` et `2√3`, `0.5` et `1/2`) sont égales.
class ExactValue implements Comparable<ExactValue> {
  /// Normalise `coefficient·√radicand` (radicand ≥ 1) en extrayant les
  /// facteurs carrés.
  factory ExactValue(
    Rational coefficient, {
    int radicand = 1,
    bool pi = false,
  }) {
    if (radicand < 1) {
      throw ArgumentError.value(radicand, 'radicand', 'entier ≥ 1 attendu');
    }
    if (pi && radicand != 1) {
      throw ArgumentError('π·√n n\'est pas une forme prise en charge');
    }
    if (coefficient.isZero) return zero;
    var outside = 1;
    var inside = radicand;
    for (var f = 2; f * f <= inside; f++) {
      while (inside % (f * f) == 0) {
        inside ~/= f * f;
        outside *= f;
      }
    }
    return ExactValue._(coefficient * Rational(outside), inside, pi);
  }

  const ExactValue._(this.coefficient, this.radicand, this.pi);

  factory ExactValue.rational(Rational value) => ExactValue(value);

  static const zero = ExactValue._(Rational.zero, 1, false);

  /// Plafond des radicandes manipulés (évite tout débordement).
  static const maxRadicand = 1000000;

  final Rational coefficient;

  /// Radicande sans facteur carré ; 1 = pas de racine.
  final int radicand;

  /// Vrai pour `q·π`.
  final bool pi;

  bool get isZero => coefficient.isZero;
  bool get isRational => !pi && radicand == 1;
  bool get isNegative => coefficient.isNegative;

  /// Même « base » (1, π ou √n) : seules ces valeurs s'additionnent.
  bool sameBasis(ExactValue o) =>
      isZero || o.isZero || (pi == o.pi && radicand == o.radicand);

  ExactValue operator -() => ExactValue._(-coefficient, radicand, pi);

  ExactValue operator +(ExactValue o) {
    if (isZero) return o;
    if (o.isZero) return this;
    if (!sameBasis(o)) {
      throw const FormatException('somme de formes différentes (π, √n, q)');
    }
    return ExactValue(coefficient + o.coefficient, radicand: radicand, pi: pi);
  }

  ExactValue operator -(ExactValue o) => this + (-o);

  ExactValue operator *(ExactValue o) {
    if (isZero || o.isZero) return zero;
    if (pi && o.pi) throw const FormatException('π² non pris en charge');
    if ((pi && o.radicand != 1) || (o.pi && radicand != 1)) {
      throw const FormatException('π·√n non pris en charge');
    }
    final product = radicand * o.radicand;
    if (product > maxRadicand) {
      throw const FormatException('radicande trop grand');
    }
    // √a·√b = √(ab) ; le facteur carré éventuel est extrait par le
    // constructeur.
    return ExactValue(
      coefficient * o.coefficient,
      radicand: product,
      pi: pi || o.pi,
    );
  }

  ExactValue operator /(ExactValue o) {
    if (o.isZero) throw const FormatException('division par zéro');
    if (o.pi) {
      if (!pi) {
        throw const FormatException('division par π non prise en charge');
      }
      if (radicand != 1) {
        throw const FormatException('forme non prise en charge');
      }
      return ExactValue(coefficient / o.coefficient);
    }
    // q/(r√n) = q√n/(r·n) : dénominateur rationalisé.
    return this *
        ExactValue(
          Rational.one / (o.coefficient * Rational(o.radicand)),
          radicand: o.radicand,
        );
  }

  /// Puissance entière (exposant de −6 à 6).
  ExactValue pow(int exponent) {
    if (exponent.abs() > 6) throw const FormatException('exposant trop grand');
    var result = ExactValue(Rational.one);
    for (var i = 0; i < exponent.abs(); i++) {
      result = result * this;
    }
    return exponent < 0 ? ExactValue(Rational.one) / result : result;
  }

  /// Racine carrée exacte (valeurs rationnelles positives seulement).
  ExactValue sqrt() {
    if (!isRational) {
      throw const FormatException('racine d\'une forme non rationnelle');
    }
    if (coefficient.isNegative) {
      throw const FormatException('racine d\'un négatif');
    }
    // √(p/q) = √(p·q)/q.
    final n = coefficient.numerator * coefficient.denominator;
    if (n > maxRadicand) throw const FormatException('radicande trop grand');
    return ExactValue(Rational(1, coefficient.denominator), radicand: n);
  }

  /// Valeur approchée, pour ranger les choix A–D uniquement.
  double toDouble() {
    var v = coefficient.toDouble();
    if (radicand != 1) v *= _sqrt(radicand.toDouble());
    if (pi) v *= 3.141592653589793;
    return v;
  }

  static double _sqrt(double x) {
    var r = x;
    for (var i = 0; i < 60; i++) {
      r = (r + x / r) / 2;
    }
    return r;
  }

  @override
  int compareTo(ExactValue other) => toDouble().compareTo(other.toDouble());

  @override
  bool operator ==(Object other) =>
      other is ExactValue &&
      other.coefficient == coefficient &&
      other.radicand == radicand &&
      other.pi == pi;

  @override
  int get hashCode => Object.hash(coefficient, radicand, pi);

  /// Écriture canonique stable : `3/4`, `6*pi`, `-2*sqrt(3)`.
  @override
  String toString() {
    if (isRational) return coefficient.toCanonical();
    final basis = pi ? 'pi' : 'sqrt($radicand)';
    return coefficient == Rational.one
        ? basis
        : '${coefficient.toCanonical()}*$basis';
  }
}
