import 'package:flutter_test/flutter_test.dart';
import 'package:omnilearn_engine/core/content/misconception_ids.dart';
import 'package:omnilearn_engine/features/fraction_model/domain/fraction.dart';
import 'package:omnilearn_engine/features/fraction_model/domain/fraction_model_evaluator.dart';
import 'package:omnilearn_engine/features/fraction_model/domain/fraction_model_state.dart';
import 'package:omnilearn_engine/features/fraction_model/domain/fraction_model_task.dart';

void main() {
  group('Fraction', () {
    test('équivalence par produit en croix, égalité structurelle', () {
      expect(const Fraction(1, 2).isEquivalentTo(const Fraction(3, 6)), isTrue);
      expect(
          const Fraction(1, 2).isEquivalentTo(const Fraction(2, 3)), isFalse);
      expect(const Fraction(1, 2) == const Fraction(2, 4), isFalse);
      expect(const Fraction(0, 3).isEquivalentTo(const Fraction(0, 7)), isTrue);
    });

    test('simplification', () {
      expect(const Fraction(6, 8).reduced, const Fraction(3, 4));
      expect(const Fraction(0, 5).reduced, const Fraction(0, 1));
    });

    test('somme exacte et somme erronée (a+c)/(b+d)', () {
      expect(const Fraction(1, 4) + const Fraction(1, 2), const Fraction(3, 4));
      expect(
        const Fraction(1, 4).naiveSum(const Fraction(1, 2)),
        const Fraction(2, 6),
      );
    });

    test('lecture JSON stricte', () {
      expect(Fraction.fromJson({'num': 2, 'den': 5}), const Fraction(2, 5));
      expect(
          () => Fraction.fromJson({'num': 1, 'den': 0}), throwsFormatException);
      expect(() => Fraction.fromJson({'num': '1', 'den': 2}),
          throwsFormatException);
    });
  });

  group('FractionModelTask.fromParamsJson', () {
    test('lit les trois types de consigne', () {
      final represent = FractionModelTask.fromParamsJson(
        '{"task":"represent","shape":"circle","target":{"num":3,"den":4}}',
      );
      expect(represent, isA<RepresentTask>());
      expect(represent.shape, FractionShape.circle);
      expect(represent.expected, const Fraction(3, 4));
      expect(represent.referenceModels, isEmpty);

      final equivalent = FractionModelTask.fromParamsJson(
        '{"task":"equivalent","given":{"num":1,"den":2},"targetDen":4}',
      ) as EquivalentTask;
      expect(equivalent.shape, FractionShape.bar);
      expect(equivalent.targetDenominator, 4);
      expect(equivalent.referenceModels, [const Fraction(1, 2)]);

      final add = FractionModelTask.fromParamsJson(
        '{"task":"add","operands":[{"num":1,"den":4},{"num":1,"den":2}]}',
      );
      expect(add.expected, const Fraction(3, 4));
      expect(add.referenceModels, hasLength(2));
    });

    test('rejette les consignes non représentables', () {
      for (final json in [
        '{"task":"divide","target":{"num":1,"den":2}}',
        '{"task":"represent","shape":"star","target":{"num":1,"den":2}}',
        '{"task":"represent","target":{"num":5,"den":4}}',
        '{"task":"represent","target":{"num":1,"den":13}}',
        '{"task":"equivalent","given":{"num":1,"den":2},"targetDen":0}',
        '{"task":"add","operands":[{"num":3,"den":4},{"num":1,"den":2}]}',
        '{"task":"add","operands":[{"num":1,"den":4}]}',
        '{"task":"represent"}',
      ]) {
        expect(
          () => FractionModelTask.fromParamsJson(json),
          throwsFormatException,
          reason: json,
        );
      }
    });
  });

  group('FractionModelState', () {
    test('découpage, coloriage et fraction construite', () {
      var s = const FractionModelState().split(4).toggle(0).toggle(2);
      expect(s.fraction, const Fraction(2, 4));
      s = s.toggle(2);
      expect(s.fraction, const Fraction(1, 4));
      expect(s.toggle(9), same(s));
      expect(s.cleared().fraction, const Fraction(0, 4));
    });

    test('redécouper conserve la zone coloriée équivalente', () {
      final half = const FractionModelState().split(2).toggle(0);
      final quarters = half.split(4);
      expect(quarters.shaded, {0, 1});
      expect(quarters.fraction.isEquivalentTo(const Fraction(1, 2)), isTrue);
      expect(quarters.split(2).shaded, {0});
    });

    test('redécoupages successifs sans cumul d\'arrondis (4 → 5 → 6)', () {
      final twoQuarters =
          const FractionModelState().split(4).toggle(0).toggle(1);
      final sixths = twoQuarters.split(5).split(6);
      expect(sixths.fraction, const Fraction(3, 6));
      // Un nouveau coloriage devient la référence des redécoupages suivants.
      final edited = sixths.toggle(2); // 2/6
      expect(edited.split(3).fraction, const Fraction(1, 3));
    });

    test('bornes du découpage', () {
      const s = FractionModelState();
      expect(s.canSplitLess, isFalse);
      expect(s.split(0).parts, FractionModelState.minParts);
      final max = s.split(99);
      expect(max.parts, FractionModelState.maxParts);
      expect(max.canSplitMore, isFalse);
    });

    test('modèle de référence', () {
      final ref = FractionModelState.of(const Fraction(2, 3));
      expect(ref.parts, 3);
      expect(ref.shaded, {0, 1});
    });
  });

  group('FractionModelEvaluator', () {
    const represent = RepresentTask(
      shape: FractionShape.bar,
      target: Fraction(3, 4),
    );
    const equivalent = EquivalentTask(
      shape: FractionShape.bar,
      given: Fraction(1, 2),
      targetDenominator: 6,
    );
    const add = AddTask(
      shape: FractionShape.bar,
      operands: (Fraction(1, 4), Fraction(1, 2)),
    );

    FractionModelResult eval(FractionModelTask t, int n, int d) =>
        FractionModelEvaluator.evaluate(t, Fraction(n, d));

    test('accepte toute écriture équivalente', () {
      expect(eval(represent, 3, 4).isCorrect, isTrue);
      expect(eval(represent, 6, 8).isCorrect, isTrue);
      expect(eval(add, 3, 4).isCorrect, isTrue);
      expect(eval(add, 9, 12).isCorrect, isTrue);
    });

    test('exige le nombre de parts demandé', () {
      expect(eval(equivalent, 3, 6).isCorrect, isTrue);
      final r = eval(equivalent, 2, 4);
      expect(r.feedback, FractionFeedback.wrongDenominator);
      expect(r.misconceptionId, isNull);
    });

    test('détecte « additionner numérateurs et dénominateurs »', () {
      for (final (n, d) in [(2, 6), (1, 3), (4, 12)]) {
        final r = eval(add, n, d);
        expect(r.isCorrect, isFalse);
        expect(r.feedback, FractionFeedback.addedNumeratorsAndDenominators);
        expect(
          r.misconceptionId,
          MisconceptionIds.addNumeratorsAndDenominators,
        );
      }
    });

    test('autres erreurs : vide, trop, pas assez', () {
      expect(eval(represent, 0, 4).feedback, FractionFeedback.empty);
      expect(eval(represent, 4, 4).feedback, FractionFeedback.tooMuch);
      expect(eval(represent, 1, 4).feedback, FractionFeedback.tooLittle);
      expect(eval(add, 1, 4).misconceptionId, isNull);
    });
  });
}
