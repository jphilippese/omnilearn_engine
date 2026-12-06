/// Nombre rationnel exact, toujours réduit, dénominateur strictement positif.
///
/// Utilisé par les gabarits à étapes pour comparer des réponses sans erreur
/// d'arrondi (`0.5 == 1/2`).
class Rational implements Comparable<Rational> {
  factory Rational(int numerator, [int denominator = 1]) {
    if (denominator == 0) {
      throw ArgumentError.value(denominator, 'denominator', 'nul');
    }
    if (numerator == 0) return const Rational._(0, 1);
    final sign = denominator < 0 ? -1 : 1;
    final g = numerator.abs().gcd(denominator.abs());
    return Rational._(sign * numerator ~/ g, sign * denominator ~/ g);
  }

  const Rational._(this.numerator, this.denominator);

  static const zero = Rational._(0, 1);
  static const one = Rational._(1, 1);

  /// Lit une écriture canonique : `"5"`, `"-2.5"`, `"3/4"`, `"-1/3"`.
  /// Le séparateur décimal canonique est toujours le point.
  static Rational parse(String text) {
    final value = tryParse(text);
    if (value == null) throw FormatException('Nombre invalide : "$text"');
    return value;
  }

  static Rational? tryParse(String text) {
    final s = text.trim();
    final slash = s.indexOf('/');
    if (slash >= 0) {
      final num = int.tryParse(s.substring(0, slash));
      final den = int.tryParse(s.substring(slash + 1));
      if (num == null || den == null || den == 0) return null;
      return Rational(num, den);
    }
    final match = RegExp(r'^(-?)(\d+)(?:\.(\d+))?$').firstMatch(s);
    if (match == null) return null;
    final negative = match.group(1) == '-';
    final decimals = match.group(3) ?? '';
    var den = 1;
    for (var i = 0; i < decimals.length; i++) {
      den *= 10;
    }
    final num = int.parse('${match.group(2)}$decimals');
    return Rational(negative ? -num : num, den);
  }

  final int numerator;
  final int denominator;

  bool get isZero => numerator == 0;
  bool get isInteger => denominator == 1;
  bool get isNegative => numerator < 0;

  /// Vrai si l'écriture décimale est finie (dénominateur en 2^a·5^b).
  bool get hasTerminatingDecimal {
    var d = denominator;
    while (d % 2 == 0) {
      d ~/= 2;
    }
    while (d % 5 == 0) {
      d ~/= 5;
    }
    return d == 1;
  }

  Rational operator +(Rational o) => Rational(
        numerator * o.denominator + o.numerator * denominator,
        denominator * o.denominator,
      );

  Rational operator -(Rational o) => this + (-o);

  Rational operator -() => Rational._(-numerator, denominator);

  Rational operator *(Rational o) =>
      Rational(numerator * o.numerator, denominator * o.denominator);

  Rational operator /(Rational o) {
    if (o.isZero) throw ArgumentError.value(o, 'o', 'division par zéro');
    return Rational(numerator * o.denominator, denominator * o.numerator);
  }

  Rational abs() => isNegative ? -this : this;

  double toDouble() => numerator / denominator;

  /// Écriture décimale exacte (séparateur `.`), ou null si infinie.
  String? toDecimalString() {
    if (!hasTerminatingDecimal) return null;
    if (isInteger) return '$numerator';
    var scale = 1;
    var digits = 0;
    while (scale % denominator != 0) {
      scale *= 10;
      digits++;
    }
    final scaled = (numerator.abs() * (scale ~/ denominator)).toString();
    final padded = scaled.padLeft(digits + 1, '0');
    final intPart = padded.substring(0, padded.length - digits);
    final fracPart = padded.substring(padded.length - digits);
    return '${isNegative ? '-' : ''}$intPart.$fracPart';
  }

  /// Écriture canonique stable (`"3/4"`, `"-5"`), pour le JSON.
  String toCanonical() => isInteger ? '$numerator' : '$numerator/$denominator';

  @override
  int compareTo(Rational other) =>
      (numerator * other.denominator).compareTo(other.numerator * denominator);

  @override
  bool operator ==(Object other) =>
      other is Rational &&
      other.numerator == numerator &&
      other.denominator == denominator;

  @override
  int get hashCode => Object.hash(numerator, denominator);

  @override
  String toString() => toCanonical();
}
