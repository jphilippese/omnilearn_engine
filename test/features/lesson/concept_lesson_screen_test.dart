import 'package:flutter/material.dart';
import 'package:flutter_math_fork/flutter_math.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:omnilearn_engine/core/database/app_database.dart';
import 'package:omnilearn_engine/features/lesson/presentation/concept_lesson_screen.dart';
import 'package:omnilearn_engine/features/session/data/learning_repository.dart';

import '../../helpers/app_harness.dart';
import '../../helpers/content_fixtures.dart';
import '../../helpers/fake_speech.dart';
import '../../helpers/screen_harness.dart';
import '../../helpers/test_database.dart';

void main() {
  late AppDatabase db;
  late FakeSpeechService speech;

  setUp(() async {
    db = openTestDatabase();
    speech = FakeSpeechService();
    await insertConceptWithLesson(db, 'frac_eq', 1);
    await insertProfile(db);
    await insertProfile(db, id: 'quiet', name: 'Zoé', ttsEnabled: false);
    await insertProfile(db, id: 'en', name: 'Sam', locale: AppLocale.en);
  });

  tearDown(() => db.close());

  /// Ouvre la leçon depuis un écran hôte et rend le résultat du `pop`.
  Future<List<Object?>> open(
    WidgetTester tester, {
    String profileId = 'p1',
    LessonExit exit = LessonExit.practice,
    bool release = false,
    FakeSpeechService? voice,
  }) async {
    final results = <Object?>[];
    await pumpProviderScreen(
      tester,
      [
        ...testOverrides(db, speech: voice ?? speech),
        if (release)
          learningRepositoryProvider.overrideWithValue(
            LearningRepository(db, DateTime.now, allowDraftContent: false),
          ),
      ],
      Builder(
        builder: (context) => Scaffold(
          body: Center(
            child: TextButton(
              key: const Key('host_open'),
              onPressed: () async {
                results.add(
                  await Navigator.of(context).push(
                    MaterialPageRoute<bool>(
                      builder: (_) => ConceptLessonScreen(
                        profileId: profileId,
                        conceptId: 'frac_eq',
                        exit: exit,
                      ),
                    ),
                  ),
                );
              },
              child: const Text('open'),
            ),
          ),
        ),
      ),
    );
    await tester.tap(find.byKey(const Key('host_open')));
    await tester.pumpAndSettle();
    return results;
  }

  Future<void> tapKey(WidgetTester tester, String key) async {
    await tester.ensureVisible(find.byKey(Key(key)));
    await tester.tap(find.byKey(Key(key)));
    await tester.pumpAndSettle();
  }

  testWidgets('3 cartes : idée clé, exemple révélé pas à pas, piège',
      (tester) async {
    final results = await open(tester);
    expect(find.text('Carte 1 sur 3'), findsOneWidget);
    expect(
      find.text('Des fractions équivalentes désignent la même quantité.'),
      findsOneWidget,
    );
    expect(find.text('Une demi-pizza reste une moitié coupée en 4 parts.'),
        findsOneWidget);
    expect(find.byKey(const Key('lesson_previous')), findsNothing);

    await tapKey(tester, 'lesson_next');
    expect(find.text('Carte 2 sur 3'), findsOneWidget);
    expect(find.text('Écris 1/2 avec un dénominateur de 4.'), findsOneWidget);
    expect(find.byKey(const Key('lesson_step_0')), findsNothing);
    // Carte suivante bloquée tant que l'exemple n'est pas entièrement révélé.
    final next = tester.widget<ButtonStyleButton>(
      find.byKey(const Key('lesson_next')),
    );
    expect(next.onPressed, isNull);
    for (var i = 0; i < 3; i++) {
      expect(find.text("Voir l'étape suivante (${i + 1}/3)"), findsOneWidget);
      await tapKey(tester, 'lesson_reveal_step');
      expect(find.byKey(Key('lesson_step_$i')), findsOneWidget);
      expect(find.byKey(Key('lesson_step_${i + 1}')), findsNothing);
    }
    expect(find.byKey(const Key('lesson_reveal_step')), findsNothing);
    expect(find.text('Étape 3 : multiplie par 2.'), findsOneWidget);
    final formulas = tester.widgetList<Math>(find.byType(Math));
    expect(formulas, hasLength(1));
    expect(formulas.every((m) => m.parseError == null), isTrue);

    await tapKey(tester, 'lesson_next');
    expect(find.text('Carte 3 sur 3'), findsOneWidget);
    expect(
        find.text('Ajouter le même nombre en haut et en bas.'), findsOneWidget);
    expect(find.byKey(const Key('lesson_pitfall_right')), findsOneWidget);
    expect(find.byType(Math), findsNWidgets(2));

    // Retour : l'exemple reste révélé.
    await tapKey(tester, 'lesson_previous');
    expect(find.byKey(const Key('lesson_step_2')), findsOneWidget);
    await tapKey(tester, 'lesson_next');

    expect(find.text('Passer à la pratique'), findsOneWidget);
    await tapKey(tester, 'lesson_finish');
    expect(results, [true]);
    expect(find.byType(ConceptLessonScreen), findsNothing);
  });

  testWidgets('lecture vocale : chaque carte et chaque étape, en français',
      (tester) async {
    await open(tester);
    expect(speech.spoken.single.$2, AppLocale.fr);
    expect(speech.texts.single, contains('même quantité'));
    expect(speech.texts.single, contains('demi-pizza'));

    await tapKey(tester, 'lesson_next');
    // « 1/2 » est verbalisé (MathVerbalizer).
    expect(
      speech.texts.last,
      'Écris un demi avec un dénominateur de quatre.',
    );
    await tapKey(tester, 'lesson_reveal_step');
    expect(speech.texts.last, 'Étape un : multiplie par deux.');

    // Bouton « Écouter » de l'étape : relit son texte.
    final before = speech.spoken.length;
    await tester.tap(
      find.descendant(
        of: find.byKey(const Key('lesson_step_0')),
        matching: find.byTooltip('Écouter'),
      ),
    );
    await tester.pump();
    expect(speech.spoken.length, before + 1);

    for (var i = 0; i < 2; i++) {
      await tapKey(tester, 'lesson_reveal_step');
    }
    await tapKey(tester, 'lesson_next');
    expect(speech.texts.last, contains('Ajouter le même nombre'));
    expect(speech.texts.last, contains('Multiplie le haut et le bas'));

    final stops = speech.stops;
    tester.state<NavigatorState>(find.byType(Navigator)).pop();
    await tester.pumpAndSettle();
    expect(speech.stops, greaterThan(stops), reason: 'lecture arrêtée');
  });

  testWidgets('lecture en anglais pour un profil anglophone', (tester) async {
    await open(tester, profileId: 'en', exit: LessonExit.backToExercise);
    // Contenu dans la langue d'apprentissage du profil.
    expect(find.text('Equivalent fractions name the same amount.'),
        findsOneWidget);
    expect(speech.spoken.single.$2, AppLocale.en);
    expect(speech.texts.single, contains('Equivalent fractions'));
  });

  testWidgets('sans lecture vocale : aucun bouton, rien de lu', (tester) async {
    await open(tester, profileId: 'quiet', exit: LessonExit.backToExercise);
    expect(find.byTooltip('Écouter'), findsNothing);
    expect(speech.spoken, isEmpty);
    await tapKey(tester, 'lesson_next');
    for (var i = 0; i < 3; i++) {
      await tapKey(tester, 'lesson_reveal_step');
    }
    await tapKey(tester, 'lesson_next');
    expect(find.text("Reprendre l'exercice"), findsOneWidget);
  });

  testWidgets('aucune voix hors-ligne : la leçon reste utilisable',
      (tester) async {
    final mute = FakeSpeechService(available: false);
    await open(tester, voice: mute);
    expect(tester.takeException(), isNull);
    await tapKey(tester, 'lesson_next');
    expect(find.text('Carte 2 sur 3'), findsOneWidget);
  });

  testWidgets('release : une leçon en brouillon n\'est pas montrée',
      (tester) async {
    final results = await open(tester, release: true);
    expect(find.byKey(const Key('lesson_unavailable')), findsOneWidget);
    await tester.tap(find.text('Fermer'));
    await tester.pumpAndSettle();
    expect(results, [false]);
  });

  for (final scale in [1.0, 2.0]) {
    testWidgets('accessibilité des 3 cartes — texte ×$scale', (tester) async {
      final semantics = tester.ensureSemantics();
      tester.platformDispatcher.textScaleFactorTestValue = scale;
      addTearDown(tester.platformDispatcher.clearTextScaleFactorTestValue);
      await open(tester);
      Future<void> check() async {
        expect(tester.takeException(), isNull);
        if (scale == 1.0) {
          await expectLater(tester, meetsGuideline(androidTapTargetGuideline));
          await expectLater(tester, meetsGuideline(iOSTapTargetGuideline));
          await expectLater(tester, meetsGuideline(labeledTapTargetGuideline));
          await expectLater(tester, meetsGuideline(textContrastGuideline));
        }
      }

      await check();
      await tapKey(tester, 'lesson_next');
      for (var i = 0; i < 3; i++) {
        await tapKey(tester, 'lesson_reveal_step');
      }
      await check();
      await tapKey(tester, 'lesson_next');
      await check();
      semantics.dispose();
      await unmountScreen(tester);
    });
  }
}
