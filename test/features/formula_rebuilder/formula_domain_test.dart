import 'dart:convert';

import 'package:flutter_test/flutter_test.dart';
import 'package:omnilearn_engine/core/content/misconception_ids.dart';
import 'package:omnilearn_engine/core/database/enums.dart';
import 'package:omnilearn_engine/features/formula_rebuilder/domain/formula.dart';
import 'package:omnilearn_engine/features/formula_rebuilder/domain/formula_engine.dart';
import 'package:omnilearn_engine/features/formula_rebuilder/domain/formula_task.dart';
import 'package:omnilearn_engine/features/session/domain/learning_item.dart';
import 'package:omnilearn_engine/features/tutor/domain/tutor_guide.dart';

Map<String, Object?> variable(String s, String en, String fr) => {
      'symbol': s,
      'name': {'en': en, 'fr': fr},
    };

final moleVars = [
  variable('n', 'amount', 'quantité de matière'),
  variable('m', 'mass', 'masse'),
  variable('M', 'molar mass', 'masse molaire'),
];

/// `n = m / M`.
final rebuildMoles = FormulaTask.fromParamsJson(jsonEncode({
  'task': 'rebuild',
  'target': 'n',
  'variables': moleVars,
  'expected': {
    'num': ['m'],
    'den': ['M'],
  },
}));

/// `n = m / M` → `m = n × M`.
final isolateMass = FormulaTask.fromParamsJson(jsonEncode({
  'task': 'isolate',
  'target': 'm',
  'variables': moleVars,
  'given': {
    'target': 'n',
    'num': ['m'],
    'den': ['M'],
  },
  'expected': {
    'num': ['n', 'M'],
    'den': <String>[],
  },
}));

FormulaExpression expr(List<String> num, [List<String> den = const []]) =>
    FormulaExpression(
      numerator: [for (final t in num) FormulaTerm.parse(t)],
      denominator: [for (final t in den) FormulaTerm.parse(t)],
    );

void main() {
  group('équivalence algébrique', () {
    test('ordre indifférent, formes réécrites acceptées', () {
      expect(
        FormulaEngine.evaluate(isolateMass, expr(['M', 'n'])).$1,
        FormulaFeedback.correct,
      );
      expect(
        FormulaEngine.evaluate(isolateMass, expr(['n', 'M'])).$1,
        FormulaFeedback.correct,
      );
      expect(expr(['a', 'b'], ['c']).monomial, {'a': 1, 'b': 1, 'c': -1});
      expect(expr(['s^2'], ['s']).monomial, {'s': 1});
    });

    test('diagnostics : inversée, manquante, en trop, mal placée', () {
      final (inv, mc) =
          FormulaEngine.evaluate(rebuildMoles, expr(['M'], ['m']));
      expect(inv, FormulaFeedback.inverted);
      expect(mc, MisconceptionIds.invertedFormula);
      expect(FormulaEngine.evaluate(rebuildMoles, expr(['m'])).$1,
          FormulaFeedback.missingVariable);
      expect(FormulaEngine.evaluate(isolateMass, expr(['n', 'M'], [])).$1,
          FormulaFeedback.correct);
      expect(FormulaEngine.evaluate(isolateMass, expr(['n'], ['M'])).$1,
          FormulaFeedback.wrongPlacement);
      expect(FormulaEngine.evaluate(rebuildMoles, expr([])).$1,
          FormulaFeedback.empty);
    });

    test('isoler une variable', () {
      final eq = FormulaEquation(
        target: 'v',
        expression: expr(['d'], ['t']),
      );
      expect(eq.isolate('t').toPlain(), 'd / v');
      expect(eq.isolate('d').toPlain(), 't × v');
      expect(
        () => FormulaEquation(target: 'E', expression: expr(['m', 'c^2']))
            .isolate('c'),
        throwsFormatException,
      );
    });
  });

  group('contenu', () {
    test('formule attendue incohérente avec la formule donnée : rejet', () {
      expect(
        () => FormulaTask.fromParamsJson(jsonEncode({
          'task': 'isolate',
          'target': 'm',
          'variables': moleVars,
          'given': {
            'target': 'n',
            'num': ['m'],
            'den': ['M'],
          },
          'expected': {
            'num': ['n'],
            'den': ['M'],
          },
        })),
        throwsFormatException,
      );
      expect(
        () => FormulaTask.fromParamsJson(jsonEncode({
          'task': 'rebuild',
          'target': 'n',
          'variables': moleVars,
          'expected': {
            'num': ['x'],
          },
        })),
        throwsFormatException,
      );
    });
  });

  group('état', () {
    test('assemblage par blocs, puissance, changement de côté, JSON', () {
      var s = FormulaState();
      s = FormulaEngine.add(rebuildMoles, s, 'm', FormulaSide.top);
      s = FormulaEngine.add(rebuildMoles, s, 'm', FormulaSide.bottom);
      expect(s.denominator, isEmpty, reason: 'une variable une seule fois');
      s = FormulaEngine.add(rebuildMoles, s, 'n', FormulaSide.top);
      expect(s.numerator, hasLength(1),
          reason: 'la cible n\'est pas une tuile');
      s = FormulaEngine.add(rebuildMoles, s, 'M', FormulaSide.top);
      s = FormulaEngine.cyclePower(rebuildMoles, s, FormulaSide.top, 1);
      expect(s.numerator[1], const FormulaTerm('M', 2));
      s = FormulaEngine.cyclePower(rebuildMoles, s, FormulaSide.top, 1);
      s = FormulaEngine.cyclePower(rebuildMoles, s, FormulaSide.top, 1);
      expect(s.numerator[1], const FormulaTerm('M'));
      s = FormulaEngine.move(s, FormulaSide.top, 1);
      expect(s.expression.toPlain(), 'm / M');

      final restored = FormulaState.fromJson(
        jsonDecode(jsonEncode(s.toJson())) as Map<String, Object?>,
      );
      expect(restored.expression.toPlain(), 'm / M');

      final t = FormulaEngine.check(rebuildMoles, restored);
      expect(t.state.done, isTrue);
      expect(t.attempt!.isCorrect, isTrue);
      expect(t.attempt!.submitted, {
        'num': ['m'],
        'den': ['M'],
      });
      expect(FormulaEngine.check(rebuildMoles, t.state).attempt, isNull);
    });

    test('erreur : état conservé, indice plafonné à 3', () {
      var s =
          FormulaEngine.add(rebuildMoles, FormulaState(), 'M', FormulaSide.top);
      s = FormulaEngine.add(rebuildMoles, s, 'm', FormulaSide.bottom);
      final t = FormulaEngine.check(rebuildMoles, s);
      expect(t.state.done, isFalse);
      expect(t.state.lastFeedback, FormulaFeedback.inverted);
      expect(t.attempt!.misconceptionId, MisconceptionIds.invertedFormula);
      var h = t.state;
      for (var i = 0; i < 5; i++) {
        h = FormulaEngine.revealHint(h);
      }
      expect(h.hintLevel, 3);
    });
  });

  test('Mode Tuteur : formule attendue et transformation', () {
    final item = LearningItem(
      itemId: 'f',
      conceptId: 'c',
      template: ItemTemplate.formulaRebuilder,
      purpose: ItemPurpose.practice,
      prompt: const {'en': 'x', 'fr': 'x'},
      task: FormulaItemTask(isolateMass),
    );
    final e = TutorExpectation.of(item, 0, DecimalSeparator.comma);
    expect(e.answer, 'm = n × M');
    expect(e.currentStep, 'n = m / M → m = n × M');
  });
}
