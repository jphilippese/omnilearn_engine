import 'dart:io';

import 'package:drift/native.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:omnilearn_engine/core/content/review/content_review.dart';
import 'package:omnilearn_engine/core/content/seed/seed_bundle.dart';
import 'package:omnilearn_engine/core/content/seed/seed_importer.dart';
import 'package:omnilearn_engine/core/database/app_database.dart';
import 'package:omnilearn_engine/features/backup/data/backup_service.dart';
import 'package:omnilearn_engine/features/backup/data/omni_backup_codec.dart';
import 'package:omnilearn_engine/features/lesson/domain/concept_lesson.dart';

import '../../helpers/content_fixtures.dart';
import '../../helpers/test_database.dart';

final curriculumText = File(SeedAssets.curriculum).readAsStringSync();
final glossaryText = File(SeedAssets.glossary).readAsStringSync();

/// Curriculum du seed sans ses leçons, avec [lesson] posée sur le premier
/// concept.
Map<String, Object?> withLesson(Map<String, Object?>? lesson) {
  final json = ContentReview.decode(curriculumText);
  final concepts = (json['concepts']! as List).cast<Map<String, Object?>>();
  for (final c in concepts) {
    c.remove('lesson');
  }
  final first = concepts.first;
  if (lesson == null) {
    first.remove('lesson');
  } else {
    first['lesson'] = lesson;
  }
  return json;
}

SeedBundle parse(Map<String, Object?> curriculum) => SeedBundle.parse(
      curriculumJson: ContentReview.encode(curriculum),
      glossaryJson: glossaryText,
    );

Matcher rejectedWith(String fragment) => throwsA(
      isA<SeedValidationException>().having(
        (e) => e.errors.join('\n'),
        'errors',
        contains(fragment),
      ),
    );

void main() {
  group('SeedBundle : bloc lesson', () {
    test('leçon valide décodée et rangée dans les colonnes de concepts', () {
      final seed = parse(withLesson(sampleLessonJson()));
      final lesson = seed.lessons.firstWhere(
        (l) => l.conceptId == 'frac_represent',
      );
      expect(lesson.workedExample.steps, hasLength(3));
      expect(lesson.reviewStatus, ReviewStatus.draft);
      expect(lesson.keyIdea.text.of(AppLocale.es), startsWith('Las'));
      final row = seed.concepts.first;
      expect(row.keyIdeaI18nJson, contains('Equivalent fractions'));
      expect(row.lessonReviewStatus, ReviewStatus.draft);
      final again = ConceptLesson.fromRow(row)!;
      expect(again.formulas, hasLength(3));
      expect(again.texts.length, 5 + 3);
    });

    test('concept sans leçon : colonnes nulles, toujours valide', () {
      final seed = parse(withLesson(null));
      expect(seed.concepts.first.keyIdeaI18nJson, isNull);
      expect(ConceptLesson.fromRow(seed.concepts.first), isNull);
    });

    test('rejets : étapes, langues, TeX, statut, signature', () {
      expect(
        () => parse(withLesson(sampleLessonJson(steps: 2))),
        rejectedWith('3 à 4 étapes'),
      );
      expect(
        () => parse(withLesson(sampleLessonJson(steps: 5))),
        rejectedWith('3 à 4 étapes'),
      );
      final noFr = sampleLessonJson();
      ((noFr['keyIdea']! as Map)['analogy']! as Map).remove('fr');
      expect(() => parse(withLesson(noFr)), rejectedWith('"fr" manquante'));
      final badLang = sampleLessonJson();
      ((badLang['commonPitfall']! as Map)['fix']! as Map)['de'] = 'x';
      expect(() => parse(withLesson(badLang)), rejectedWith('"de"'));
      final badTex = sampleLessonJson();
      (badTex['commonPitfall']! as Map)['wrongTex'] = r'\frac{1}{2';
      expect(
        () => parse(withLesson(badTex)),
        rejectedWith('accolades déséquilibrées'),
      );
      expect(
        () => parse(withLesson(sampleLessonJson(status: 'approved'))),
        rejectedWith('concepts[0]'),
      );
      // `signed` n'existe plus depuis le schéma 6 (TP.1).
      expect(
        () => parse(withLesson(sampleLessonJson(status: 'signed'))),
        rejectedWith('concepts[0]'),
      );
      expect(
        () => parse(withLesson(sampleLessonJson(status: 'founder_checked'))),
        rejectedWith('un statut relu exige un relecteur'),
      );
      expect(
        () => parse(withLesson(sampleLessonJson(reviewer: 'Ana'))),
        rejectedWith('un statut relu exige un relecteur'),
      );
      final checked = parse(
        withLesson(
          sampleLessonJson(status: 'expert_reviewed', reviewer: 'Ana'),
        ),
      ).lessons.first;
      expect(checked.isChecked, isTrue);
      expect(checked.reviewStatus, ReviewStatus.expertReviewed);
    });

    test('TeX : séparateur décimal du profil', () {
      expect(
        localizeTex(r'2.5 \times 1.25 = 3.125', DecimalSeparator.comma),
        r'2{,}5 \times 1{,}25 = 3{,}125',
      );
      expect(localizeTex('2.5', DecimalSeparator.dot), '2.5');
      expect(localizeTex(r'x. \quad 3', DecimalSeparator.comma), r'x. \quad 3');
    });
  });

  group('relecture', () {
    test('rapport : section micro-leçon par concept', () {
      final seed = parse(withLesson(sampleLessonJson()));
      final report = ContentReview.report(seed, conceptId: 'frac_represent');
      expect(report, contains('### Micro-leçon · brouillon'));
      expect(report, contains('Idée clé'));
      expect(report, contains('FR : Une demi-pizza reste une moitié'));
      expect(report, contains(r'~~`\frac{1+2}{2+2} = \frac{3}{4}`~~'));
      expect(report, contains('- [ ] Leçon approuvée'));
      expect(
        ContentReview.report(parse(withLesson(null)),
            conceptId: 'frac_represent'),
        contains('### Micro-leçon : absente'),
      );
    });

    test('sign-lesson : relecteur et date, seed revalidé, déjà signées', () {
      final curriculum = withLesson(sampleLessonJson());
      final result = ContentReview.signLessons(
        curriculum,
        level: ReviewStatus.founderChecked,
        reviewer: ' Ana ',
        date: DateTime(2026, 12, 6),
        conceptIds: {'frac_represent'},
      );
      expect(result.signed, ['frac_represent']);
      final seed = parse(result.document);
      final lesson = seed.lessons.single;
      expect(lesson.reviewStatus, ReviewStatus.founderChecked);
      final concept = (result.document['concepts']! as List).first as Map;
      expect((concept['lesson'] as Map)['reviewer'], 'Ana (2026-12-06)');
      // L'original n'est pas modifié.
      expect(
        ((curriculum['concepts']! as List).first as Map)['lesson'],
        containsPair('reviewStatus', 'draft'),
      );

      final again = ContentReview.signLessons(
        result.document,
        level: ReviewStatus.founderChecked,
        reviewer: 'Ana',
        date: DateTime(2026, 12, 7),
      );
      expect(again.signed, isEmpty);
      expect(again.alreadySigned, ['frac_represent']);

      // Relecture enseignant : accord exigé, puis niveau supérieur.
      expect(
        () => ContentReview.signLessons(
          result.document,
          level: ReviewStatus.expertReviewed,
          reviewer: 'M. Diallo',
          date: DateTime(2026, 12, 8),
        ),
        throwsFormatException,
      );
      final expert = ContentReview.signLessons(
        result.document,
        level: ReviewStatus.expertReviewed,
        reviewer: 'M. Diallo',
        date: DateTime(2026, 12, 8),
        consent: true,
      );
      expect(expert.signed, ['frac_represent']);
      expect(
        parse(expert.document).lessons.single.reviewer,
        'M. Diallo, enseignant (2026-12-08, accord donné)',
      );

      expect(
        () => ContentReview.signLessons(curriculum,
            level: ReviewStatus.founderChecked,
            reviewer: 'Ana',
            date: DateTime(2026),
            conceptIds: {'nope'}),
        throwsFormatException,
      );
      expect(
        () => ContentReview.signLessons(withLesson(null),
            level: ReviewStatus.founderChecked,
            reviewer: 'Ana',
            date: DateTime(2026),
            conceptIds: {'frac_represent'}),
        throwsA(isA<FormatException>()
            .having((e) => e.message, 'message', contains('sans leçon'))),
      );
      expect(
        () => ContentReview.signLessons(curriculum,
            level: ReviewStatus.founderChecked,
            reviewer: ' ',
            date: DateTime(2026)),
        throwsFormatException,
      );
      expect(
        () => ContentReview.signLessons(curriculum,
            level: ReviewStatus.draft, reviewer: 'Ana', date: DateTime(2026)),
        throwsFormatException,
      );
    });
  });

  group('base de données (schéma 3)', () {
    test('import idempotent : la leçon est relue depuis la base', () async {
      final db = openTestDatabase();
      addTearDown(db.close);
      final seed = parse(withLesson(sampleLessonJson()));
      await SeedImporter(db).import(seed);
      await SeedImporter(db).import(seed);
      final row = await (db.select(db.concepts)
            ..where((c) => c.conceptId.equals('frac_represent')))
          .getSingle();
      final lesson = ConceptLesson.fromRow(row)!;
      expect(lesson.pitfall.rightTex, contains(r'\times'));
      expect(lesson.workedExample.problem.of(AppLocale.fr), contains('1/2'));
    });

    test('migration v2 → v3 : colonnes ajoutées, données conservées', () async {
      final dir = await Directory.systemTemp.createTemp('omni_mig3_');
      addTearDown(() => dir.delete(recursive: true));
      final file = File('${dir.path}/v2.db');

      var db = AppDatabase(NativeDatabase(file));
      await insertConcept(db, 'c_eq', 1);
      await insertStepSolverItem(db, 'eq_1', 'c_eq');
      final profile = await insertProfile(db);
      await downgradeToV3(db);
      for (final sql in [
        'ALTER TABLE concepts DROP COLUMN key_idea_i18n_json',
        'ALTER TABLE concepts DROP COLUMN worked_example_i18n_json',
        'ALTER TABLE concepts DROP COLUMN common_pitfall_i18n_json',
        'ALTER TABLE concepts DROP COLUMN lesson_review_status',
        'PRAGMA user_version = 2',
      ]) {
        await db.customStatement(sql);
      }
      await db.close();

      db = AppDatabase(NativeDatabase(file));
      addTearDown(db.close);
      final concept = await db.select(db.concepts).getSingle();
      expect(concept.keyIdeaI18nJson, isNull);
      expect(concept.lessonReviewStatus, ReviewStatus.draft);
      expect(await db.select(db.items).get(), hasLength(1));
      expect(
        (await db.select(db.learnerProfiles).getSingle()).profileId,
        profile,
      );
      final version = await db.customSelect('PRAGMA user_version').getSingle();
      expect(version.data.values.single, db.schemaVersion);
      // Le contenu se réimporte ensuite avec ses leçons.
      await SeedImporter(db).import(parse(withLesson(sampleLessonJson())));
      expect(
        (await db.select(db.concepts).get())
            .where((c) => c.keyIdeaI18nJson != null),
        hasLength(1),
      );
    });

    test('sauvegarde .omni au schéma 2 toujours restaurable', () async {
      const codec = OmniBackupCodec(iterations: 1000, useIsolate: false);
      DateTime now() => DateTime(2026, 12, 6);
      final source = openTestDatabase();
      final target = openTestDatabase();
      addTearDown(source.close);
      addTearDown(target.close);
      for (final db in [source, target]) {
        await insertConcept(db, 'c_eq', 1);
        await insertStepSolverItem(db, 'eq_1', 'c_eq');
      }
      await insertProfile(source, id: 'lea', name: 'Léa');
      final bytes = await BackupService(source, codec, now).exportBytes('2468');
      final payload = await codec.decrypt(bytes, '2468');
      expect(payload['schemaVersion'], source.schemaVersion);
      final v2 = await codec.encrypt({...payload, 'schemaVersion': 2}, '2468');
      final report =
          await BackupService(target, codec, now).importBytes(v2, '2468');
      expect(report.profileCount, 1);
    });
  });
}
