import 'package:flutter/material.dart';
import 'package:flutter_localizations/flutter_localizations.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:omnilearn_engine/core/content/misconception_ids.dart';
import 'package:omnilearn_engine/core/database/enums.dart';
import 'package:omnilearn_engine/core/l10n/l10n.dart';
import 'package:omnilearn_engine/core/widgets/math_keypad.dart';
import 'package:omnilearn_engine/features/step_solver/domain/step_solver_engine.dart';
import 'package:omnilearn_engine/features/step_solver/domain/step_solver_task.dart';
import 'package:omnilearn_engine/features/step_solver/presentation/step_solver_view.dart';

import 'step_solver_domain_test.dart' show threeXPlusFive;

Widget localizedApp(Widget child, {Locale locale = const Locale('fr')}) =>
    MaterialApp(
      locale: locale,
      supportedLocales: AppLocalizations.supportedLocales,
      localizationsDelegates: const [
        AppLocalizations.delegate,
        GlobalMaterialLocalizations.delegate,
        GlobalWidgetsLocalizations.delegate,
        GlobalCupertinoLocalizations.delegate,
      ],
      home: Scaffold(
        body: SingleChildScrollView(
          padding: const EdgeInsets.all(16),
          child: child,
        ),
      ),
    );

class Recorder {
  final attempts = <StepSolverAttempt>[];
  final states = <StepSolverState>[];
}

Future<Recorder> pumpSolver(
  WidgetTester tester,
  StepSolverTask task, {
  Locale locale = const Locale('fr'),
  DecimalSeparator separator = DecimalSeparator.comma,
  StepSolverState? initialState,
}) async {
  tester.view.physicalSize = const Size(1080, 2600);
  tester.view.devicePixelRatio = 2.5;
  addTearDown(tester.view.reset);
  final rec = Recorder();
  await tester.pumpWidget(
    localizedApp(
      StepSolverView(
        task: task,
        separator: separator,
        initialState: initialState,
        onAttempt: rec.attempts.add,
        onStateChanged: rec.states.add,
      ),
      locale: locale,
    ),
  );
  await tester.pumpAndSettle();
  return rec;
}

Future<void> tapKey(WidgetTester tester, String key) async {
  await tester.ensureVisible(find.byKey(Key(key)));
  await tester.tap(find.byKey(Key(key)));
  await tester.pump();
}

/// Saisit une écriture canonique au clavier (`.` = séparateur, `-` = signe).
Future<void> typeNumber(WidgetTester tester, String canonical) async {
  for (final c in canonical.split('')) {
    await tapKey(
      tester,
      switch (c) {
        '.' => 'kp_decimal',
        '/' => 'kp_fraction',
        '-' => 'kp_sign',
        _ => 'kp_$c',
      },
    );
  }
}

Future<void> clearEntry(WidgetTester tester) => tapKey(tester, 'kp_clear');

String feedbackText(WidgetTester tester) => tester
    .widget<Text>(find.descendant(
      of: find.byKey(const Key('ss_feedback')),
      matching: find.byType(Text),
    ))
    .data!;

void main() {
  testWidgets('aucun champ texte : uniquement blocs et clavier structuré',
      (tester) async {
    await pumpSolver(tester, threeXPlusFive());
    expect(find.byType(TextField), findsNothing);
    expect(find.byType(EditableText), findsNothing);
    expect(find.byType(MathKeypad), findsOneWidget);
    for (final op in ['add', 'sub', 'mul', 'div']) {
      expect(find.byKey(Key('ss_op_$op')), findsOneWidget);
    }
  });

  testWidgets('séparateur décimal localisé : « , » en FR, « . » en EN',
      (tester) async {
    await pumpSolver(tester, threeXPlusFive());
    expect(
      find.descendant(
        of: find.byKey(const Key('kp_decimal')),
        matching: find.text(','),
      ),
      findsOneWidget,
    );

    await pumpSolver(
      tester,
      threeXPlusFive(),
      locale: const Locale('en'),
      separator: DecimalSeparator.dot,
    );
    expect(
      find.descendant(
        of: find.byKey(const Key('kp_decimal')),
        matching: find.text('.'),
      ),
      findsOneWidget,
    );
    expect(find.text('Solve for x, one step at a time.'), findsOneWidget);
  });

  testWidgets('résolution complète de 3x + 5 = 20 avec journalisation',
      (tester) async {
    final rec = await pumpSolver(tester, threeXPlusFive());
    expect(find.text('Étape 1 sur 2'), findsOneWidget);

    await tapKey(tester, 'ss_op_sub');
    await typeNumber(tester, '5');
    await tapKey(tester, 'ss_apply');
    expect(feedbackText(tester), 'Bon choix ! Calcule maintenant le résultat.');
    expect(find.byKey(const Key('ss_result_block')), findsOneWidget);
    expect(find.text('Deux membres : − 5'), findsOneWidget);

    await typeNumber(tester, '15');
    await tapKey(tester, 'ss_check');
    expect(find.text('Étape 2 sur 2'), findsOneWidget);

    await tapKey(tester, 'ss_op_div');
    await typeNumber(tester, '3');
    await tapKey(tester, 'ss_apply');
    await typeNumber(tester, '5');
    await tapKey(tester, 'ss_check');

    expect(feedbackText(tester), 'Résolu : x = 5');
    expect(find.byKey(const Key('ss_final_equation')), findsOneWidget);
    expect(find.byType(MathKeypad), findsNothing);
    expect(rec.attempts.map((a) => a.isCorrect), everyElement(isTrue));
    expect(rec.attempts.map((a) => a.stepId), ['s1', 's1', 's2', 's2']);
    expect(rec.states.last.isDone, isTrue);
  });

  testWidgets('diagnostic d\'erreurs types et nouvelle tentative',
      (tester) async {
    final rec = await pumpSolver(tester, threeXPlusFive());

    await tapKey(tester, 'ss_op_add');
    await typeNumber(tester, '5');
    await tapKey(tester, 'ss_apply');
    expect(feedbackText(tester), contains('opération réciproque'));
    expect(
        rec.attempts.last.misconceptionId, MisconceptionIds.inverseOperation);

    await tapKey(tester, 'ss_op_sub');
    await tapKey(tester, 'ss_apply');
    expect(rec.attempts.last.isCorrect, isTrue);

    await typeNumber(tester, '20');
    await tapKey(tester, 'ss_check');
    expect(feedbackText(tester), contains('fais-le aussi à l\'autre'));
    expect(rec.attempts.last.misconceptionId, MisconceptionIds.oneSideOnly);

    await clearEntry(tester);
    await typeNumber(tester, '15');
    await tapKey(tester, 'ss_check');
    await tapKey(tester, 'ss_op_div');
    await typeNumber(tester, '3');
    await tapKey(tester, 'ss_apply');
    await typeNumber(tester, '12');
    await tapKey(tester, 'ss_check');
    expect(
        rec.attempts.last.misconceptionId, MisconceptionIds.divideAsSubtract);
  });

  testWidgets('indices gradués : 3 niveaux, contenu de l\'item puis générés',
      (tester) async {
    await pumpSolver(tester, threeXPlusFive());
    for (var level = 1; level <= 3; level++) {
      await tapKey(tester, 'ss_hint');
      expect(find.byKey(Key('ss_hint_text_$level')), findsOneWidget);
    }
    expect(find.text('1. F1'), findsOneWidget);
    expect(find.text('3. F3'), findsOneWidget);
    expect(find.text('Indice 3/3'), findsOneWidget);
    final hint =
        tester.widget<OutlinedButton>(find.byKey(const Key('ss_hint')));
    expect(hint.onPressed, isNull);

    // Phase résultat : indices générés, décimal localisé.
    await tapKey(tester, 'ss_op_sub');
    await typeNumber(tester, '5');
    await tapKey(tester, 'ss_apply');
    expect(find.byKey(const Key('ss_hint_panel')), findsNothing);
    await tapKey(tester, 'ss_hint');
    await tapKey(tester, 'ss_hint');
    await tapKey(tester, 'ss_hint');
    expect(find.text('3. 20 − 5 = 15'), findsOneWidget);
  });

  testWidgets('saisie décimale à la virgule (FR) et reprise d\'état',
      (tester) async {
    // 2x = 5 → x = 2,5 ; reprise en phase résultat avec « 2, » saisi.
    final task = StepSolverTask.fromParamsJson(
      '{"a":"2","c":"5","display":"decimal"}',
      [
        StepSolverStep.fromColumns(
          stepId: 'only',
          expectedBlocksJson: '{"op":"div","operand":"2","result":"2.5"}',
        ),
      ],
    );
    final rec = await pumpSolver(
      tester,
      task,
      initialState: StepSolverState.fromJson(const {
        'stepIndex': 0,
        'phase': 'result',
        'operator': 'div',
        'operand': '2',
        'result': '2.',
        'hintLevel': 0,
      }),
    );
    expect(find.byKey(const Key('ss_result_block')), findsOneWidget);
    await typeNumber(tester, '5');
    await tapKey(tester, 'ss_check');
    expect(feedbackText(tester), 'Résolu : x = 2,5');
    expect(rec.attempts.single.submitted['value'], '2.5');
  });
}
