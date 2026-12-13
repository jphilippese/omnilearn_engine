import 'package:flutter/material.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:omnilearn_engine/core/content/misconception_ids.dart';
import 'package:omnilearn_engine/core/database/enums.dart';
import 'package:omnilearn_engine/core/math/rational.dart';
import 'package:omnilearn_engine/features/step_solver/domain/linear_equation.dart';
import 'package:omnilearn_engine/features/step_solver/domain/step_solver_engine.dart';
import 'package:omnilearn_engine/features/step_solver/domain/step_solver_task.dart';

import '../../helpers/widget_helpers.dart';
import 'step_solver_domain_test.dart' show withOperation, withResult;
import 'step_solver_view_test.dart' show feedbackText, pumpSolver;

/// `−2x + 4 < 10` : − 4 (sens conservé), puis ÷ (−2) (sens inversé) → x > −3.
StepSolverTask negativeInequality() => StepSolverTask.fromParamsJson(
      '{"variable":"x","a":"-2","b":"4","c":"10","relation":"<"}',
      [
        StepSolverStep.fromColumns(
          stepId: 's1',
          expectedBlocksJson: '{"op":"sub","operand":"4","result":"6"}',
        ),
        StepSolverStep.fromColumns(
          stepId: 's2',
          expectedBlocksJson: '{"op":"div","operand":"-2","result":"-3"}',
          misconceptionIdsJson: '["MC_INEQUALITY_NO_FLIP"]',
        ),
      ],
    );

/// Résout l'étape 1 et applique l'opération de l'étape 2.
StepSolverState atSecondResult(StepSolverTask task) {
  var s = withOperation(const StepSolverState(), StepOperator.subtract, '4');
  s = StepSolverEngine.submitOperation(task, s).state;
  s = StepSolverEngine.submitResult(task, withResult(s, '6')).state;
  s = withOperation(s, StepOperator.divide, '-2');
  return StepSolverEngine.submitOperation(task, s).state;
}

void main() {
  group('Inéquations — modèle', () {
    test('× ou ÷ par un négatif inverse le sens, + et − le conservent', () {
      final e = LinearEquation(
        a: Rational(-2),
        b: Rational(4),
        c: Rational(10),
        relation: EquationRelation.less,
      );
      final e1 = e.apply(StepOperation(StepOperator.subtract, Rational(4)));
      expect(e1.relation, EquationRelation.less);
      final e2 = e1.apply(StepOperation(StepOperator.divide, Rational(-2)));
      expect(e2.relation, EquationRelation.greater);
      expect(e2.c, Rational(-3));
      expect(e2.toTex(DecimalSeparator.dot), 'x > -3');
      expect(
        EquationRelation.lessOrEqual.flipped,
        EquationRelation.greaterOrEqual,
      );
      // Une équation reste une équation.
      final eq =
          LinearEquation(a: Rational(-2), b: Rational.zero, c: Rational(6))
              .apply(StepOperation(StepOperator.divide, Rational(-2)));
      expect(eq.relation, EquationRelation.equal);
    });

    test('tâche : relation de la solution', () {
      final t = negativeInequality();
      expect(t.isInequality, isTrue);
      expect(t.solution, Rational(-3));
      expect(t.solutionRelation, EquationRelation.greater);
      expect(
        () => StepSolverTask.fromParamsJson(
          '{"a":"1","c":"2","relation":"=<"}',
          const [],
        ),
        throwsFormatException,
      );
    });
  });

  group('Inéquations — moteur', () {
    test('le sens est pré-rempli avec le sens actuel', () {
      final t = negativeInequality();
      var s =
          withOperation(const StepSolverState(), StepOperator.subtract, '4');
      s = StepSolverEngine.submitOperation(t, s).state;
      expect(s.relation, EquationRelation.less);
      final r = StepSolverEngine.submitResult(t, withResult(s, '6'));
      expect(r.attempt.feedback, StepFeedback.stepCompleted);
      expect(r.attempt.submitted['relation'], '<');
    });

    test('oubli d\'inverser le sens → MC_INEQUALITY_NO_FLIP', () {
      final t = negativeInequality();
      final s = atSecondResult(t);
      expect(s.relation, EquationRelation.less);
      final r = StepSolverEngine.submitResult(t, withResult(s, '-3'));
      expect(r.attempt.feedback, StepFeedback.inequalityNotFlipped);
      expect(r.attempt.misconceptionId, MisconceptionIds.inequalityNoFlip);
      expect(r.attempt.isCorrect, isFalse);
      expect(r.state.isDone, isFalse);
    });

    test('autre sens faux → wrongRelation ; bon sens → résolu', () {
      final t = negativeInequality();
      final s = atSecondResult(t);
      var r = StepSolverEngine.submitResult(
        t,
        StepSolverEngine.selectRelation(
          withResult(s, '-3'),
          EquationRelation.greaterOrEqual,
        ),
      );
      expect(r.attempt.feedback, StepFeedback.wrongRelation);
      expect(r.attempt.misconceptionId, isNull);

      r = StepSolverEngine.submitResult(
        t,
        StepSolverEngine.selectRelation(
          withResult(s, '-3'),
          EquationRelation.greater,
        ),
      );
      expect(r.attempt.feedback, StepFeedback.solved);
      expect(r.state.isDone, isTrue);
    });

    test('valeur fausse : diagnostic de la valeur d\'abord', () {
      final t = negativeInequality();
      final r = StepSolverEngine.submitResult(
        t,
        withResult(atSecondResult(t), '3'),
      );
      expect(r.attempt.feedback, StepFeedback.wrongResult);
    });

    test('état : le sens choisi est sérialisé', () {
      final s = StepSolverEngine.selectRelation(
        atSecondResult(negativeInequality()),
        EquationRelation.greater,
      );
      expect(
        StepSolverState.fromJson(s.toJson()).relation,
        EquationRelation.greater,
      );
      // Les états d'équation (sans relation) restent lisibles.
      expect(StepSolverState.fromJson(const {}).relation, isNull);
    });
  });

  group('Inéquations — vue', () {
    testWidgets(
        'choix du sens (4 boutons de 48 dp), oubli d\'inversion signalé',
        (tester) async {
      final t = negativeInequality();
      final rec = await pumpSolver(
        tester,
        t,
        locale: const Locale('en'),
        separator: DecimalSeparator.dot,
        initialState: atSecondResult(t),
      );
      expect(find.byKey(const Key('ss_relation_prompt')), findsOneWidget);
      for (final r in EquationRelation.inequalities) {
        final chip = find.byKey(Key('ss_relation_${r.name}'));
        expect(chip, findsOneWidget);
        expect(tester.getSize(chip).height, greaterThanOrEqualTo(48));
      }
      expect(find.bySemanticsLabel('greater than'), findsOneWidget);

      for (final d in ['3']) {
        await tapKey(tester, 'kp_$d');
      }
      await tapKey(tester, 'kp_sign');
      await tapKey(tester, 'ss_check');
      expect(rec.attempts.last.misconceptionId, 'MC_INEQUALITY_NO_FLIP');
      expect(feedbackText(tester), contains('flip'));

      await tapKey(tester, 'ss_relation_greater');
      await tapKey(tester, 'ss_check');
      expect(rec.attempts.last.feedback, StepFeedback.solved);
      expect(feedbackText(tester), contains('x > −3'));
    });
  });
}
