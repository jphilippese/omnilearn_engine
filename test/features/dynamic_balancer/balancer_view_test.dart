import 'package:flutter/material.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:omnilearn_engine/core/content/misconception_ids.dart';
import 'package:omnilearn_engine/features/dynamic_balancer/domain/balance_engine.dart';
import 'package:omnilearn_engine/features/dynamic_balancer/domain/balance_task.dart';
import 'package:omnilearn_engine/features/dynamic_balancer/presentation/balance_painter.dart';
import 'package:omnilearn_engine/features/dynamic_balancer/presentation/balancer_view.dart';

import '../../helpers/widget_helpers.dart';
import 'balance_domain_test.dart' show water;

class Recorder {
  final attempts = <BalanceAttempt>[];
  final states = <BalanceState>[];
}

Future<Recorder> pumpView(
  WidgetTester tester,
  BalanceTask task, {
  BalanceState? initialState,
  bool allowHints = true,
}) async {
  tester.view.physicalSize = const Size(1200, 2600);
  tester.view.devicePixelRatio = 2.0;
  addTearDown(tester.view.reset);
  final rec = Recorder();
  await tester.pumpWidget(
    localizedApp(
      SingleChildScrollView(
        child: BalancerView(
          task: task,
          initialState: initialState,
          allowHints: allowHints,
          onAttempt: rec.attempts.add,
          onStateChanged: rec.states.add,
        ),
      ),
      locale: const Locale('fr'),
    ),
  );
  await tester.pumpAndSettle();
  return rec;
}

String text(WidgetTester tester, String key) =>
    tester.widget<Text>(find.byKey(Key(key))).data!;

BalancePainter painter(WidgetTester tester) =>
    tester.widget<CustomPaint>(find.byKey(const Key('db_balance'))).painter!
        as BalancePainter;

void main() {
  testWidgets('équilibre 2 H2 + O2 → 2 H2O : décompte et balance en direct',
      (tester) async {
    final rec = await pumpView(tester, water);
    expect(text(tester, 'db_left_O'), '2');
    expect(text(tester, 'db_right_O'), '1');
    expect(painter(tester).balanced, isFalse);

    // Deux appuis rapides comptent tous les deux.
    await tester.tap(find.byKey(const Key('db_plus_2')));
    await tester.tap(find.byKey(const Key('db_plus_0')));
    await tester.pump();
    expect(text(tester, 'db_coef_0'), '2');
    expect(text(tester, 'db_coef_2'), '2');
    expect(text(tester, 'db_left_H'), '4');
    expect(text(tester, 'db_right_H'), '4');
    expect(painter(tester).balanced, isTrue);
    expect(BalancePainter.tiltFor(4, 4, true), 0);
    expect(rec.states.last.coefficients, [2, 1, 2]);

    await tester.tap(find.byKey(const Key('db_check')));
    await tester.pump();
    expect(text(tester, 'db_feedback'), 'Équilibrée ! 2 H2 + O2 → 2 H2O');
    expect(rec.attempts.single.isCorrect, isTrue);
    expect(find.byKey(const Key('db_check')), findsNothing);
  });

  testWidgets('toucher un indice explique et journalise l\'erreur type',
      (tester) async {
    final rec = await pumpView(tester, water);
    // Formule H2O (espèce 2) : partie 0 = H avec l'indice 2.
    // Cible tactile confortable : au moins 48 dp de haut.
    expect(
      tester.getSize(find.byKey(const Key('db_sub_2_0'))).height,
      greaterThanOrEqualTo(48),
    );
    await tester.tap(find.byKey(const Key('db_sub_2_0')));
    await tester.pump();
    expect(text(tester, 'db_feedback'), contains('petits chiffres'));
    expect(
        rec.attempts.single.misconceptionId, MisconceptionIds.changeSubscript);
    expect(text(tester, 'db_coef_2'), '1');
  });

  testWidgets(
      'coefficients non réduits, indices gradués et sans indice en test',
      (tester) async {
    final rec = await pumpView(
      tester,
      water,
      initialState: BalanceState(coefficients: const [4, 2, 4], hintLevel: 1),
    );
    expect(find.byKey(const Key('db_hint_text_1')), findsOneWidget);
    await tester.tap(find.byKey(const Key('db_hint')));
    await tester.pump();
    expect(
      text(tester, 'db_hint_text_2'),
      '2. Chaque élément est équilibré : les coefficients peuvent-ils être '
      'plus petits ?',
    );
    await tester.tap(find.byKey(const Key('db_check')));
    await tester.pump();
    expect(
        rec.attempts.single.misconceptionId, MisconceptionIds.notLowestTerms);
    await tester.tap(find.byKey(const Key('db_hint')));
    await tester.pump();
    expect(text(tester, 'db_hint_text_3'), '3. Les coefficients sont 2, 1, 2.');

    await pumpView(tester, water, allowHints: false);
    expect(find.byKey(const Key('db_hint')), findsNothing);
  });
}
