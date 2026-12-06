import 'dart:io';

import 'package:drift/drift.dart' hide isNull, isNotNull;
import 'package:drift/native.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:omnilearn_engine/core/database/app_database.dart';
import 'package:omnilearn_engine/features/assessment/data/assessment_repository.dart';
import 'package:omnilearn_engine/features/backup/data/backup_service.dart';
import 'package:omnilearn_engine/features/backup/data/omni_backup_codec.dart';
import 'package:omnilearn_engine/features/family_club/data/family_club_repository.dart';
import 'package:omnilearn_engine/features/family_club/domain/family_club.dart';
import 'package:omnilearn_engine/features/parent/data/parent_settings_repository.dart';
import 'package:omnilearn_engine/features/session/data/learning_repository.dart';

import '../../helpers/app_harness.dart';
import '../../helpers/content_fixtures.dart';
import '../../helpers/test_database.dart';

void main() {
  group('règles pures', () {
    final now = DateTime(2026, 12, 9, 18); // mercredi

    test('série : jours consécutifs, vivante jusqu\'à hier', () {
      final s = Streak.from([
        DateTime(2026, 12, 2, 9),
        DateTime(2026, 12, 6, 20),
        DateTime(2026, 12, 7, 8),
        DateTime(2026, 12, 7, 21), // même jour : compté une fois
        DateTime(2026, 12, 8, 12),
      ], now);
      expect(s.current, 3);
      expect(s.best, 3);
      expect(Streak.from([DateTime(2026, 12, 7)], now).current, 0);
      expect(Streak.from(const [], now).current, 0);
    });

    test('série : passage à l\'heure d\'hiver sans rupture', () {
      final s = Streak.from([
        for (var d = 20; d <= 31; d++) DateTime(2026, 10, d, 10),
        DateTime(2026, 11, 1, 10),
      ], DateTime(2026, 11, 1, 22));
      expect(s.current, 13);
    });

    test('paliers de série datés', () {
      final s = Streak.from([
        for (var d = 1; d <= 8; d++) DateTime(2026, 12, d, 10),
      ], now);
      expect(s.milestones(), [
        (3, DateTime(2026, 12, 3)),
        (7, DateTime(2026, 12, 7)),
      ]);
    });

    test('semaine du lundi au lundi, objectif par défaut', () {
      final week = FamilyWeek.of(now);
      expect(week.start, DateTime(2026, 12, 7));
      expect(week.end, DateTime(2026, 12, 14));
      expect(FamilyWeek.of(DateTime(2026, 12, 7)).start, DateTime(2026, 12, 7));
      expect(FamilyWeek.of(DateTime(2026, 12, 13, 23)).start,
          DateTime(2026, 12, 7));
      expect(FamilyClub.defaultWeeklyGoal(0), 5);
      expect(FamilyClub.defaultWeeklyGoal(3), 15);
      expect(FamilyClub.takesPart(LearnerRole.early), isFalse);
    });
  });

  group('dépôt', () {
    late AppDatabase db;
    late FamilyClubRepository repo;
    var now = DateTime(2026, 12, 9, 18);
    var events = 0;

    Future<void> attempt(
      String profile,
      String item,
      String step,
      DateTime at, {
      bool ok = true,
      String submitted = '[]',
    }) =>
        db.into(db.attemptEvents).insert(
              AttemptEventsCompanion.insert(
                eventId: 'e${events++}',
                profileId: profile,
                itemId: item,
                stepId: step,
                submittedBlocksJson: submitted,
                isCorrect: ok,
                durationMs: 1000,
                recordedAt: at.millisecondsSinceEpoch,
              ),
            );

    setUp(() async {
      now = DateTime(2026, 12, 9, 18);
      db = openTestDatabase();
      final learning = LearningRepository(db, () => now);
      repo = FamilyClubRepository(
        db,
        AssessmentRepository(db, learning, () => now),
        () => now,
      );
      await insertConcept(db, 'c_eq', 1);
      for (final id in ['eq_1', 'eq_2', 'eq_3']) {
        await insertStepSolverItem(db, id, 'c_eq');
      }
      await insertStepSolverItem(
        db,
        'eq_post',
        'c_eq',
        purpose: ItemPurpose.postTest,
      );
      await insertProfile(db, id: 'lea', name: 'Léa');
      await insertProfile(db, id: 'tom', name: 'Tom');
      await insertProfile(
        db,
        id: 'lou',
        name: 'Lou',
        role: LearnerRole.early,
        ageBand: AgeBand.early3to5,
        dailyLimitMinutes: 10,
      );
      await ParentSettingsRepository(db, testPinHasher, () => now)
          .setPin('2468', parentLocale: AppLocale.fr);
    });

    tearDown(() => db.close());

    test(
        'défi : dernière étape juste, une fois par profil et par item, '
        'semaine courante, profils Éveil exclus', () async {
      final monday = DateTime(2026, 12, 7, 10);
      await attempt('lea', 'eq_1', 's1', monday); // étape intermédiaire
      expect((await repo.challenge()).progress, 0);
      await attempt('lea', 'eq_1', 's2', monday);
      await attempt('lea', 'eq_1', 's2', monday.add(const Duration(hours: 1)));
      await attempt('tom', 'eq_1', 's2', monday);
      await attempt('tom', 'eq_2', 's2', monday, ok: false);
      await attempt('lea', 'eq_3', 's2', DateTime(2026, 12, 6, 23)); // dimanche
      final c = await repo.challenge();
      expect(c.progress, 2);

      // Équation : l'opération juste de la dernière étape ne compte pas,
      // seul le résultat final validé compte.
      await attempt(
        'tom',
        'eq_2',
        's2',
        monday,
        submitted: '{"phase":"operation","op":"div","operand":"3"}',
      );
      expect((await repo.challenge()).progress, 2);
      await attempt(
        'tom',
        'eq_2',
        's2',
        monday.add(const Duration(minutes: 1)),
        submitted: '{"phase":"result","value":"5"}',
      );
      expect((await repo.challenge()).progress, 3);
      expect(c.goal, 10); // 2 profils qui apprennent × 5
      expect(c.reached, isFalse);

      await repo.setWeeklyGoal(5);
      expect((await repo.challenge()).goal, 5);
      await expectLater(repo.setWeeklyGoal(3), throwsArgumentError);
      await repo.setWeeklyGoal(null);
      expect((await repo.challenge()).goal, 10);
    });

    test('défi atteint : daté et affiché sur le mur', () async {
      await repo.setWeeklyGoal(5);
      final items = ['eq_1', 'eq_2', 'eq_3'];
      for (final (i, item) in items.indexed) {
        await attempt('lea', item, 's2', DateTime(2026, 12, 7, 9 + i));
      }
      await attempt('tom', 'eq_1', 's2', DateTime(2026, 12, 8, 9));
      await attempt('tom', 'eq_2', 's2', DateTime(2026, 12, 8, 10));
      final c = await repo.challenge();
      expect(c.reached, isTrue);
      expect(c.reachedAt, DateTime(2026, 12, 8, 10));
      final board = await repo.board();
      expect(
        board.wall.where((a) => a.kind == AchievementKind.familyChallenge),
        hasLength(1),
      );
    });

    test(
        'mur : maîtrise, post-test réussi et paliers de série, '
        'du plus récent au plus ancien, sans profil Éveil', () async {
      for (var d = 3; d <= 9; d++) {
        await attempt('lea', 'eq_1', 's1', DateTime(2026, 12, d, 17));
      }
      await attempt('tom', 'eq_post', 's1', DateTime(2026, 12, 8, 9));
      await attempt('tom', 'eq_post', 's2', DateTime(2026, 12, 8, 9, 1));
      await db.into(db.reviewStates).insert(
            ReviewStatesCompanion.insert(
              profileId: 'tom',
              conceptId: 'c_eq',
              proceduralMasteryPct: const Value(85),
              lastReviewedAt:
                  Value(DateTime(2026, 12, 8, 9, 2).millisecondsSinceEpoch),
            ),
          );

      final board = await repo.board();
      expect(board.members.map((m) => m.profileId), ['lea', 'tom']);
      expect(board.streaks['lea']!.current, 7);
      expect(board.streaks['tom']!.current, 1); // actif hier seulement
      expect(board.streaks.containsKey('lou'), isFalse);
      final kinds = [
        for (final a in board.wall) (a.kind, a.profileId, a.days),
      ];
      expect(
          kinds,
          containsAll([
            (AchievementKind.conceptMastered, 'tom', null),
            (AchievementKind.postTestPassed, 'tom', null),
            (AchievementKind.streak, 'lea', 7),
            (AchievementKind.streak, 'lea', 3),
          ]));
      for (var i = 1; i < board.wall.length; i++) {
        expect(board.wall[i - 1].at.isBefore(board.wall[i].at), isFalse);
      }
      expect(board.conceptNamesJson.keys, contains('c_eq'));
    });

    test('kudos : catalogue fermé, jamais à soi-même ni avec un profil Éveil',
        () async {
      await repo.sendKudos(
        fromProfileId: 'tom',
        toProfileId: 'lea',
        message: KudosMessage.proudOfYou,
      );
      await expectLater(
        repo.sendKudos(
          fromProfileId: 'lea',
          toProfileId: 'lea',
          message: KudosMessage.wellDone,
        ),
        throwsA(isA<KudosRejected>()),
      );
      for (final (from, to) in [('lou', 'lea'), ('lea', 'lou'), ('x', 'lea')]) {
        await expectLater(
          repo.sendKudos(
            fromProfileId: from,
            toProfileId: to,
            message: KudosMessage.wellDone,
          ),
          throwsA(isA<KudosRejected>()),
        );
      }
      // Aucun texte libre ne peut être stocké, même en SQL direct.
      await expectLater(
        db.customInsert(
          "INSERT INTO kudos VALUES ('k', 'tom', 'lea', 'Coucou !', 1, NULL)",
        ),
        throwsA(isA<Exception>()),
      );
      await expectLater(
        db.customInsert(
          "INSERT INTO kudos VALUES ('k', 'tom', 'tom', 'WELL_DONE', 1, NULL)",
        ),
        throwsA(isA<Exception>()),
      );

      final unseen = await repo.unseenKudos('lea');
      expect(unseen.single.message, KudosMessage.proudOfYou);
      expect(unseen.single.fromProfileId, 'tom');
      await repo.markKudosSeen('lea');
      expect(await repo.unseenKudos('lea'), isEmpty);
    });

    test('sauvegarde .omni : kudos et objectif inclus, restaurés', () async {
      await repo.setWeeklyGoal(25);
      await repo.sendKudos(
        fromProfileId: 'lea',
        toProfileId: 'tom',
        message: KudosMessage.greatTeamwork,
      );
      const codec = OmniBackupCodec(iterations: 1000, useIsolate: false);
      final bytes =
          await BackupService(db, codec, () => now).exportBytes('2468');

      final target = openTestDatabase();
      addTearDown(target.close);
      await insertConcept(target, 'c_eq', 1);
      for (final id in ['eq_1', 'eq_2', 'eq_3', 'eq_post']) {
        await insertStepSolverItem(target, id, 'c_eq');
      }
      final report = await BackupService(target, codec, () => now)
          .importBytes(bytes, '2468');
      expect(report.restoredRows['kudos'], 1);
      final k = await target.select(target.kudos).getSingle();
      expect(k.message, KudosMessage.greatTeamwork);
      final settings = await target.select(target.parentSettings).getSingle();
      expect(settings.weeklyFamilyGoal, 25);
    });
  });

  test('migration v1 → v3 : base existante conservée, Club Famille ajouté',
      () async {
    final dir = await Directory.systemTemp.createTemp('omni_mig_');
    addTearDown(() => dir.delete(recursive: true));
    final file = File('${dir.path}/v1.db');

    // Base au schéma 1 : sans table kudos ni objectif hebdomadaire.
    var db = AppDatabase(NativeDatabase(file));
    await insertProfile(db, id: 'lea', name: 'Léa');
    await insertProfile(db, id: 'tom', name: 'Tom');
    await ParentSettingsRepository(db, testPinHasher, DateTime.now)
        .setPin('2468', parentLocale: AppLocale.fr);
    await downgradeToV3(db);
    for (final sql in [
      'DROP TABLE kudos',
      'CREATE TABLE ps_v1 (id INTEGER NOT NULL PRIMARY KEY CHECK (id = 1), '
          'pin_hash TEXT NOT NULL, parent_locale TEXT NOT NULL, '
          'created_at INTEGER NOT NULL)',
      'INSERT INTO ps_v1 SELECT id, pin_hash, parent_locale, created_at '
          'FROM parent_settings',
      'DROP TABLE parent_settings',
      'ALTER TABLE ps_v1 RENAME TO parent_settings',
      // Colonnes des micro-leçons (schéma 3, T5.1).
      'ALTER TABLE concepts DROP COLUMN key_idea_i18n_json',
      'ALTER TABLE concepts DROP COLUMN worked_example_i18n_json',
      'ALTER TABLE concepts DROP COLUMN common_pitfall_i18n_json',
      'ALTER TABLE concepts DROP COLUMN lesson_review_status',
      'PRAGMA user_version = 1',
    ]) {
      await db.customStatement(sql);
    }
    await db.close();

    db = AppDatabase(NativeDatabase(file));
    addTearDown(db.close);
    final settings = await db.select(db.parentSettings).getSingle();
    expect(settings.weeklyFamilyGoal, isNull);
    expect(await db.select(db.learnerProfiles).get(), hasLength(2));
    final repo = FamilyClubRepository(
      db,
      AssessmentRepository(
          db, LearningRepository(db, DateTime.now), DateTime.now),
      DateTime.now,
    );
    await repo.sendKudos(
      fromProfileId: 'lea',
      toProfileId: 'tom',
      message: KudosMessage.keepGoing,
    );
    await repo.setWeeklyGoal(20);
    expect((await repo.challenge()).goal, 20);
    final version = await db.customSelect('PRAGMA user_version').getSingle();
    expect(version.data.values.single, db.schemaVersion);
  });
}
