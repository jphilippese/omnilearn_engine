import 'dart:io';

import 'package:flutter/material.dart';
import 'package:flutter_math_fork/flutter_math.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:omnilearn_engine/core/content/seed/seed_bundle.dart';
import 'package:omnilearn_engine/core/content/seed/seed_importer.dart';
import 'package:omnilearn_engine/core/database/app_database.dart';
import 'package:omnilearn_engine/features/lesson/presentation/concept_lesson_screen.dart';

import '../../helpers/app_harness.dart';
import '../../helpers/content_fixtures.dart';
import '../../helpers/fake_speech.dart';
import '../../helpers/screen_harness.dart';
import '../../helpers/test_database.dart';

/// Contrôle final des 45 micro-leçons du seed (T5.4).
void main() {
  final seed = SeedBundle.parse(
    curriculumJson: File(SeedAssets.curriculum).readAsStringSync(),
    glossaryJson: File(SeedAssets.glossary).readAsStringSync(),
  );

  test('une leçon complète par concept, EN/FR/ES, relue et signée', () {
    expect(seed.lessons, hasLength(seed.concepts.length));
    expect(
      seed.lessons.map((l) => l.conceptId).toSet(),
      seed.concepts.map((c) => c.conceptId).toSet(),
    );
    final exclusive = {
      for (final c in seed.concepts)
        if (c.exclusiveTrack != null) c.conceptId,
    };
    for (final lesson in seed.lessons) {
      final id = lesson.conceptId;
      // Module ASVAB (TA.1b) : leçons en anglais seul.
      final locales =
          exclusive.contains(id) ? [AppLocale.en] : AppLocale.values;
      // Revenues en draft le 13 déc. 2026 (TP.1) : seul Philippe les
      // repasse en founder_checked ; un statut relu exige un relecteur.
      expect(
        lesson.reviewStatus == ReviewStatus.draft || lesson.reviewer != null,
        isTrue,
        reason: id,
      );
      expect(lesson.workedExample.steps.length, inInclusiveRange(3, 4),
          reason: id);
      expect(lesson.formulas, isNotEmpty, reason: '$id : formules rendues');
      for (final text in lesson.texts) {
        for (final locale in locales) {
          expect(text.has(locale), isTrue, reason: '$id ${locale.code}');
        }
      }
    }
  });

  for (final (locale, scale) in [(AppLocale.fr, 2.0), (AppLocale.en, 1.0)]) {
    testWidgets(
        'les 45 leçons s\'affichent à 360 dp, formules valides '
        '(${locale.code}, texte ×$scale)', (tester) async {
      final db = openTestDatabase();
      await tester.runAsync(() async {
        await SeedImporter(db).import(seed);
        await insertProfile(db, locale: locale);
      });
      tester.view.physicalSize = const Size(1080, 2340);
      tester.view.devicePixelRatio = 3.0;
      tester.platformDispatcher.textScaleFactorTestValue = scale;
      addTearDown(tester.view.reset);
      addTearDown(tester.platformDispatcher.clearTextScaleFactorTestValue);
      final failures = <String>[];
      final speech = FakeSpeechService();

      Future<void> tap(String key) async {
        await tester.ensureVisible(find.byKey(Key(key)));
        await tester.tap(find.byKey(Key(key)));
        await tester.pumpAndSettle();
      }

      void checkFormulas(String where) {
        for (final math in tester.widgetList<Math>(find.byType(Math))) {
          if (math.parseError != null) {
            failures.add('$where : ${math.parseError}');
          }
        }
        final error = tester.takeException();
        if (error != null) failures.add('$where : $error');
      }

      for (final lesson in seed.lessons) {
        final id = lesson.conceptId;
        await pumpProviderScreen(
          tester,
          testOverrides(db, speech: speech),
          ConceptLessonScreen(profileId: 'p1', conceptId: id),
          locale: Locale(locale.code),
        );
        checkFormulas('$id carte 1');
        await tap('lesson_next');
        while (
            find.byKey(const Key('lesson_reveal_step')).evaluate().isNotEmpty) {
          await tap('lesson_reveal_step');
        }
        checkFormulas('$id carte 2');
        await tap('lesson_next');
        checkFormulas('$id carte 3');
        expect(find.byKey(const Key('lesson_finish')), findsOneWidget);
        await unmountScreen(tester);
      }
      // Chaque carte et chaque étape ont été lues à voix haute.
      expect(speech.spoken.every((s) => s.$2 == locale), isTrue);
      expect(
        speech.spoken.length,
        seed.lessons.fold<int>(
          0,
          (n, l) => n + 3 + l.workedExample.steps.length,
        ),
      );
      expect(failures, isEmpty, reason: failures.join('\n'));
      await tester.runAsync(db.close);
    });
  }
}
