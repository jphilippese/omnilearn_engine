import 'package:flutter/material.dart';
import 'package:flutter_localizations/flutter_localizations.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:omnilearn_engine/core/content/misconception_ids.dart';
import 'package:omnilearn_engine/core/l10n/l10n.dart';
import 'package:omnilearn_engine/features/fraction_model/domain/fraction.dart';
import 'package:omnilearn_engine/features/fraction_model/domain/fraction_model_evaluator.dart';
import 'package:omnilearn_engine/features/fraction_model/domain/fraction_model_task.dart';
import 'package:omnilearn_engine/features/fraction_model/presentation/fraction_model_painter.dart';
import 'package:omnilearn_engine/features/fraction_model/presentation/fraction_model_view.dart';

Future<List<FractionModelResult>> pumpView(
  WidgetTester tester,
  FractionModelTask task, {
  Locale locale = const Locale('fr'),
}) async {
  tester.view.physicalSize = const Size(1080, 2400);
  tester.view.devicePixelRatio = 2.5;
  addTearDown(tester.view.reset);
  final results = <FractionModelResult>[];
  await tester.pumpWidget(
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
          child: FractionModelView(task: task, onSubmitted: results.add),
        ),
      ),
    ),
  );
  await tester.pumpAndSettle();
  return results;
}

Finder get answerCanvas => find.descendant(
      of: find.byKey(const Key('fm_answer')),
      matching: find.byType(CustomPaint),
    );

Future<void> setParts(WidgetTester tester, int parts) async {
  final label = find.byKey(const Key('fm_parts_label'));
  int current() => int.parse(
        (tester.widget<Text>(label).data ?? '').split(' ').first,
      );
  while (current() != parts) {
    await tester.tap(find.byKey(
      Key(current() < parts ? 'fm_more_parts' : 'fm_fewer_parts'),
    ));
    await tester.pump();
  }
}

/// Touche le centre de la part [index] d'une barre de [parts] parts.
Future<void> tapBarPart(WidgetTester tester, int index, int parts) async {
  final rect = tester.getRect(answerCanvas);
  final inner = rect.deflate(4);
  await tester.tapAt(Offset(
    inner.left + (index + 0.5) * inner.width / parts,
    inner.center.dy,
  ));
  await tester.pump();
}

Future<void> check(WidgetTester tester) async {
  await tester.tap(find.byKey(const Key('fm_check')));
  await tester.pumpAndSettle();
}

String feedbackText(WidgetTester tester) => tester
    .widget<Text>(find.descendant(
      of: find.byKey(const Key('fm_feedback')),
      matching: find.byType(Text),
    ))
    .data!;

void main() {
  testWidgets('addition : détecte (a+c)/(b+d) puis accepte 3/4',
      (tester) async {
    final results = await pumpView(
      tester,
      const AddTask(
        shape: FractionShape.bar,
        operands: (Fraction(1, 4), Fraction(1, 2)),
      ),
    );
    expect(find.text('Construis le résultat de l\'addition.'), findsOneWidget);
    expect(find.byKey(const Key('fm_reference_0')), findsOneWidget);
    expect(find.byKey(const Key('fm_reference_1')), findsOneWidget);

    // Erreur type : 1+1 sur 4+2 = 2/6.
    await setParts(tester, 6);
    await tapBarPart(tester, 0, 6);
    await tapBarPart(tester, 1, 6);
    await check(tester);
    expect(results.single.misconceptionId,
        MisconceptionIds.addNumeratorsAndDenominators);
    expect(feedbackText(tester),
        startsWith('Attention : on n\'additionne pas les dénominateurs'));

    // Modifier le modèle efface le retour.
    await tester.tap(find.byKey(const Key('fm_clear')));
    await tester.pump();
    expect(find.byKey(const Key('fm_feedback')), findsNothing);

    await setParts(tester, 4);
    for (final i in [0, 1, 2]) {
      await tapBarPart(tester, i, 4);
    }
    await check(tester);
    expect(results.last.isCorrect, isTrue);
    expect(results.last.submitted, const Fraction(3, 4));
    expect(feedbackText(tester), 'Bravo, c\'est juste !');
  });

  testWidgets('équivalence (EN) : superposition et nombre de parts imposé',
      (tester) async {
    final results = await pumpView(
      tester,
      const EquivalentTask(
        shape: FractionShape.bar,
        given: Fraction(1, 2),
        targetDenominator: 6,
      ),
      locale: const Locale('en'),
    );
    expect(
      find.text('Build a fraction equal to the model, using 6 equal parts.'),
      findsOneWidget,
    );

    FractionModelPainter painter() =>
        tester.widget<CustomPaint>(answerCanvas).painter!
            as FractionModelPainter;
    expect(painter().overlay, isNull);
    await tester.tap(find.byKey(const Key('fm_overlay')));
    await tester.pump();
    expect(painter().overlay!.intervals, [(0.0, 0.5)]);

    // 2/4 : bonne valeur, mauvais découpage.
    await setParts(tester, 4);
    await tapBarPart(tester, 0, 4);
    await tapBarPart(tester, 1, 4);
    await check(tester);
    expect(results.last.feedback, FractionFeedback.wrongDenominator);
    expect(feedbackText(tester),
        'The amount is right, but cut the shape into 6 parts.');

    // Redécouper en 6 conserve la moitié coloriée : 3/6.
    await setParts(tester, 6);
    expect(painter().model.fraction, const Fraction(3, 6));
    expect(find.bySemanticsLabel('3 of 6 parts colored'), findsOneWidget);
    await check(tester);
    expect(results.last.isCorrect, isTrue);
  });

  testWidgets('disque : toucher une part la colorie / décolorie',
      (tester) async {
    final results = await pumpView(
      tester,
      const RepresentTask(shape: FractionShape.circle, target: Fraction(1, 4)),
    );
    expect(find.byKey(const Key('fm_overlay')), findsNothing);
    await check(tester);
    expect(results.single.feedback, FractionFeedback.empty);

    await setParts(tester, 4);
    final c = tester.getRect(answerCanvas).center;
    // Quart haut-droit (index 0) puis bas-droit (index 1).
    await tester.tapAt(c + const Offset(30, -30));
    await tester.pump();
    await tester.tapAt(c + const Offset(30, 30));
    await tester.pump();
    await check(tester);
    expect(results.last.feedback, FractionFeedback.tooMuch);

    await tester.tapAt(c + const Offset(30, 30));
    await tester.pump();
    // Hors du disque : sans effet.
    await tester.tapAt(c + const Offset(79, 79));
    await tester.pump();
    await check(tester);
    expect(results.last.isCorrect, isTrue);
  });

  test('partIndexAt : barre et disque', () {
    const size = Size(108, 108);
    expect(
      FractionModelPainter.partIndexAt(
          FractionShape.bar, 4, size, const Offset(5, 50)),
      0,
    );
    expect(
      FractionModelPainter.partIndexAt(
          FractionShape.bar, 4, size, const Offset(103, 50)),
      3,
    );
    expect(
      FractionModelPainter.partIndexAt(
          FractionShape.bar, 4, size, const Offset(200, 50)),
      isNull,
    );
    // Disque en 4 : quarts numérotés depuis midi, sens horaire.
    expect(
      FractionModelPainter.partIndexAt(
          FractionShape.circle, 4, size, const Offset(40, 80)),
      2,
    );
    expect(
      FractionModelPainter.partIndexAt(
          FractionShape.circle, 4, size, const Offset(20, 20)),
      3,
    );
  });
}
