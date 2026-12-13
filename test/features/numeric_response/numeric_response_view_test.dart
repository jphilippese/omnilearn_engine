import 'package:flutter/material.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:omnilearn_engine/core/database/enums.dart';
import 'package:omnilearn_engine/core/widgets/math_keypad.dart';
import 'package:omnilearn_engine/features/numeric_response/domain/numeric_engine.dart';
import 'package:omnilearn_engine/features/numeric_response/domain/numeric_task.dart';
import 'package:omnilearn_engine/features/numeric_response/presentation/numeric_response_view.dart';

import '../../helpers/omni_fonts.dart';
import '../../helpers/widget_helpers.dart';
import 'numeric_engine_test.dart' show distractors, task;

final interest = task({
  'compute': '1200 * 0.05 * 3',
  'display': 'decimal',
  'prefix': r'\$',
  'distractors': distractors,
  'hints': {
    'en': ['Hint one.', 'Hint two.', 'Hint three.'],
  },
});

final circle = task({
  'compute': 'pi * 6^2',
  'suffix': r'\text{ ft}^2',
  'figure': {
    'kind': 'circle',
    'labels': {'radius': '6 ft'},
    'alt': {'en': 'A circle with radius 6 feet.'},
  },
});

final diagonal = task({
  'compute': 'sqrt(5^2 + 5^2)',
  'figure': {
    'kind': 'right_triangle',
    'labels': {'leg_a': '5', 'leg_b': '5', 'hypotenuse': '?'},
    'alt': {'en': 'A right triangle with both legs equal to 5.'},
  },
});

Future<List<NumericAttempt>> pump(
  WidgetTester tester,
  NumericTask t, {
  bool choices = false,
  bool allowHints = true,
  double scale = 1,
  Size size = const Size(1080, 2600),
}) async {
  tester.view.physicalSize = size;
  tester.view.devicePixelRatio = 3;
  tester.platformDispatcher.textScaleFactorTestValue = scale;
  addTearDown(tester.view.reset);
  addTearDown(tester.platformDispatcher.clearTextScaleFactorTestValue);
  final attempts = <NumericAttempt>[];
  await tester.pumpWidget(
    localizedApp(
      SingleChildScrollView(
        child: NumericResponseView(
          task: t,
          separator: DecimalSeparator.dot,
          choices: choices,
          allowHints: allowHints,
          onAttempt: attempts.add,
        ),
      ),
      locale: const Locale('en'),
    ),
  );
  await tester.pumpAndSettle();
  return attempts;
}

String feedback(WidgetTester tester) => tester
    .widget<Text>(find.descendant(
      of: find.byKey(const Key('nr_feedback')),
      matching: find.byType(Text),
    ))
    .data!;

void main() {
  setUpAll(loadOmniFonts);

  testWidgets('clavier structuré : aucun champ texte, erreur type, réussite',
      (tester) async {
    final attempts = await pump(tester, interest);
    expect(find.byType(TextField), findsNothing);
    expect(find.byType(EditableText), findsNothing);
    expect(find.byType(MathKeypad), findsOneWidget);

    await typeNumber(tester, '60');
    await tapKey(tester, 'nr_check');
    expect(attempts.last.misconceptionId, 'MC_TEST_ONE_YEAR');
    expect(feedback(tester), contains('common mistake'));

    await tapKey(tester, 'kp_clear');
    await typeNumber(tester, '180');
    await tapKey(tester, 'nr_check');
    expect(attempts.last.feedback, NumericFeedback.solved);
    expect(feedback(tester), 'Correct: 180.');
    expect(find.byKey(const Key('nr_check')), findsNothing);
  });

  testWidgets('indices gradués, masqués pendant un test', (tester) async {
    await pump(tester, interest);
    await tapKey(tester, 'nr_hint');
    await tapKey(tester, 'nr_hint');
    expect(find.byKey(const Key('nr_hint_text_2')), findsOneWidget);
    expect(find.text('2. Hint two.'), findsOneWidget);

    await pump(tester, interest, allowHints: false);
    expect(find.byKey(const Key('nr_hint')), findsNothing);
  });

  testWidgets('4 choix A–D (test blanc) : libellés parlés, sélection',
      (tester) async {
    final attempts = await pump(tester, interest, choices: true);
    expect(find.byType(MathKeypad), findsNothing);
    for (var i = 0; i < 4; i++) {
      expect(find.byKey(Key('nr_choice_$i')), findsOneWidget);
    }
    expect(find.bySemanticsLabel('Answer C: 180'), findsOneWidget);
    await tapKey(tester, 'nr_choice_1');
    await tapKey(tester, 'nr_check');
    expect(attempts.last.submitted['choice'], 'B');
    expect(attempts.last.feedback, NumericFeedback.knownError);
    await tapKey(tester, 'nr_choice_2');
    await tapKey(tester, 'nr_check');
    expect(attempts.last.feedback, NumericFeedback.solved);
  });

  testWidgets('forme □π et □√□ ; figure décrite au lecteur d\'écran',
      (tester) async {
    var attempts = await pump(tester, circle);
    expect(
        find.bySemanticsLabel('A circle with radius 6 feet.'), findsOneWidget);
    expect(find.text('Figure not drawn to scale.'), findsOneWidget);
    await typeNumber(tester, '36');
    await tapKey(tester, 'nr_check');
    expect(attempts.last.feedback, NumericFeedback.solved);

    attempts = await pump(tester, diagonal);
    await typeNumber(tester, '5');
    await tapKey(tester, 'nr_slot_radicand');
    // Le radicande est un entier positif : ni virgule, ni signe, ni fraction.
    expect(
      tester
          .widget<OutlinedButton>(find.byKey(const Key('kp_decimal')))
          .onPressed,
      isNull,
    );
    await typeNumber(tester, '2');
    await tapKey(tester, 'nr_check');
    expect(attempts.last.feedback, NumericFeedback.solved);
  });

  for (final choices in [false, true]) {
    testWidgets(
        'accessibilité : cibles 48 dp, libellés, texte ×2 à 360 dp '
        '(${choices ? '4 choix' : 'clavier'})', (tester) async {
      final handle = tester.ensureSemantics();
      await pump(tester, interest, choices: choices);
      await expectLater(tester, meetsGuideline(androidTapTargetGuideline));
      await expectLater(tester, meetsGuideline(labeledTapTargetGuideline));

      for (final t in [interest, circle, diagonal]) {
        if (choices && !t.supportsChoices) continue;
        await pump(
          tester,
          t,
          choices: choices,
          scale: 2,
          size: const Size(1080, 2340),
        );
        expect(tester.takeException(), isNull);
      }
      handle.dispose();
    });
  }
}
