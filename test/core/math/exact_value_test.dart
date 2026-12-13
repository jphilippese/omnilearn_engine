import 'package:flutter_test/flutter_test.dart';
import 'package:omnilearn_engine/core/math/exact_expression.dart';
import 'package:omnilearn_engine/core/math/exact_value.dart';
import 'package:omnilearn_engine/core/math/rational.dart';

ExactValue ev(String s) => ExactExpression.evaluate(s);

void main() {
  group('ExactValue', () {
    test('extrait les facteurs carrés : √12 = 2√3, √49 = 7', () {
      expect(ExactValue(Rational.one, radicand: 12),
          ExactValue(Rational(2), radicand: 3));
      expect(ExactValue(Rational.one, radicand: 49), ExactValue(Rational(7)));
      expect(ExactValue(Rational(2), radicand: 3).toString(), '2*sqrt(3)');
    });

    test('formes non additionnables refusées', () {
      expect(
        () => ExactValue(Rational.one, pi: true) + ExactValue(Rational.one),
        throwsFormatException,
      );
      expect(() => ev('pi * pi'), throwsFormatException);
      expect(() => ev('pi * sqrt(2)'), throwsFormatException);
    });

    test('rangement approché pour les choix A–D', () {
      final values = [ev('10'), ev('3*pi'), ev('3*sqrt(10)')]..sort();
      // 3π ≈ 9,42 < 3√10 ≈ 9,49 < 10.
      expect(values.map((v) => v.toString()), ['3*pi', '3*sqrt(10)', '10']);
    });
  });

  group('ExactExpression', () {
    test('arithmétique exacte, sans flottant', () {
      expect(ev('0.1 + 0.2'), ExactValue(Rational(3, 10)));
      expect(ev('1200 * 0.05 * 3'), ExactValue(Rational(180)));
      expect(ev('(3 + 5) / 4 - 1'), ExactValue(Rational(1)));
      expect(ev('-2^2'), ExactValue(Rational(-4)));
      expect(ev('2^-2'), ExactValue(Rational(1, 4)));
      expect(ev('120 * 15 / 100'), ExactValue(Rational(18)));
    });

    test('π et racines : aire, Pythagore, rationalisation', () {
      expect(ev('pi * 6^2'), ExactValue(Rational(36), pi: true));
      expect(ev('2 * pi * 3'), ExactValue(Rational(6), pi: true));
      expect(ev('sqrt(6^2 + 8^2)'), ExactValue(Rational(10)));
      expect(ev('sqrt(5^2 + 5^2)'), ExactValue(Rational(5), radicand: 2));
      expect(ev('6 / sqrt(3)'), ExactValue(Rational(2), radicand: 3));
      expect(ev('sqrt(3) * sqrt(12)'), ExactValue(Rational(6)));
      expect(ev('sqrt(1/4)'), ExactValue(Rational(1, 2)));
      expect(ev('36*pi / (4*pi)'), ExactValue(Rational(9)));
    });

    test('rejette les écritures invalides', () {
      for (final bad in [
        '',
        '2 +',
        '3..5',
        '2x',
        'sqrt(-4)',
        '1/0',
        '(2',
        '2^1.5',
        'e',
        '1' * 13,
        '${'(' * 40}1${')' * 40}',
      ]) {
        expect(ExactExpression.tryEvaluate(bad), isNull, reason: bad);
      }
    });
  });
}
