import 'package:flutter/material.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:omnilearn_engine/core/content/misconception_ids.dart';
import 'package:omnilearn_engine/core/database/enums.dart';
import 'package:omnilearn_engine/features/dimensional_analysis/domain/da_engine.dart';
import 'package:omnilearn_engine/features/dimensional_analysis/domain/da_task.dart';
import 'package:omnilearn_engine/features/dimensional_analysis/presentation/da_builder_view.dart';
import 'package:omnilearn_engine/features/dimensional_analysis/presentation/unit_strike_painter.dart';

import '../../helpers/widget_helpers.dart';
import 'da_domain_test.dart' show naclTask, speedTask;

class Recorder {
  final attempts = <DaAttempt>[];
  final states = <DaState>[];
}

Future<Recorder> pumpBuilder(
  WidgetTester tester,
  DaTask task, {
  Locale locale = const Locale('fr'),
  DecimalSeparator separator = DecimalSeparator.comma,
  DaState? initialState,
}) async {
  tester.view.physicalSize = const Size(1200, 2600);
  tester.view.devicePixelRatio = 2.0;
  addTearDown(tester.view.reset);
  final rec = Recorder();
  await tester.pumpWidget(
    localizedApp(
      DaBuilderView(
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

bool isStruck(WidgetTester tester, String key) =>
    tester.widget<StrikableUnit>(find.byKey(Key(key))).struck;

/// Peintres de rayure effectivement actifs (unités rayées à l'écran).
int strikePainters(WidgetTester tester) => tester
    .widgetList<CustomPaint>(find.byType(CustomPaint))
    .map((c) => c.foregroundPainter)
    .whereType<UnitStrikePainter>()
    .where((p) => p.struck && p.progress == 1)
    .length;

String feedbackText(WidgetTester tester) => tester
    .widget<Text>(find.descendant(
      of: find.byKey(const Key('da_feedback')),
      matching: find.byType(Text),
    ))
    .data!;

void main() {
  testWidgets('glisser-déposer : rayure automatique des unités identiques',
      (tester) async {
    final rec = await pumpBuilder(tester, naclTask());
    expect(find.textContaining('2,50 mol NaCl'), findsOneWidget);
    expect(strikePainters(tester), 0);

    await tester.drag(
      find.byKey(const Key('da_tray_molar_mass')),
      tester.getCenter(find.byKey(const Key('da_chain'))) -
          tester.getCenter(find.byKey(const Key('da_tray_molar_mass'))),
    );
    await tester.pumpAndSettle();

    expect(find.byKey(const Key('da_slot_0')), findsOneWidget);
    expect(isStruck(tester, 'da_unit_-1_n_0'), isTrue);
    expect(isStruck(tester, 'da_unit_0_d_0'), isTrue);
    expect(isStruck(tester, 'da_unit_0_n_0'), isFalse);
    expect(strikePainters(tester), 2);
    expect(find.text('Unités restantes : g NaCl'), findsOneWidget);
    // Valeur affichée avec la virgule décimale (FR).
    expect(find.text('58,44'), findsWidgets);
    expect(rec.attempts, isEmpty);
    expect(rec.states.single.chain.single.factorId, 'molar_mass');
  });

  testWidgets('facteur inversé : détection immédiate puis retournement',
      (tester) async {
    final rec = await pumpBuilder(tester, speedTask());
    await tapKey(tester, 'da_tray_km_m');
    await tapKey(tester, 'da_tray_h_min');
    await tester.pumpAndSettle();

    expect(feedbackText(tester), contains('à l\'envers'));
    expect(
        rec.attempts.single.misconceptionId, MisconceptionIds.invertedFactor);
    expect(isStruck(tester, 'da_unit_1_d_0'), isFalse);

    await tapKey(tester, 'da_flip_1');
    await tester.pumpAndSettle();
    expect(find.byKey(const Key('da_feedback')), findsNothing);
    expect(isStruck(tester, 'da_unit_-1_d_0'), isTrue, reason: 'h rayé');
    expect(isStruck(tester, 'da_unit_1_n_0'), isTrue);
    expect(find.text('Unités restantes : m/min'), findsOneWidget);
  });

  testWidgets('parcours complet : chaîne, valeur et chiffres significatifs',
      (tester) async {
    final rec = await pumpBuilder(
      tester,
      naclTask(),
      locale: const Locale('en'),
      separator: DecimalSeparator.dot,
    );
    expect(find.text('Give the answer with 3 significant figures.'),
        findsOneWidget);
    await tapKey(tester, 'da_check_chain');
    expect(feedbackText(tester), 'Add at least one conversion factor.');

    await tapKey(tester, 'da_tray_molar_mass');
    await tapKey(tester, 'da_check_chain');
    await tester.pumpAndSettle();
    expect(find.byKey(const Key('kp_decimal')), findsOneWidget);
    expect(find.byKey(const Key('da_tray_litre')), findsNothing);

    await typeNumber(tester, '146.1');
    await tapKey(tester, 'da_check_value');
    expect(feedbackText(tester), contains('3 significant figures'));

    await tapKey(tester, 'kp_back');
    await tapKey(tester, 'kp_back');
    await tapKey(tester, 'da_check_value');
    expect(feedbackText(tester), 'Excellent! Conversion complete.');
    expect(find.text('146 g NaCl'), findsOneWidget);
    expect(
      rec.attempts.map((a) => (a.stepId, a.feedback)),
      [
        ('chain', DaFeedback.emptyChain),
        ('chain', DaFeedback.unitsOk),
        ('value', DaFeedback.wrongSigFigs),
        ('value', DaFeedback.correct),
      ],
    );
    expect(rec.states.last.isDone, isTrue);
  });

  testWidgets('reprise : chaîne restaurée avec unités déjà rayées',
      (tester) async {
    final task = speedTask();
    await pumpBuilder(tester, task,
        initialState: DaState(chain: task.solution));
    expect(strikePainters(tester), 6);
    expect(find.text('Unités restantes : m/s'), findsOneWidget);
    expect(find.byType(EditableText), findsNothing);
  });
}
