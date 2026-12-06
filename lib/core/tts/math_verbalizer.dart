import '../database/enums.dart';
import 'number_words.dart';

/// Nom d'une unité dans une langue (singulier, pluriel).
typedef _UnitName = (String, String);

/// Transforme un texte d'exercice en texte « parlable » pour une voix
/// système : nombres en lettres avec le séparateur décimal de la langue
/// (`3,14` → « trois virgule quatorze »), fractions (`3/4` → « trois
/// quarts »), unités (`km/h` → « kilomètres par heure ») et opérateurs.
///
/// Le texte reste lisible tel quel pour l'écran : la verbalisation ne sert
/// qu'à la voix.
class MathVerbalizer {
  const MathVerbalizer(this.locale);

  final AppLocale locale;

  static const _units = <String, Map<AppLocale, _UnitName>>{
    'km': {
      AppLocale.en: ('kilometre', 'kilometres'),
      AppLocale.fr: ('kilomètre', 'kilomètres'),
      AppLocale.es: ('kilómetro', 'kilómetros'),
    },
    'm': {
      AppLocale.en: ('metre', 'metres'),
      AppLocale.fr: ('mètre', 'mètres'),
      AppLocale.es: ('metro', 'metros'),
    },
    'cm': {
      AppLocale.en: ('centimetre', 'centimetres'),
      AppLocale.fr: ('centimètre', 'centimètres'),
      AppLocale.es: ('centímetro', 'centímetros'),
    },
    'mm': {
      AppLocale.en: ('millimetre', 'millimetres'),
      AppLocale.fr: ('millimètre', 'millimètres'),
      AppLocale.es: ('milímetro', 'milímetros'),
    },
    'kg': {
      AppLocale.en: ('kilogram', 'kilograms'),
      AppLocale.fr: ('kilogramme', 'kilogrammes'),
      AppLocale.es: ('kilogramo', 'kilogramos'),
    },
    'g': {
      AppLocale.en: ('gram', 'grams'),
      AppLocale.fr: ('gramme', 'grammes'),
      AppLocale.es: ('gramo', 'gramos'),
    },
    'mg': {
      AppLocale.en: ('milligram', 'milligrams'),
      AppLocale.fr: ('milligramme', 'milligrammes'),
      AppLocale.es: ('miligramo', 'miligramos'),
    },
    'L': {
      AppLocale.en: ('litre', 'litres'),
      AppLocale.fr: ('litre', 'litres'),
      AppLocale.es: ('litro', 'litros'),
    },
    'mL': {
      AppLocale.en: ('millilitre', 'millilitres'),
      AppLocale.fr: ('millilitre', 'millilitres'),
      AppLocale.es: ('mililitro', 'mililitros'),
    },
    'h': {
      AppLocale.en: ('hour', 'hours'),
      AppLocale.fr: ('heure', 'heures'),
      AppLocale.es: ('hora', 'horas'),
    },
    'min': {
      AppLocale.en: ('minute', 'minutes'),
      AppLocale.fr: ('minute', 'minutes'),
      AppLocale.es: ('minuto', 'minutos'),
    },
    's': {
      AppLocale.en: ('second', 'seconds'),
      AppLocale.fr: ('seconde', 'secondes'),
      AppLocale.es: ('segundo', 'segundos'),
    },
    'mol': {
      AppLocale.en: ('mole', 'moles'),
      AppLocale.fr: ('mole', 'moles'),
      AppLocale.es: ('mol', 'moles'),
    },
    '€': {
      AppLocale.en: ('euro', 'euros'),
      AppLocale.fr: ('euro', 'euros'),
      AppLocale.es: ('euro', 'euros'),
    },
    '%': {
      AppLocale.en: ('percent', 'percent'),
      AppLocale.fr: ('pour cent', 'pour cent'),
      AppLocale.es: ('por ciento', 'por ciento'),
    },
  };

  /// Unités lues même sans nombre devant (sans ambiguïté avec un mot).
  static const _standaloneUnits = {'km', 'cm', 'mm', 'kg', 'mg', 'mL', 'mol'};

  /// Symboles d'unités, les plus longs d'abord pour l'alternance regex.
  static final _unitAlternation = (_units.keys.toList()
        ..sort((a, b) => b.length.compareTo(a.length)))
      .map(RegExp.escape)
      .join('|');

  /// Nombre (entier ou décimal), fraction d'entiers, unité éventuelle.
  static final _quantity = RegExp(
    r'(?<![\p{L}\d.,/])(\d+)(?:([.,])(\d+))?'
    r'(?:\s*/\s*(\d+)(?![.,]\d))?'
    '(?:\\s?((?:$_unitAlternation)(?:/(?:$_unitAlternation))?)(?![\\p{L}]))?',
    unicode: true,
  );

  /// Lettre sur nombre (`x/4`).
  static final _letterFraction = RegExp(
    r'(?<![\p{L}])(\p{L})\s*/\s*(\d+)',
    unicode: true,
  );

  /// Unité composée ou non ambiguë sans nombre (`m/s`, `km`).
  static final _bareUnit = RegExp(
    '(?<![\\p{L}\\d])((?:$_unitAlternation)(?:/(?:$_unitAlternation))?)'
    r'(?![\p{L}\d])',
    unicode: true,
  );

  /// Signe moins collé à un nombre (`-5`), hors mots composés.
  static final _hyphenMinus = RegExp(r'(?<=^|[\s(=])-(?=\s?\d)');

  String verbalize(String text) {
    var out = text.replaceAll(_hyphenMinus, '−');
    out = out.replaceAllMapped(_quantity, (m) {
      final words = _quantityWords(m);
      // « 2x » → « deux x » : on sépare le nombre d'une lettre collée.
      final glued = m.end < m.input.length &&
          RegExp(r'\p{L}', unicode: true).hasMatch(m.input[m.end]);
      return glued ? '$words ' : words;
    });
    out = out.replaceAllMapped(
      _letterFraction,
      (m) => '${m[1]} ${_over()} ${_int(int.parse(m[2]!))}',
    );
    out = out.replaceAllMapped(_bareUnit, (m) {
      final unit = m[1]!;
      if (!unit.contains('/') && !_standaloneUnits.contains(unit)) return unit;
      return _unitWords(unit, plural: true);
    });
    for (final (symbol, words) in _operators()) {
      out = out.replaceAll(symbol, ' $words ');
    }
    return out.replaceAll(RegExp(r'[ \t]{2,}'), ' ').trim();
  }

  /// Nombre écrit sous forme canonique (`3.14`, `-5`, `3/4`) en lettres.
  String number(String canonical) {
    final negative = canonical.startsWith('-') || canonical.startsWith('−');
    final body = negative ? canonical.substring(1) : canonical;
    final m = RegExp(r'^(\d+)(?:\.(\d+))?(?:/(\d+))?$').firstMatch(body);
    if (m == null) return canonical;
    final words = m[3] != null
        ? fraction(int.parse(m[1]!), int.parse(m[3]!))
        : _decimal(m[1]!, m[2]);
    return negative ? '${_minusWord()} $words' : words;
  }

  /// Fraction `num/den` à la manière d'un enseignant (« trois quarts »).
  String fraction(int num, int den) {
    final name = _denominatorName(den);
    if (name == null) return '${_int(num)} ${_over()} ${_int(den)}';
    final plural = locale == AppLocale.fr ? num >= 2 : num != 1;
    final numWords = num == 1 && locale == AppLocale.es ? 'un' : _int(num);
    return '$numWords ${plural ? name.$2 : name.$1}';
  }

  String _quantityWords(Match m) {
    final intPart = m[1]!;
    final separator = m[2];
    final decimals = m[3];
    final den = m[4];
    final unit = m[5];

    // Le séparateur qui n'est pas celui de la langue reste du texte
    // (ex. « 1,2,3 » en anglais), sauf le point, toujours compris.
    if (separator == ',' && locale == AppLocale.en) {
      return m[0]!.replaceFirst(
        '$intPart,$decimals',
        '${_int(int.parse(intPart))}, ${_int(int.parse(decimals!))}',
      );
    }

    final String words;
    final double value;
    if (den != null) {
      words = fraction(int.parse(intPart), int.parse(den));
      value = int.parse(intPart) / int.parse(den);
    } else {
      words = _decimal(intPart, decimals);
      value = double.parse('$intPart.${decimals ?? '0'}');
    }
    if (unit == null) return words;
    if (den != null) {
      // « trois quarts d'heure » : complément au singulier.
      final unitWord = _unitWords(unit, plural: false);
      final connector = _fractionUnitConnector();
      final elided =
          locale == AppLocale.fr && RegExp('^[aeiouyéèh]').hasMatch(unitWord);
      return elided ? "$words d'$unitWord" : '$words $connector$unitWord';
    }
    final plural = locale == AppLocale.fr ? value >= 2 : value != 1;
    return '$words ${_unitWords(unit, plural: plural)}';
  }

  String _decimal(String intPart, String? decimals) {
    final whole = _int(int.parse(intPart));
    if (decimals == null) return whole;
    final String fractional;
    if (locale == AppLocale.en || decimals.length > 3) {
      // Anglais : « three point one four » ; longues suites chiffre à chiffre.
      fractional = decimals.split('').map((d) => _int(int.parse(d))).join(' ');
    } else {
      final zeros = RegExp('^0*').firstMatch(decimals)![0]!.length;
      final rest = decimals.substring(zeros);
      fractional = [
        for (var i = 0; i < zeros; i++) _int(0),
        if (rest.isNotEmpty) _int(int.parse(rest)),
      ].join(' ');
    }
    return '$whole ${_decimalWord()} $fractional';
  }

  String _unitWords(String unit, {required bool plural}) {
    final parts = unit.split('/');
    final head = _units[parts[0]]![locale]!;
    final headWord = plural ? head.$2 : head.$1;
    if (parts.length == 1) return headWord;
    final per = _units[parts[1]]![locale]!.$1;
    return '$headWord ${_perWord()} $per';
  }

  String _int(int n) => NumberWords.cardinal(n, locale);

  String _over() => switch (locale) {
        AppLocale.en => 'over',
        AppLocale.fr => 'sur',
        AppLocale.es => 'sobre',
      };

  String _minusWord() => switch (locale) {
        AppLocale.en => 'minus',
        AppLocale.fr => 'moins',
        AppLocale.es => 'menos',
      };

  String _decimalWord() => switch (locale) {
        AppLocale.en => 'point',
        AppLocale.fr => 'virgule',
        AppLocale.es => 'coma',
      };

  String _perWord() => switch (locale) {
        AppLocale.en => 'per',
        AppLocale.fr => 'par',
        AppLocale.es => 'por',
      };

  /// Liaison fraction → unité (« trois quarts de litre », « of a litre »
  /// simplifié en « of litre »).
  String _fractionUnitConnector() => switch (locale) {
        AppLocale.en => 'of ',
        AppLocale.fr => 'de ',
        AppLocale.es => 'de ',
      };

  List<(String, String)> _operators() => switch (locale) {
        AppLocale.en => const [
            ('×', 'times'),
            ('÷', 'divided by'),
            ('≈', 'is about'),
            ('=', 'equals'),
            ('+', 'plus'),
            ('−', 'minus'),
            ('→', 'gives'),
            ('²', ' squared'),
            ('·', ' '),
          ],
        AppLocale.fr => const [
            ('×', 'fois'),
            ('÷', 'divisé par'),
            ('≈', 'environ'),
            ('=', 'égale'),
            ('+', 'plus'),
            ('−', 'moins'),
            ('→', 'donne'),
            ('²', ' au carré'),
            ('·', ' '),
          ],
        AppLocale.es => const [
            ('×', 'por'),
            ('÷', 'dividido entre'),
            ('≈', 'aproximadamente'),
            ('=', 'es igual a'),
            ('+', 'más'),
            ('−', 'menos'),
            ('→', 'da'),
            ('²', ' al cuadrado'),
            ('·', ' '),
          ],
      };

  /// Nom du dénominateur (singulier, pluriel) ; null au-delà de 12.
  _UnitName? _denominatorName(int den) => switch (locale) {
        AppLocale.en => switch (den) {
            2 => ('half', 'halves'),
            3 => ('third', 'thirds'),
            4 => ('quarter', 'quarters'),
            5 => ('fifth', 'fifths'),
            6 => ('sixth', 'sixths'),
            7 => ('seventh', 'sevenths'),
            8 => ('eighth', 'eighths'),
            9 => ('ninth', 'ninths'),
            10 => ('tenth', 'tenths'),
            11 => ('eleventh', 'elevenths'),
            12 => ('twelfth', 'twelfths'),
            _ => null,
          },
        AppLocale.fr => switch (den) {
            2 => ('demi', 'demis'),
            3 => ('tiers', 'tiers'),
            4 => ('quart', 'quarts'),
            5 => ('cinquième', 'cinquièmes'),
            6 => ('sixième', 'sixièmes'),
            7 => ('septième', 'septièmes'),
            8 => ('huitième', 'huitièmes'),
            9 => ('neuvième', 'neuvièmes'),
            10 => ('dixième', 'dixièmes'),
            11 => ('onzième', 'onzièmes'),
            12 => ('douzième', 'douzièmes'),
            _ => null,
          },
        AppLocale.es => switch (den) {
            2 => ('medio', 'medios'),
            3 => ('tercio', 'tercios'),
            4 => ('cuarto', 'cuartos'),
            5 => ('quinto', 'quintos'),
            6 => ('sexto', 'sextos'),
            7 => ('séptimo', 'séptimos'),
            8 => ('octavo', 'octavos'),
            9 => ('noveno', 'novenos'),
            10 => ('décimo', 'décimos'),
            11 => ('onceavo', 'onceavos'),
            12 => ('doceavo', 'doceavos'),
            _ => null,
          },
      };
}
