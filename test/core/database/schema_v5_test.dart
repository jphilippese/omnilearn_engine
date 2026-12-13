import 'dart:io';

import 'package:drift/drift.dart' hide isNull;
import 'package:drift/native.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:omnilearn_engine/core/database/app_database.dart';
import 'package:omnilearn_engine/features/backup/data/backup_service.dart';
import 'package:omnilearn_engine/features/backup/data/omni_backup_codec.dart';

import '../../helpers/content_fixtures.dart';
import '../../helpers/test_database.dart';

AppDatabase openFile(File file) => AppDatabase(
      NativeDatabase(
        file,
        setup: (raw) => raw.execute('PRAGMA foreign_keys = ON'),
      ),
    );

Future<void> insertAttempt(AppDatabase db, String id, {String? run}) =>
    db.into(db.attemptEvents).insert(
          AttemptEventsCompanion.insert(
            eventId: id,
            profileId: 'lea',
            itemId: 'eq_1',
            stepId: 's1',
            submittedBlocksJson: '{}',
            isCorrect: true,
            durationMs: 1000,
            recordedAt: 0,
            testRunId: Value(run),
          ),
        );

void main() {
  group('Migration v4 → v5 (TA.1a)', () {
    test('données conservées, parcours CORE, nouvelles contraintes', () async {
      final dir = await Directory.systemTemp.createTemp('omni_mig5_');
      addTearDown(() => dir.delete(recursive: true));
      final file = File('${dir.path}/v4.db');

      var db = openFile(file);
      await insertConcept(db, 'c_eq', 1);
      await insertStepSolverItem(db, 'eq_1', 'c_eq');
      await insertProfile(db, id: 'lea', name: 'Léa');
      await db.into(db.reviewStates).insert(
            ReviewStatesCompanion.insert(
              profileId: 'lea',
              conceptId: 'c_eq',
              proceduralMasteryPct: const Value(55),
            ),
          );
      await insertAttempt(db, 'e1');
      await downgradeToV4(db);
      // Schéma 4 : CC_BY_NC acceptée, NUMERIC_RESPONSE refusé.
      await db.customStatement(
        "UPDATE items SET license_type = 'CC_BY_NC' WHERE item_id = 'eq_1'",
      );
      await expectLater(
        db.customStatement(
          "UPDATE items SET template = 'NUMERIC_RESPONSE' WHERE item_id = 'eq_1'",
        ),
        throwsA(anything),
      );
      await db.customStatement(
        "UPDATE items SET license_type = 'INTERNAL_ORIGINAL'",
      );
      await db.close();

      db = openFile(file);
      addTearDown(db.close);
      final version = await db.customSelect('PRAGMA user_version').getSingle();
      expect(version.data.values.single, db.schemaVersion);
      final lea = await db.select(db.learnerProfiles).getSingle();
      expect(lea.learningTrack, LearningTrack.core);
      expect((await db.select(db.concepts).getSingle()).exclusiveTrack, isNull);
      // Aucune suppression en cascade pendant la reconstruction de `items`.
      expect(await db.select(db.itemSteps).get(), hasLength(2));
      expect(await db.select(db.reviewStates).get(), hasLength(1));
      final attempt = await db.select(db.attemptEvents).getSingle();
      expect(attempt.testRunId, isNull);

      // Schéma 5 : NUMERIC_RESPONSE et MOCK_TEST admis, CC_BY_NC refusée.
      await db.customStatement(
        "UPDATE items SET template = 'NUMERIC_RESPONSE', "
        "item_purpose = 'MOCK_TEST' WHERE item_id = 'eq_1'",
      );
      await expectLater(
        db.customStatement("UPDATE items SET license_type = 'CC_BY_NC'"),
        throwsA(anything),
      );
      await expectLater(
        db.customStatement(
          "UPDATE learner_profiles SET learning_track = 'SAT'",
        ),
        throwsA(anything),
      );
      await expectLater(
        db.customStatement(
          "INSERT INTO track_concepts VALUES ('CORE', 'c_eq', 0)",
        ),
        throwsA(anything),
      );

      // Clés étrangères actives : un test blanc supprimé détache ses
      // tentatives sans les effacer.
      await db.into(db.practiceTestRuns).insert(
            PracticeTestRunsCompanion.insert(
              runId: 'r1',
              profileId: 'lea',
              subtest: PracticeSubtest.arithmeticReasoning,
              itemIdsJson: '["eq_1"]',
              startedAt: 0,
            ),
          );
      await (db.update(db.attemptEvents))
          .write(const AttemptEventsCompanion(testRunId: Value('r1')));
      await db.customStatement('DELETE FROM practice_test_runs');
      expect((await db.select(db.attemptEvents).getSingle()).testRunId, isNull);
      await db.customStatement(
          "DELETE FROM learner_profiles WHERE profile_id = 'lea'");
      expect(await db.select(db.attemptEvents).get(), isEmpty);
    });

    test('base vide : migration sans erreur', () async {
      final dir = await Directory.systemTemp.createTemp('omni_mig5e_');
      addTearDown(() => dir.delete(recursive: true));
      final file = File('${dir.path}/v4.db');
      var db = openFile(file);
      await downgradeToV4(db);
      await db.close();
      db = openFile(file);
      addTearDown(db.close);
      expect(await db.select(db.trackConcepts).get(), isEmpty);
      expect(await db.select(db.practiceTestRuns).get(), isEmpty);
    });
  });

  group('Migration v5 → v6 (TP.1)', () {
    test('signed → draft, données conservées, nouveaux statuts admis',
        () async {
      final dir = await Directory.systemTemp.createTemp('omni_mig6_');
      addTearDown(() => dir.delete(recursive: true));
      final file = File('${dir.path}/v5.db');

      var db = openFile(file);
      await insertConceptWithLesson(db, 'c_eq', 1);
      await insertStepSolverItem(db, 'eq_1', 'c_eq');
      await insertProfile(db, id: 'lea', name: 'Léa');
      await insertAttempt(db, 'e1');
      await downgradeToV5(db);
      // Schéma 5 : `signed` existe, `founder_checked` est refusé.
      await db.customStatement("UPDATE items SET review_status = 'signed'");
      await db.customStatement(
        "UPDATE concepts SET lesson_review_status = 'signed'",
      );
      await expectLater(
        db.customStatement(
          "UPDATE items SET review_status = 'founder_checked'",
        ),
        throwsA(anything),
      );
      await db.close();

      db = openFile(file);
      addTearDown(db.close);
      final version = await db.customSelect('PRAGMA user_version').getSingle();
      expect(version.data.values.single, db.schemaVersion);
      expect(
        (await db.select(db.items).getSingle()).reviewStatus,
        ReviewStatus.draft,
      );
      expect(
        (await db.select(db.concepts).getSingle()).lessonReviewStatus,
        ReviewStatus.draft,
      );
      expect(await db.select(db.itemSteps).get(), hasLength(2));
      expect(await db.select(db.attemptEvents).get(), hasLength(1));
      await db.customStatement(
        "UPDATE items SET review_status = 'expert_reviewed'",
      );
      await expectLater(
        db.customStatement("UPDATE items SET review_status = 'signed'"),
        throwsA(anything),
      );
      // Clés étrangères de nouveau actives.
      await db.customStatement('DELETE FROM concepts');
      expect(await db.select(db.attemptEvents).get(), isEmpty);
    });
  });

  group('Sauvegardes .omni (schéma 5)', () {
    const codec = OmniBackupCodec(iterations: 1000, useIsolate: false);
    DateTime now() => DateTime(2026, 12, 13);

    Future<AppDatabase> seeded() async {
      final db = openTestDatabase();
      addTearDown(db.close);
      await insertConcept(db, 'c_eq', 1);
      await insertStepSolverItem(db, 'eq_1', 'c_eq');
      return db;
    }

    test('aller-retour : parcours, test blanc et tentatives liées', () async {
      final source = await seeded();
      await insertProfile(source, id: 'lea', name: 'Léa');
      await (source.update(source.learnerProfiles)).write(
        const LearnerProfilesCompanion(
          learningTrack: Value(LearningTrack.asvab),
        ),
      );
      await source.into(source.practiceTestRuns).insert(
            PracticeTestRunsCompanion.insert(
              runId: 'r1',
              profileId: 'lea',
              subtest: PracticeSubtest.mathematicsKnowledge,
              timeLimitMs: const Value(31 * 60 * 1000),
              itemIdsJson: '["eq_1"]',
              startedAt: 0,
            ),
          );
      await insertAttempt(source, 'e1', run: 'r1');
      final bytes = await BackupService(source, codec, now).exportBytes('1357');

      final target = await seeded();
      final report =
          await BackupService(target, codec, now).importBytes(bytes, '1357');
      expect(report.restoredRows['practice_test_runs'], 1);
      expect(
        (await target.select(target.learnerProfiles).getSingle()).learningTrack,
        LearningTrack.asvab,
      );
      expect(
        (await target.select(target.attemptEvents).getSingle()).testRunId,
        'r1',
      );
    });

    for (final schema in [1, 2, 3, 4]) {
      test('une sauvegarde au schéma $schema se restaure en parcours CORE',
          () async {
        final source = await seeded();
        await insertProfile(source, id: 'lea', name: 'Léa');
        await insertAttempt(source, 'e1');
        final bytes =
            await BackupService(source, codec, now).exportBytes('1357');
        // Forme d'une sauvegarde antérieure : ni colonnes ni table v5.
        final payload = await codec.decrypt(bytes, '1357');
        final tables = payload['tables']! as Map<String, Object?>;
        List<Map<String, Object?>> rows(String t, List<String> drop) => [
              for (final r in (tables[t]! as List).cast<Map<String, Object?>>())
                {...r}..removeWhere((k, _) => drop.contains(k)),
            ];
        final old = await codec.encrypt({
          ...payload,
          'schemaVersion': schema,
          'tables': {
            ...tables,
            'learner_profiles': rows('learner_profiles', ['learning_track']),
            'attempt_events': rows('attempt_events', ['test_run_id']),
          }..remove('practice_test_runs'),
        }, '1357');

        final target = await seeded();
        final report =
            await BackupService(target, codec, now).importBytes(old, '1357');
        expect(report.profileCount, 1);
        expect(
          (await target.select(target.learnerProfiles).getSingle())
              .learningTrack,
          LearningTrack.core,
        );
        expect(await target.select(target.attemptEvents).get(), hasLength(1));
      });
    }
  });
}
