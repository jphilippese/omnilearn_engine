import 'dart:convert';

import 'package:flutter_test/flutter_test.dart';
import 'package:omnilearn_engine/core/content/misconception_ids.dart';
import 'package:omnilearn_engine/core/database/enums.dart';
import 'package:omnilearn_engine/core/math/number_entry.dart';
import 'package:omnilearn_engine/core/math/rational.dart';
import 'package:omnilearn_engine/features/step_solver/domain/linear_equation.dart';
import 'package:omnilearn_engine/features/step_solver/domain/step_solver_engine.dart';
import 'package:omnilearn_engine/features/step_solver/domain/step_solver_task.dart';

/// `3x + 5 = 20` : − 5, puis ÷ 3.
StepSolverTask threeXPlusFive() => StepSolverTask.fromParamsJson(
      '{"variable":"x","a":"3","b":"5","c":"20"}',
      [
        StepSolverStep.fromColumns(
          stepId: 's1',
          expectedBlocksJson: '{"op":"sub","operand":"5","result":"15"}',
          hintsI18nJson: jsonEncode({
            'en': ['E1', 'E2', 'E3'],
            'fr': ['F1', 'F2', 'F3'],
          }),
          misconceptionIdsJson: '["MC_INVERSE_OPERATION"]',
        ),
        StepSolverStep.fromColumns(
          stepId: 's2',
          expectedBlocksJson: '{"op":"div","operand":"3","result":"5"}',
        ),
      ],
    );

StepSolverState withOperation(
  StepSolverState s,
  StepOperator op,
  String operand,
) =>
    StepSolverEngine.editOperand(
      StepSolverEngine.selectOperator(s, op),
      NumberEntry.parseCanonical(operand),
    );

StepSolverState withResult(StepSolverState s, String value) =>
    StepSolverEngine.editResult(s, NumberEntry.parseCanonical(value));

void main() {
  group('LinearEquation', () {
    test('opérations appliquées aux deux membres', () {
      final e = LinearEquation(a: Rational(3), b: Rational(5), c: Rational(20));
      final e1 = e.apply(StepOperation(StepOperator.subtract, Rational(5)));
      expect(e1,
          LinearEquation(a: Rational(3), b: Rational.zero, c: Rational(15)));
      final e2 = e1.apply(StepOperation(StepOperator.divide, Rational(3)));
      expect(e2.isSolved, isTrue);
      expect(e2.c, Rational(5));
      expect(e.solution, Rational(5));
    });

    test('rendu TeX : proportions, décimaux localisés, signes', () {
      final prop = LinearEquation(
        a: Rational(1, 4),
        b: Rational.zero,
        c: Rational(3, 4),
      );
      expect(prop.toTex(DecimalSeparator.dot), r'\frac{x}{4} = \frac{3}{4}');
      final dec = LinearEquation(
        a: Rational(-2),
        b: Rational(-3, 2),
        c: Rational(7, 2),
        variable: 'n',
      );
      expect(
        dec.toTex(DecimalSeparator.comma, preferDecimal: true),
        '-2n - 1{,}5 = 3{,}5',
      );
    });

    test('coefficient nul ou inconnue invalide refusés', () {
      expect(
        () =>
            LinearEquation(a: Rational.zero, b: Rational.one, c: Rational.one),
        throwsFormatException,
      );
      expect(
        () => LinearEquation(
          a: Rational.one,
          b: Rational.one,
          c: Rational.one,
          variable: 'xy',
        ),
        throwsFormatException,
      );
    });
  });

  group('StepSolverTask (contenu)', () {
    test('lecture params_json + item_steps', () {
      final task = threeXPlusFive();
      expect(task.steps, hasLength(2));
      expect(task.solution, Rational(5));
      expect(task.steps.first.hintsFor(AppLocale.fr), ['F1', 'F2', 'F3']);
      expect(task.steps.first.hintsFor(AppLocale.es), ['E1', 'E2', 'E3']);
      expect(task.steps.last.hintsFor(AppLocale.fr), isNull);
      expect(task.steps.first.misconceptionIds,
          [MisconceptionIds.inverseOperation]);
    });

    test('résultat déclaré incohérent : rejet', () {
      expect(
        () => StepSolverTask.fromParamsJson('{"a":"3","b":"5","c":"20"}', [
          StepSolverStep.fromColumns(
            stepId: 's1',
            expectedBlocksJson: '{"op":"sub","operand":"5","result":"25"}',
          ),
          StepSolverStep.fromColumns(
            stepId: 's2',
            expectedBlocksJson: '{"op":"div","operand":"3"}',
          ),
        ]),
        throwsFormatException,
      );
    });

    test('étapes qui n\'isolent pas l\'inconnue : rejet', () {
      expect(
        () => StepSolverTask.fromParamsJson('{"a":"3","b":"5","c":"20"}', [
          StepSolverStep.fromColumns(
            stepId: 's1',
            expectedBlocksJson: '{"op":"sub","operand":"5"}',
          ),
        ]),
        throwsFormatException,
      );
    });

    test('indices : exactement 3 niveaux', () {
      expect(
        () => StepSolverStep.fromColumns(
          stepId: 's',
          expectedBlocksJson: '{"op":"add","operand":"1"}',
          hintsI18nJson: '{"en":["a","b"]}',
        ),
        throwsFormatException,
      );
    });
  });

  group('StepSolverEngine : diagnostic par étape', () {
    late StepSolverTask task;
    setUp(() => task = threeXPlusFive());

    test('parcours complet correct', () {
      var s =
          withOperation(const StepSolverState(), StepOperator.subtract, '5');
      var t = StepSolverEngine.submitOperation(task, s);
      expect(t.attempt.feedback, StepFeedback.operationAccepted);
      expect(t.attempt.stepId, 's1');
      expect(t.attempt.submitted,
          {'phase': 'operation', 'op': 'sub', 'operand': '5'});
      expect(t.state.phase, StepPhase.result);

      t = StepSolverEngine.submitResult(task, withResult(t.state, '15'));
      expect(t.attempt.feedback, StepFeedback.stepCompleted);
      expect(t.state.stepIndex, 1);
      expect(t.state.phase, StepPhase.operation);

      s = withOperation(t.state, StepOperator.divide, '3');
      t = StepSolverEngine.submitOperation(task, s);
      t = StepSolverEngine.submitResult(task, withResult(t.state, '5'));
      expect(t.attempt.feedback, StepFeedback.solved);
      expect(t.attempt.stepId, 's2');
      expect(t.state.isDone, isTrue);
    });

    test('écritures équivalentes acceptées (+ (−5), × 1/3, 10/2)', () {
      var t = StepSolverEngine.submitOperation(
        task,
        withOperation(const StepSolverState(), StepOperator.add, '-5'),
      );
      expect(t.attempt.isCorrect, isTrue);
      t = StepSolverEngine.submitResult(task, withResult(t.state, '30/2'));
      expect(t.attempt.isCorrect, isTrue);
      t = StepSolverEngine.submitOperation(
        task,
        withOperation(t.state, StepOperator.multiply, '1/3'),
      );
      expect(t.attempt.isCorrect, isTrue);
      t = StepSolverEngine.submitResult(task, withResult(t.state, '5.0'));
      expect(t.attempt.feedback, StepFeedback.solved);
    });

    test('MC_INVERSE_OPERATION : + 5 au lieu de − 5', () {
      final t = StepSolverEngine.submitOperation(
        task,
        withOperation(const StepSolverState(), StepOperator.add, '5'),
      );
      expect(t.attempt.feedback, StepFeedback.inverseOperation);
      expect(t.attempt.misconceptionId, MisconceptionIds.inverseOperation);
      expect(t.state.phase, StepPhase.operation);
    });

    test('mauvais nombre, opération non stratégique, × 0, incomplet', () {
      StepFeedback fb(StepSolverState s) =>
          StepSolverEngine.submitOperation(task, s).attempt.feedback;
      const s0 = StepSolverState();
      expect(fb(withOperation(s0, StepOperator.subtract, '3')),
          StepFeedback.wrongOperand);
      expect(fb(withOperation(s0, StepOperator.divide, '3')),
          StepFeedback.notStrategic);
      expect(fb(withOperation(s0, StepOperator.multiply, '0')),
          StepFeedback.zeroOperand);
      expect(fb(StepSolverEngine.selectOperator(s0, StepOperator.add)),
          StepFeedback.incomplete);
      expect(
          fb(StepSolverEngine.editOperand(s0, NumberEntry.parseCanonical('5'))),
          StepFeedback.incomplete);
    });

    test('phase résultat : un seul membre, opération inversée, ÷ vs −', () {
      final afterOp1 = StepSolverEngine.submitOperation(
        task,
        withOperation(const StepSolverState(), StepOperator.subtract, '5'),
      ).state;
      (StepFeedback, String?) res(StepSolverState s, String v) {
        final a = StepSolverEngine.submitResult(task, withResult(s, v)).attempt;
        return (a.feedback, a.misconceptionId);
      }

      expect(res(afterOp1, '20'),
          (StepFeedback.oneSideOnly, MisconceptionIds.oneSideOnly));
      expect(res(afterOp1, '25'),
          (StepFeedback.inverseOperation, MisconceptionIds.inverseOperation));
      expect(res(afterOp1, '14'), (StepFeedback.wrongResult, null));
      expect(res(afterOp1, '15.'), (StepFeedback.incomplete, null));

      final step2 = StepSolverEngine.submitResult(
        task,
        withResult(afterOp1, '15'),
      ).state;
      final afterOp2 = StepSolverEngine.submitOperation(
        task,
        withOperation(step2, StepOperator.divide, '3'),
      ).state;
      expect(res(afterOp2, '12'),
          (StepFeedback.divideAsSubtract, MisconceptionIds.divideAsSubtract));
      expect(res(afterOp2, '45'),
          (StepFeedback.inverseOperation, MisconceptionIds.inverseOperation));
    });

    test('indices gradués : 3 niveaux max, remis à zéro à chaque phase', () {
      var s = const StepSolverState();
      for (var i = 0; i < 5; i++) {
        s = StepSolverEngine.revealHint(s);
      }
      expect(s.hintLevel, 3);
      final t = StepSolverEngine.submitOperation(
        task,
        withOperation(s, StepOperator.subtract, '5'),
      );
      expect(t.attempt.hintLevel, 3);
      expect(t.state.hintLevel, 0);
    });

    test('état sérialisable pour la reprise (aller-retour JSON)', () {
      final s = StepSolverEngine.revealHint(
        withResult(
          StepSolverEngine.submitOperation(
            task,
            withOperation(const StepSolverState(), StepOperator.subtract, '5'),
          ).state,
          '1.',
        ),
      );
      final back = StepSolverState.fromJson(
        (jsonDecode(jsonEncode(s.toJson())) as Map).cast<String, Object?>(),
      );
      expect(back.toJson(), s.toJson());
      expect(back.phase, StepPhase.result);
      expect(back.result.toCanonical(), '1.');
      expect(back.selectedOperator, StepOperator.subtract);
    });
  });
}
