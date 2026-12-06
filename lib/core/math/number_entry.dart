import '../database/enums.dart';
import 'rational.dart';

/// Touches du clavier mathématique structuré.
enum KeypadKey {
  d0,
  d1,
  d2,
  d3,
  d4,
  d5,
  d6,
  d7,
  d8,
  d9,
  decimal,
  sign,
  fraction,
  backspace,
  clear;

  int? get digit => index <= d9.index ? index : null;
}

/// Nombre saisi au clavier structuré (zéro texte libre).
///
/// La saisie est une structure — signe, partie entière, décimales,
/// dénominateur — et non une chaîne : une écriture invalide (`3,,2`, `1/`,
/// lettres…) est impossible par construction. Le séparateur décimal n'existe
/// qu'à l'affichage (`,` en FR, `.` en EN) ; le JSON utilise la forme
/// canonique avec un point.
class NumberEntry {
  const NumberEntry({
    this.negative = false,
    this.whole = '',
    this.decimals,
    this.denominator,
  });

  /// Relit une écriture canonique (`"-2.50"`, `"3/4"`), décimales conservées
  /// telles quelles (les zéros finaux comptent pour les chiffres significatifs).
  factory NumberEntry.parseCanonical(String text) {
    final match =
        RegExp(r'^(-?)(\d*)(?:(\.)(\d*))?(?:(/)(\d*))?$').firstMatch(text);
    if (match == null || (match.group(3) != null && match.group(5) != null)) {
      throw FormatException('Saisie invalide : "$text"');
    }
    return NumberEntry(
      negative: match.group(1) == '-',
      whole: match.group(2) ?? '',
      decimals: match.group(3) == null ? null : match.group(4) ?? '',
      denominator: match.group(5) == null ? null : match.group(6) ?? '',
    );
  }

  static const empty = NumberEntry();

  /// Chiffres maximum par partie (évite les débordements d'entiers).
  static const maxDigits = 9;

  final bool negative;
  final String whole;

  /// Décimales saisies (null = pas de séparateur saisi).
  final String? decimals;

  /// Dénominateur (null = pas de barre de fraction saisie).
  final String? denominator;

  bool get isEmpty =>
      !negative && whole.isEmpty && decimals == null && denominator == null;
  bool get isFraction => denominator != null;
  bool get hasDecimal => decimals != null;

  /// Applique une touche ; une touche sans effet possible renvoie `this`.
  NumberEntry press(
    KeypadKey key, {
    bool allowDecimal = true,
    bool allowNegative = true,
    bool allowFraction = true,
  }) {
    final digit = key.digit;
    if (digit != null) {
      if (denominator != null) {
        if (denominator!.length >= maxDigits) return this;
        return _copy(denominator: '$denominator$digit');
      }
      if (decimals != null) {
        if (decimals!.length >= maxDigits) return this;
        return _copy(decimals: '$decimals$digit');
      }
      if (whole.length >= maxDigits) return this;
      // Pas de zéros non significatifs en tête (« 007 » → « 7 »).
      return _copy(whole: whole == '0' ? '$digit' : '$whole$digit');
    }
    switch (key) {
      case KeypadKey.decimal:
        if (!allowDecimal || decimals != null || denominator != null) {
          return this;
        }
        return _copy(whole: whole.isEmpty ? '0' : whole, decimals: '');
      case KeypadKey.sign:
        if (!allowNegative) return this;
        return _copy(negative: !negative);
      case KeypadKey.fraction:
        if (!allowFraction ||
            denominator != null ||
            decimals != null ||
            whole.isEmpty) {
          return this;
        }
        return _copy(denominator: '');
      case KeypadKey.backspace:
        if (denominator != null) {
          return denominator!.isEmpty
              ? _copy(clearDenominator: true)
              : _copy(
                  denominator:
                      denominator!.substring(0, denominator!.length - 1),
                );
        }
        if (decimals != null) {
          return decimals!.isEmpty
              ? _copy(clearDecimals: true)
              : _copy(decimals: decimals!.substring(0, decimals!.length - 1));
        }
        if (whole.isNotEmpty) {
          return _copy(whole: whole.substring(0, whole.length - 1));
        }
        return negative ? _copy(negative: false) : this;
      case KeypadKey.clear:
        return empty;
      default:
        return this;
    }
  }

  NumberEntry _copy({
    bool? negative,
    String? whole,
    String? decimals,
    String? denominator,
    bool clearDecimals = false,
    bool clearDenominator = false,
  }) =>
      NumberEntry(
        negative: negative ?? this.negative,
        whole: whole ?? this.whole,
        decimals: clearDecimals ? null : decimals ?? this.decimals,
        denominator: clearDenominator ? null : denominator ?? this.denominator,
      );

  /// Valeur exacte, ou null si la saisie est incomplète (`""`, `"3/"`,
  /// `"3/0"`, `"2,"`).
  Rational? toRational() {
    if (whole.isEmpty) return null;
    if (decimals != null && decimals!.isEmpty) return null;
    if (denominator != null) {
      if (denominator!.isEmpty) return null;
      final den = int.parse(denominator!);
      if (den == 0) return null;
      return Rational(int.parse(whole) * (negative ? -1 : 1), den);
    }
    return Rational.tryParse(toCanonical());
  }

  bool get isComplete => toRational() != null;

  /// Forme canonique (séparateur `.`), stable pour `submitted_blocks_json`.
  String toCanonical() => [
        if (negative) '-',
        whole,
        if (decimals != null) '.$decimals',
        if (denominator != null) '/$denominator',
      ].join();

  /// Affichage localisé, ex. `−3,5` (FR) ou `−3.5` (EN).
  String display(DecimalSeparator separator) => [
        if (negative) '−',
        whole,
        if (decimals != null) '${separator.code}$decimals',
        if (denominator != null) '/$denominator',
      ].join();

  /// Plage du nombre de chiffres significatifs de la saisie.
  ///
  /// Les zéros finaux d'un entier sans séparateur (`1500`) sont ambigus :
  /// la plage va alors de 2 à 4. Null pour une fraction ou une saisie vide.
  ({int min, int max})? get significantFigures {
    if (denominator != null || whole.isEmpty) return null;
    final digits = '$whole${decimals ?? ''}';
    final firstNonZero = digits.split('').indexWhere((c) => c != '0');
    if (firstNonZero < 0) {
      // « 0 », « 0,00 » : on compte les zéros après le séparateur.
      final n = decimals == null ? 1 : decimals!.length.clamp(1, maxDigits);
      return (min: n, max: n);
    }
    final significant = digits.substring(firstNonZero);
    if (decimals != null) {
      return (min: significant.length, max: significant.length);
    }
    final trimmed = significant.replaceFirst(RegExp(r'0+$'), '');
    return (min: trimmed.length, max: significant.length);
  }

  @override
  bool operator ==(Object other) =>
      other is NumberEntry &&
      other.negative == negative &&
      other.whole == whole &&
      other.decimals == decimals &&
      other.denominator == denominator;

  @override
  int get hashCode => Object.hash(negative, whole, decimals, denominator);

  @override
  String toString() => toCanonical();
}

/// Mise en forme localisée des nombres exacts.
abstract final class NumberFormatting {
  /// Texte simple : `3/4`, `−2,5` (FR) ou `-2.5` (EN).
  static String plain(
    Rational value,
    DecimalSeparator separator, {
    bool preferDecimal = false,
  }) {
    final decimal = preferDecimal ? value.toDecimalString() : null;
    final raw = decimal ?? value.toCanonical();
    return raw.replaceAll('.', separator.code).replaceAll('-', '−');
  }

  /// TeX pour `flutter_math_fork` : `\frac{3}{4}`, `2{,}5`.
  static String tex(
    Rational value,
    DecimalSeparator separator, {
    bool preferDecimal = false,
  }) {
    final decimal =
        preferDecimal || value.isInteger ? value.toDecimalString() : null;
    if (decimal != null) {
      // `{,}` évite l'espace que TeX ajoute après une virgule.
      return decimal.replaceAll(
        '.',
        separator == DecimalSeparator.comma ? '{,}' : '.',
      );
    }
    final sign = value.isNegative ? '-' : '';
    return '$sign\\frac{${value.numerator.abs()}}{${value.denominator}}';
  }

  /// TeX d'une saisie en cours (case vide = carré).
  static String entryTex(NumberEntry entry, DecimalSeparator separator) {
    if (entry.isEmpty) return r'\square';
    final sign = entry.negative ? '-' : '';
    final whole = entry.whole.isEmpty ? r'\square' : entry.whole;
    if (entry.denominator != null) {
      final den = entry.denominator!.isEmpty ? r'\square' : entry.denominator!;
      return '$sign\\frac{$whole}{$den}';
    }
    if (entry.decimals != null) {
      final sep = separator == DecimalSeparator.comma ? '{,}' : '.';
      return '$sign$whole$sep${entry.decimals}';
    }
    return '$sign$whole';
  }
}
