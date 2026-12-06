import 'package:flutter_test/flutter_test.dart';
import 'package:omnilearn_engine/core/database/enums.dart';
import 'package:omnilearn_engine/core/math/number_entry.dart';
import 'package:omnilearn_engine/core/math/rational.dart';

NumberEntry type(String keys, {NumberEntry from = NumberEntry.empty}) {
  var entry = from;
  for (final c in keys.split('')) {
    final key = switch (c) {
      '.' => KeypadKey.decimal,
      '/' => KeypadKey.fraction,
      '±' => KeypadKey.sign,
      '<' => KeypadKey.backspace,
      'C' => KeypadKey.clear,
      _ => KeypadKey.values[int.parse(c)],
    };
    entry = entry.press(key);
  }
  return entry;
}

void main() {
  group('Rational', () {
    test('normalisation et arithmétique exacte', () {
      expect(Rational(6, -8), Rational(-3, 4));
      expect(Rational(1, 2) + Rational(1, 3), Rational(5, 6));
      expect(Rational(1, 2) - Rational(3, 4), Rational(-1, 4));
      expect(Rational(2, 3) * Rational(3, 4), Rational(1, 2));
      expect(Rational(2, 3) / Rational(4, 9), Rational(3, 2));
      expect(() => Rational.one / Rational.zero, throwsArgumentError);
    });

    test('lecture canonique : entier, décimal, fraction', () {
      expect(Rational.parse('5'), Rational(5));
      expect(Rational.parse('-2.5'), Rational(-5, 2));
      expect(Rational.parse('0.125'), Rational(1, 8));
      expect(Rational.parse('3/4'), Rational(3, 4));
      expect(Rational.tryParse('3,4'), isNull);
      expect(Rational.tryParse('1/0'), isNull);
      expect(Rational.tryParse('x'), isNull);
    });

    test('écriture décimale finie uniquement', () {
      expect(Rational(5, 2).toDecimalString(), '2.5');
      expect(Rational(-1, 8).toDecimalString(), '-0.125');
      expect(Rational(3, 100).toDecimalString(), '0.03');
      expect(Rational(7).toDecimalString(), '7');
      expect(Rational(1, 3).toDecimalString(), isNull);
    });
  });

  group('NumberEntry (clavier structuré)', () {
    test('décimal, signe et effacement', () {
      final e = type('±12.50');
      expect(e.toCanonical(), '-12.50');
      expect(e.toRational(), Rational(-25, 2));
      expect(type('<<', from: e).toCanonical(), '-12.');
      expect(type('<<<', from: e).toCanonical(), '-12');
      expect(type('C', from: e).isEmpty, isTrue);
    });

    test('écritures invalides impossibles par construction', () {
      expect(type('3..2').toCanonical(), '3.2');
      expect(type('/3').toCanonical(), '3', reason: 'barre sans numérateur');
      expect(type('3/4/5').toCanonical(), '3/45');
      expect(type('2.5/3').toCanonical(), '2.53', reason: 'pas de a,b/c');
      expect(type('007').toCanonical(), '7');
      expect(type('.5').toCanonical(), '0.5');
    });

    test('saisie incomplète : pas de valeur', () {
      expect(type('').toRational(), isNull);
      expect(type('3.').toRational(), isNull);
      expect(type('3/').toRational(), isNull);
      expect(type('3/0').toRational(), isNull);
      expect(type('6/8').toRational(), Rational(3, 4));
    });

    test('touches désactivées par le gabarit', () {
      const e = NumberEntry(whole: '3');
      expect(e.press(KeypadKey.decimal, allowDecimal: false), e);
      expect(e.press(KeypadKey.sign, allowNegative: false), e);
      expect(e.press(KeypadKey.fraction, allowFraction: false), e);
    });

    test('affichage localisé : virgule en FR, point en EN', () {
      final e = type('±3.75');
      expect(e.display(DecimalSeparator.comma), '−3,75');
      expect(e.display(DecimalSeparator.dot), '−3.75');
      expect(
        NumberFormatting.plain(
          Rational(5, 2),
          DecimalSeparator.comma,
          preferDecimal: true,
        ),
        '2,5',
      );
      expect(NumberFormatting.plain(Rational(5, 2), DecimalSeparator.comma),
          '5/2');
      expect(
        NumberFormatting.tex(
          Rational(5, 2),
          DecimalSeparator.comma,
          preferDecimal: true,
        ),
        '2{,}5',
      );
      expect(NumberFormatting.tex(Rational(-3, 4), DecimalSeparator.dot),
          r'-\frac{3}{4}');
    });

    test('aller-retour canonique (reprise de session)', () {
      for (final keys in ['', '±', '12.', '12.50', '3/', '±3/4', '0.0']) {
        final e = type(keys);
        expect(NumberEntry.parseCanonical(e.toCanonical()), e, reason: keys);
      }
      expect(() => NumberEntry.parseCanonical('1.2/3'), throwsFormatException);
      expect(() => NumberEntry.parseCanonical('abc'), throwsFormatException);
    });

    test('chiffres significatifs', () {
      expect(type('146.1').significantFigures, (min: 4, max: 4));
      expect(type('0.0250').significantFigures, (min: 3, max: 3));
      expect(type('1500').significantFigures, (min: 2, max: 4));
      expect(type('1500.').significantFigures, (min: 4, max: 4));
      expect(type('7').significantFigures, (min: 1, max: 1));
      expect(type('3/4').significantFigures, isNull);
    });
  });
}
