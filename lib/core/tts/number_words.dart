import '../database/enums.dart';

/// Nombres entiers en toutes lettres (EN, FR, ES) pour la lecture vocale :
/// les voix système lisent mal `3.14` en français ou `3,14` en anglais, on
/// leur passe donc des mots.
abstract final class NumberWords {
  /// Entier en toutes lettres, de −999 999 999 à 999 999 999 ; au-delà,
  /// les chiffres sont rendus tels quels.
  static String cardinal(int n, AppLocale locale) {
    if (n < 0) return '${_minus(locale)} ${cardinal(-n, locale)}';
    if (n > 999999999) return '$n';
    return switch (locale) {
      AppLocale.en => _en(n),
      AppLocale.fr => _fr(n),
      AppLocale.es => _es(n),
    };
  }

  static String _minus(AppLocale locale) => switch (locale) {
        AppLocale.en => 'minus',
        AppLocale.fr => 'moins',
        AppLocale.es => 'menos',
      };

  // --- Anglais -------------------------------------------------------------

  static const _enUnits = [
    'zero', 'one', 'two', 'three', 'four', 'five', 'six', 'seven', 'eight', //
    'nine', 'ten', 'eleven', 'twelve', 'thirteen', 'fourteen', 'fifteen',
    'sixteen', 'seventeen', 'eighteen', 'nineteen',
  ];
  static const _enTens = [
    '', '', 'twenty', 'thirty', 'forty', 'fifty', 'sixty', 'seventy', //
    'eighty', 'ninety',
  ];

  static String _en(int n) {
    if (n < 20) return _enUnits[n];
    if (n < 100) {
      final rest = n % 10;
      return rest == 0
          ? _enTens[n ~/ 10]
          : '${_enTens[n ~/ 10]}-${_enUnits[rest]}';
    }
    if (n < 1000) {
      final rest = n % 100;
      final head = '${_enUnits[n ~/ 100]} hundred';
      return rest == 0 ? head : '$head ${_en(rest)}';
    }
    return _grouped(n, _en, (count, scale) {
      final name = scale == 1000 ? 'thousand' : 'million';
      return '${_en(count)} $name';
    });
  }

  // --- Français ------------------------------------------------------------

  static const _frUnits = [
    'zéro', 'un', 'deux', 'trois', 'quatre', 'cinq', 'six', 'sept', 'huit', //
    'neuf', 'dix', 'onze', 'douze', 'treize', 'quatorze', 'quinze', 'seize',
    'dix-sept', 'dix-huit', 'dix-neuf',
  ];
  static const _frTens = [
    '', '', 'vingt', 'trente', 'quarante', 'cinquante', 'soixante', //
  ];

  static String _fr(int n) {
    if (n < 20) return _frUnits[n];
    if (n < 70) {
      final rest = n % 10;
      final tens = _frTens[n ~/ 10];
      if (rest == 0) return tens;
      return rest == 1 ? '$tens et un' : '$tens-${_frUnits[rest]}';
    }
    if (n < 80) return n == 71 ? 'soixante et onze' : 'soixante-${_fr(n - 60)}';
    if (n < 100) {
      return n == 80 ? 'quatre-vingts' : 'quatre-vingt-${_fr(n - 80)}';
    }
    if (n < 1000) {
      final hundreds = n ~/ 100;
      final rest = n % 100;
      final head = hundreds == 1 ? 'cent' : '${_frUnits[hundreds]} cent';
      if (rest == 0) return hundreds == 1 ? head : '${head}s';
      return '$head ${_fr(rest)}';
    }
    return _grouped(n, _fr, (count, scale) {
      if (scale == 1000) {
        if (count == 1) return 'mille';
        // « quatre-vingts » et « deux cents » perdent leur s devant mille.
        var words = _fr(count);
        if (words.endsWith('cents') || words.endsWith('vingts')) {
          words = words.substring(0, words.length - 1);
        }
        return '$words mille';
      }
      return count == 1 ? 'un million' : '${_fr(count)} millions';
    });
  }

  // --- Espagnol ------------------------------------------------------------

  static const _esUnits = [
    'cero', 'uno', 'dos', 'tres', 'cuatro', 'cinco', 'seis', 'siete', //
    'ocho', 'nueve', 'diez', 'once', 'doce', 'trece', 'catorce', 'quince',
    'dieciséis', 'diecisiete', 'dieciocho', 'diecinueve', 'veinte',
    'veintiuno', 'veintidós', 'veintitrés', 'veinticuatro', 'veinticinco',
    'veintiséis', 'veintisiete', 'veintiocho', 'veintinueve',
  ];
  static const _esTens = [
    '', '', '', 'treinta', 'cuarenta', 'cincuenta', 'sesenta', 'setenta', //
    'ochenta', 'noventa',
  ];
  static const _esHundreds = [
    '', 'ciento', 'doscientos', 'trescientos', 'cuatrocientos', //
    'quinientos', 'seiscientos', 'setecientos', 'ochocientos',
    'novecientos',
  ];

  static String _es(int n) {
    if (n < 30) return _esUnits[n];
    if (n < 100) {
      final rest = n % 10;
      final tens = _esTens[n ~/ 10];
      return rest == 0 ? tens : '$tens y ${_esUnits[rest]}';
    }
    if (n == 100) return 'cien';
    if (n < 1000) {
      final rest = n % 100;
      final head = _esHundreds[n ~/ 100];
      return rest == 0 ? head : '$head ${_es(rest)}';
    }
    return _grouped(n, _es, (count, scale) {
      if (scale == 1000) return count == 1 ? 'mil' : '${_esApocope(count)} mil';
      return count == 1 ? 'un millón' : '${_esApocope(count)} millones';
    });
  }

  /// « uno » devient « un » devant un nom (veintiún mil, un millón).
  static String _esApocope(int n) {
    final words = _es(n);
    if (words.endsWith('veintiuno')) {
      return '${words.substring(0, words.length - 9)}veintiún';
    }
    if (words.endsWith('uno')) {
      return '${words.substring(0, words.length - 3)}un';
    }
    return words;
  }

  // --- Commun --------------------------------------------------------------

  /// Découpe en millions / milliers / reste (n ≥ 1000).
  static String _grouped(
    int n,
    String Function(int) below1000,
    String Function(int count, int scale) scaled,
  ) {
    final parts = <String>[];
    final millions = n ~/ 1000000;
    final thousands = (n ~/ 1000) % 1000;
    final rest = n % 1000;
    if (millions > 0) parts.add(scaled(millions, 1000000));
    if (thousands > 0) parts.add(scaled(thousands, 1000));
    if (rest > 0) parts.add(below1000(rest));
    return parts.join(' ');
  }
}
