import 'package:flutter/material.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:omnilearn_engine/core/content/misconception_ids.dart';
import 'package:omnilearn_engine/features/formula_rebuilder/domain/formula_engine.dart';
import 'package:omnilearn_engine/features/formula_rebuilder/domain/formula_task.dart';
import 'package:omnilearn_engine/features/formula_rebuilder/presentation/formula_rebuilder_view.dart';

import '../../helpers/widget_helpers.dart';
import 'formula_domain_test.dart' show isolateMass, rebuildMoles;

class Recorder {
  final attempts = <FormulaAttempt>[];
  final states = <FormulaState>[];
}

Future<Recorder> pumpView(
  WidgetTester tester,
  FormulaTask task, {
  FormulaState? initialState,
  bool allowHints = true,
}) async {
  tester.view.physicalSize = const Size(1200, 2600);
  tester.view.devicePixelRatio = 2.0;
  addTearDown(tester.view.reset);
  final rec = Recorder();
  await tester.pumpWidget(
    localizedApp(
      SingleChildScrollView(
        child: FormulaRebuilderView(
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

String feedback(WidgetTester tester) =>
    tester.widget<Text>(find.byKey(const Key('fx_feedback'))).data!;

void main() {
  testWidgets('reconstruit n = m / M par tuiles, erreur puis réussite',
      (tester) async {
    final rec = await pumpView(tester, rebuildMoles);
    expect(find.text('Construis la formule de n (quantité de matière).'),
        findsOneWidget);
    expect(find.byKey(const Key('fx_tile_n')), findsNothing);

    // À l'envers d'abord.
    await tester.tap(find.byKey(const Key('fx_top_M')));
    await tester.tap(find.byKey(const Key('fx_bottom_m')));
    await tester.pump();
    expect(find.byKey(const Key('fx_tile_M')), findsNothing);
    await tester.tap(find.byKey(const Key('fx_check')));
    await tester.pump();
    expect(feedback(tester), contains("C'est à l'envers"));
    expect(
        rec.attempts.single.misconceptionId, MisconceptionIds.invertedFormula);

    // Changer chaque tuile de côté.
    await tester.tap(find.byKey(const Key('fx_move_top_0')));
    await tester.pump();
    await tester.tap(find.byKey(const Key('fx_move_bottom_0')));
    await tester.pump();
    expect(rec.states.last.expression.toPlain(), 'm / M');
    await tester.tap(find.byKey(const Key('fx_check')));
    await tester.pump();
    expect(feedback(tester), 'Bravo ! n = m / M');
    expect(rec.attempts.last.isCorrect, isTrue);
    expect(find.byKey(const Key('fx_check')), findsNothing);
  });

  testWidgets('indices gradués ; reprise depuis un état sauvegardé',
      (tester) async {
    await pumpView(
      tester,
      isolateMass,
      initialState: FormulaState.fromJson(const {
        'num': ['n'],
        'den': <String>[],
        'hintLevel': 2,
      }),
    );
    expect(find.byKey(const Key('fx_given')), findsOneWidget);
    expect(find.byKey(const Key('fx_top_n')), findsNothing);
    expect(find.text('2. En haut : n × M.'), findsOneWidget);
    await tester.tap(find.byKey(const Key('fx_hint')));
    await tester.pump();
    expect(find.text('3. La formule est m = n × M.'), findsOneWidget);
  });

  testWidgets('pendant un test : aucun indice', (tester) async {
    await pumpView(tester, rebuildMoles, allowHints: false);
    expect(find.byKey(const Key('fx_hint')), findsNothing);
  });

  testWidgets('TP.7 : cartes de même largeur, flèches alignées et nommées',
      (tester) async {
    final semantics = tester.ensureSemantics();
    await pumpView(tester, rebuildMoles);
    final tiles = find.byWidgetPredicate(
      (w) =>
          w.key is ValueKey<String> &&
          (w.key! as ValueKey<String>).value.startsWith('fx_tile_'),
    );
    final rects = [
      for (final e in tiles.evaluate()) tester.getRect(find.byWidget(e.widget))
    ];
    expect(rects.length, greaterThanOrEqualTo(2));
    expect(rects.map((r) => r.width.round()).toSet(), hasLength(1));
    // Flèches à la même distance du bord droit de chaque carte.
    for (final prefix in ['fx_top_', 'fx_bottom_']) {
      final gaps = <int>{};
      for (final e in tiles.evaluate()) {
        final symbol = (e.widget.key! as ValueKey<String>)
            .value
            .substring('fx_tile_'.length);
        final arrow = tester.getRect(find.byKey(Key('$prefix$symbol')));
        final tile = tester.getRect(find.byWidget(e.widget));
        gaps.add((tile.right - arrow.right).round());
        expect(arrow.height, greaterThanOrEqualTo(48));
      }
      expect(gaps, hasLength(1), reason: prefix);
    }
    // Libellés visibles, phrase complète en infobulle et pour le lecteur.
    expect(find.text('En haut'), findsWidgets);
    expect(find.text('En bas'), findsWidgets);
    expect(find.bySemanticsLabel('Mettre m en haut'), findsOneWidget);
    expect(find.bySemanticsLabel('Mettre m en bas'), findsOneWidget);
    expect(
      find.byWidgetPredicate(
        (w) => w is Tooltip && w.message == 'Mettre m en haut',
      ),
      findsOneWidget,
    );
    semantics.dispose();
  });
}
