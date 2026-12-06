import 'dart:convert';

import 'package:flutter_test/flutter_test.dart';
import 'package:omnilearn_engine/core/content/misconception_ids.dart';
import 'package:omnilearn_engine/core/math/number_entry.dart';
import 'package:omnilearn_engine/core/math/rational.dart';
import 'package:omnilearn_engine/features/dimensional_analysis/domain/da_engine.dart';
import 'package:omnilearn_engine/features/dimensional_analysis/domain/da_task.dart';

/// 2,50 mol NaCl → g NaCl (M = 58,44 g/mol), 3 chiffres significatifs.
DaTask naclTask() => DaTask.fromParamsJson(jsonEncode({
      'start': {
        'value': '2.50',
        'units': ['mol NaCl'],
      },
      'target': {
        'units': ['g NaCl'],
      },
      'factors': [
        {
          'id': 'molar_mass',
          'top': {
            'value': '58.44',
            'units': ['g NaCl'],
          },
          'bottom': {
            'value': '1',
            'units': ['mol NaCl'],
          },
        },
        {
          'id': 'litre',
          'top': {
            'value': '1000',
            'units': ['mL'],
          },
          'bottom': {
            'value': '1',
            'units': ['L'],
          },
        },
      ],
      'solution': ['molar_mass'],
      'sigFigs': 3,
      'tolerancePct': 0.5,
    }));

/// 90 km/h → m/s : chaîne à trois facteurs, dont deux à retourner.
DaTask speedTask() => DaTask.fromParamsJson(jsonEncode({
      'start': {
        'value': '90',
        'units': ['km'],
        'per': ['h'],
      },
      'target': {
        'units': ['m'],
        'per': ['s'],
      },
      'factors': [
        {
          'id': 'km_m',
          'top': {
            'value': '1000',
            'units': ['m'],
          },
          'bottom': {
            'value': '1',
            'units': ['km'],
          },
        },
        {
          'id': 'h_min',
          'top': {
            'value': '60',
            'units': ['min'],
          },
          'bottom': {
            'value': '1',
            'units': ['h'],
          },
        },
        {
          'id': 'min_s',
          'top': {
            'value': '60',
            'units': ['s'],
          },
          'bottom': {
            'value': '1',
            'units': ['min'],
          },
        },
      ],
      'solution': ['km_m', 'h_min:flipped', 'min_s:flipped'],
    }));

NumberEntry entry(String canonical) => NumberEntry.parseCanonical(canonical);

void main() {
  group('DaTask (contenu)', () {
    test('lecture et contrôle de la solution de référence', () {
      final task = naclTask();
      expect(task.factors, hasLength(2));
      expect(task.sigFigs, 3);
      final analysis = DaEngine.checkContent(task);
      expect(analysis.value, Rational.parse('146.1'));
      expect(DaEngine.checkContent(speedTask()).value, Rational(25));
    });

    test('solution incohérente ou facteur inconnu : rejet', () {
      final json = jsonDecode(jsonEncode({
        'start': {
          'value': '1',
          'units': ['km'],
        },
        'target': {
          'units': ['m'],
        },
        'factors': [
          {
            'id': 'km_m',
            'top': {
              'value': '1000',
              'units': ['m'],
            },
            'bottom': {
              'value': '1',
              'units': ['km'],
            },
          },
        ],
        'solution': ['km_m:flipped'],
      })) as Map<String, Object?>;
      expect(
        () => DaEngine.checkContent(DaTask.fromParamsJson(jsonEncode(json))),
        throwsFormatException,
      );
      json['solution'] = ['nope'];
      expect(
          () => DaTask.fromParamsJson(jsonEncode(json)), throwsFormatException);
    });
  });

  group('DaEngine.analyze : simplification des unités', () {
    test('unités identiques rayées au numérateur et au dénominateur', () {
      final task = naclTask();
      final a = DaEngine.analyze(task, const [PlacedFactor('molar_mass')]);
      expect(a.struck, {
        (slot: -1, numerator: true, index: 0),
        (slot: 0, numerator: false, index: 0),
      });
      expect(a.remainingUnits, ['g NaCl']);
      expect(a.remainingPer, isEmpty);
      expect(a.matchesTarget, isTrue);
      expect(a.invertedSlots, isEmpty);
    });

    test('MC_INVERTED_FACTOR : facteur à l\'envers détecté', () {
      final task = naclTask();
      final a = DaEngine.analyze(
        task,
        const [PlacedFactor('molar_mass', flipped: true)],
      );
      expect(a.struck, isEmpty);
      expect(a.invertedSlots, [0]);
      expect(a.remainingUnits, ['mol NaCl', 'mol NaCl']);
      expect(a.remainingPer, ['g NaCl']);
    });

    test('facteur sans rapport : ni inversé ni utile', () {
      final a = DaEngine.analyze(naclTask(), const [PlacedFactor('litre')]);
      expect(a.unrelatedSlots, [0]);
      expect(a.invertedSlots, isEmpty);
    });

    test('chaîne à plusieurs facteurs : km/h → m/s', () {
      final task = speedTask();
      final a = DaEngine.analyze(task, task.solution);
      expect(a.struck, hasLength(6));
      expect(a.remainingUnits, ['m']);
      expect(a.remainingPer, ['s']);
      expect(a.value, Rational(25));
    });
  });

  group('DaEngine : interactions', () {
    test('pose immédiate d\'un facteur inversé → tentative MC journalisée', () {
      final task = speedTask();
      var t = DaEngine.place(task, const DaState(), 'km_m');
      expect(t.attempt, isNull);
      t = DaEngine.place(task, t.state, 'h_min');
      expect(t.attempt?.misconceptionId, MisconceptionIds.invertedFactor);
      expect(t.attempt?.isCorrect, isFalse);
      expect(t.state.lastFeedback, DaFeedback.invertedFactor);

      t = DaEngine.flip(task, t.state, 1);
      expect(t.attempt, isNull);
      expect(t.state.lastFeedback, isNull);
      expect(DaEngine.analyze(task, t.state.chain).invertedSlots, isEmpty);
    });

    test('un facteur ne peut être posé qu\'une fois ; retrait possible', () {
      final task = naclTask();
      var s = DaEngine.place(task, const DaState(), 'molar_mass').state;
      expect(DaEngine.place(task, s, 'molar_mass').state.chain, hasLength(1));
      expect(DaEngine.available(task, s).map((f) => f.id), ['litre']);
      s = DaEngine.remove(s, 0);
      expect(s.chain, isEmpty);
    });

    test('erreurs types : facteur sans rapport, chiffres significatifs', () {
      final task = naclTask();
      // L → mL n'a rien à voir avec une conversion mol → g.
      final unrelated = DaState(chain: [
        PlacedFactor.parse('molar_mass'),
        PlacedFactor.parse('litre'),
      ]);
      final chain = DaEngine.checkChain(task, unrelated).attempt!;
      expect(chain.feedback, DaFeedback.unrelatedFactor);
      expect(chain.misconceptionId, MisconceptionIds.unrelatedFactor);

      final compute = DaState(
        chain: task.solution,
        phase: DaPhase.compute,
        answer: entry('146.1'),
      );
      final value = DaEngine.submitAnswer(task, compute).attempt!;
      expect(value.feedback, DaFeedback.wrongSigFigs);
      expect(value.misconceptionId, MisconceptionIds.significantFigures);
      final wrong = DaEngine.submitAnswer(
        task,
        DaState(
          chain: task.solution,
          phase: DaPhase.compute,
          answer: entry('23.4'),
        ),
      ).attempt!;
      expect(wrong.misconceptionId, isNull);
    });

    test('vérification de la chaîne : vide, incomplète, correcte', () {
      final task = speedTask();
      expect(DaEngine.checkChain(task, const DaState()).attempt?.feedback,
          DaFeedback.emptyChain);
      final partial = DaEngine.place(task, const DaState(), 'km_m').state;
      final t1 = DaEngine.checkChain(task, partial);
      expect(t1.attempt?.feedback, DaFeedback.unitsMismatch);
      expect(t1.state.phase, DaPhase.build);

      final full = DaState(chain: task.solution);
      final t2 = DaEngine.checkChain(task, full);
      expect(t2.attempt?.feedback, DaFeedback.unitsOk);
      expect(t2.attempt?.stepId, DaEngine.chainStepId);
      expect(t2.state.phase, DaPhase.compute);
    });

    test('validation : tolérance et chiffres significatifs', () {
      final task = naclTask();
      final exact = Rational.parse('146.1');
      DaFeedback check(String v) =>
          DaEngine.evaluateValue(task, exact, entry(v));
      expect(check('146'), DaFeedback.correct);
      expect(check('146.1'), DaFeedback.wrongSigFigs);
      expect(check('146.10'), DaFeedback.wrongSigFigs);
      expect(check('150'), DaFeedback.wrongValue, reason: '2,7 % d\'écart');
      expect(check('145.6'), DaFeedback.wrongSigFigs, reason: 'tolérance');
      expect(check('23.4'), DaFeedback.wrongValue, reason: 'facteur inversé');
      expect(check('146.'), DaFeedback.incomplete);
    });

    test('sans chiffres significatifs imposés : tolérance seule', () {
      final task = speedTask();
      expect(DaEngine.evaluateValue(task, Rational(25), entry('25.0')),
          DaFeedback.correct);
      expect(DaEngine.evaluateValue(task, Rational(25), entry('25.2')),
          DaFeedback.wrongValue);
    });

    test('parcours complet et état sérialisable', () {
      final task = naclTask();
      var t = DaEngine.place(task, const DaState(), 'molar_mass');
      t = DaEngine.checkChain(task, t.state);
      final withAnswer = DaEngine.editAnswer(t.state, entry('146'));
      final restored = DaState.fromJson(
        (jsonDecode(jsonEncode(withAnswer.toJson())) as Map)
            .cast<String, Object?>(),
      );
      expect(restored.toJson(), withAnswer.toJson());
      t = DaEngine.submitAnswer(task, restored);
      expect(t.attempt?.feedback, DaFeedback.correct);
      expect(t.attempt?.stepId, DaEngine.valueStepId);
      expect(t.attempt?.submitted, {'value': '146'});
      expect(t.state.isDone, isTrue);
    });
  });
}
