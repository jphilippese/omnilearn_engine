import 'dart:convert';

import 'package:flutter_test/flutter_test.dart';
import 'package:omnilearn_engine/core/content/misconception_ids.dart';
import 'package:omnilearn_engine/features/dynamic_balancer/domain/balance_engine.dart';
import 'package:omnilearn_engine/features/dynamic_balancer/domain/balance_task.dart';
import 'package:omnilearn_engine/features/dynamic_balancer/domain/chemical_formula.dart';

BalanceTask task(List<String> reactants, List<String> products) =>
    BalanceTask.fromParamsJson(
      jsonEncode({'reactants': reactants, 'products': products}),
    );

final water = task(['H2', 'O2'], ['H2O']);

void main() {
  group('formules chimiques', () {
    test('décompte des atomes, parenthèses imbriquées', () {
      expect(ChemicalFormula.parse('H2O').atoms, {'H': 2, 'O': 1});
      expect(ChemicalFormula.parse('Ca(OH)2').atoms, {'Ca': 1, 'O': 2, 'H': 2});
      expect(
          ChemicalFormula.parse('Fe2(SO4)3').atoms, {'Fe': 2, 'S': 3, 'O': 12});
      expect(ChemicalFormula.parse('NaCl').atoms, {'Na': 1, 'Cl': 1});
      expect(ChemicalFormula.parse('Ca(OH)2').toTex(), r'\mathrm{Ca(OH)_{2}}');
      for (final bad in ['', 'h2o', 'H2O)', 'Ca(OH', 'H1', 'H-O']) {
        expect(() => ChemicalFormula.parse(bad), throwsFormatException,
            reason: bad);
      }
    });
  });

  group('plus petits coefficients (élimination exacte)', () {
    test('équations du seed', () {
      expect(water.solution, [2, 1, 2]);
      expect(task(['CH4', 'O2'], ['CO2', 'H2O']).solution, [1, 2, 1, 2]);
      expect(task(['Fe', 'O2'], ['Fe2O3']).solution, [4, 3, 2]);
      expect(task(['C3H8', 'O2'], ['CO2', 'H2O']).solution, [1, 5, 3, 4]);
      expect(task(['Ca(OH)2', 'HCl'], ['CaCl2', 'H2O']).solution, [1, 2, 1, 2]);
    });

    test('contenu invalide rejeté', () {
      // Élément absent d'un côté.
      expect(() => task(['H2'], ['H2O']), throwsFormatException);
      // Deux équilibrages indépendants.
      expect(
        () => task(['H2', 'O2'], ['H2O', 'H2O2']),
        throwsFormatException,
      );
      // Coefficient au-delà du maximum.
      expect(
        () => BalanceTask.fromParamsJson(jsonEncode({
          'reactants': ['C3H8', 'O2'],
          'products': ['CO2', 'H2O'],
          'maxCoefficient': 4,
        })),
        throwsFormatException,
      );
    });
  });

  group('moteur', () {
    test('+ / − bornés, décompte en direct, diagnostics', () {
      var s = BalanceState.initial(water);
      expect(water.count(s.coefficients), {'H': (2, 2), 'O': (2, 1)});
      s = BalanceEngine.adjust(water, s, 0, -1);
      expect(s.coefficients, [1, 1, 1], reason: 'jamais en dessous de 1');
      s = BalanceEngine.adjust(water, s, 2, 1);
      expect(BalanceEngine.firstUnbalanced(water, s.coefficients), 'H');

      final unbalanced = BalanceEngine.check(water, s);
      expect(unbalanced.state.lastFeedback, BalanceFeedback.unbalanced);
      expect(unbalanced.attempt!.misconceptionId, isNull);

      s = BalanceState(coefficients: const [4, 2, 4]);
      final notLowest = BalanceEngine.check(water, s);
      expect(notLowest.state.lastFeedback, BalanceFeedback.notLowest);
      expect(
          notLowest.attempt!.misconceptionId, MisconceptionIds.notLowestTerms);
      expect(notLowest.state.done, isFalse);

      s = BalanceEngine.adjust(water, BalanceState.initial(water), 0, 1);
      s = BalanceEngine.adjust(water, s, 2, 1);
      final ok = BalanceEngine.check(water, s);
      expect(ok.state.done, isTrue);
      expect(ok.attempt!.submitted, {
        'coefficients': [2, 1, 2],
      });
      expect(BalanceEngine.adjust(water, ok.state, 0, 1), same(ok.state));
    });

    test('toucher un indice : MC_CHANGE_SUBSCRIPT, état inchangé', () {
      final s = BalanceState.initial(water);
      final t = BalanceEngine.touchSubscript(s, 2, 0);
      expect(t.state.coefficients, s.coefficients);
      expect(t.state.lastFeedback, BalanceFeedback.changeSubscript);
      expect(t.attempt!.misconceptionId, MisconceptionIds.changeSubscript);
      expect(t.attempt!.isCorrect, isFalse);
    });

    test('reprise JSON, repli si le JSON ne correspond pas', () {
      final s = BalanceState(
        coefficients: const [2, 1, 1],
        hintLevel: 2,
      );
      final back = BalanceState.fromJson(
        water,
        jsonDecode(jsonEncode(s.toJson())) as Map<String, Object?>,
      );
      expect(back.coefficients, [2, 1, 1]);
      expect(back.hintLevel, 2);
      expect(
        BalanceState.fromJson(water, const {
          'coefficients': [0, 1],
        }).coefficients,
        [1, 1, 1],
      );
    });
  });
}
