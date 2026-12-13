import 'package:drift/drift.dart' hide isNotNull, isNull;
import 'package:flutter_test/flutter_test.dart';
import 'package:omnilearn_engine/core/database/app_database.dart';
import 'package:omnilearn_engine/features/session/data/learning_repository.dart';
import 'package:omnilearn_engine/features/session/domain/fsrs.dart';
import 'package:omnilearn_engine/features/session/domain/learning_item.dart';
import 'package:omnilearn_engine/features/session/domain/session_plan.dart';

import '../../helpers/content_fixtures.dart';
import '../../helpers/test_database.dart';

void main() {
  late AppDatabase db;
  late DateTime now;
  late LearningRepository repo;

  setUp(() async {
    db = openTestDatabase();
    now = DateTime(2026, 12, 6, 18);
    repo = LearningRepository(db, () => now, allowDraftContent: true);
    await insertProfile(db);
    await insertConcept(db, 'c_eq', 1);
    await insertConcept(db, 'c_prop', 2);
    await insertStepSolverItem(db, 'eq_001', 'c_eq');
    await insertStepSolverItem(db, 'eq_002', 'c_eq');
    await insertStepSolverItem(db, 'prop_001', 'c_prop');
  });

  tearDown(() => db.close());

  test('chargement d\'un item avec ses étapes', () async {
    final item = await repo.loadItem('eq_001');
    expect(item, isNotNull);
    expect(item!.task, isA<StepSolverItemTask>());
    expect((item.task as StepSolverItemTask).task.steps, hasLength(2));
    expect(item.promptFor(AppLocale.fr), 'Résous 3x + 5 = 20.');
    expect(item.promptFor(AppLocale.es), 'Solve 3x + 5 = 20.');
    expect(await repo.loadItem('absent'), isNull);
  });

  test('production : seuls les items relus sont jouables', () async {
    final prod = LearningRepository(db, () => now, allowDraftContent: false);
    expect(await prod.playableItems('c_eq'), isEmpty);
    await (db.update(db.items)..where((i) => i.itemId.equals('eq_002'))).write(
      const ItemsCompanion(reviewStatus: Value(ReviewStatus.founderChecked)),
    );
    expect((await prod.playableItems('c_eq')).map((i) => i.itemId), ['eq_002']);
    await (db.update(db.items)..where((i) => i.itemId.equals('eq_001'))).write(
      const ItemsCompanion(reviewStatus: Value(ReviewStatus.expertReviewed)),
    );
    expect(
      (await prod.playableItems('c_eq')).map((i) => i.itemId),
      unorderedEquals(['eq_001', 'eq_002']),
    );
  });

  group('reprise instantanée (active_session_snapshots)', () {
    SessionSnapshot snapshot({int index = 0, int step = 1}) => SessionSnapshot(
          profileId: 'p1',
          plan: SessionPlan(
            mode: SessionMode.practice,
            itemIds: const ['eq_001', 'eq_002'],
            index: index,
          ),
          stepIndex: step,
          templateState: const {'stepIndex': 1, 'phase': 'result'},
          itemElapsedMs: 4200,
        );

    test('sauvegarde (upsert) et relecture < 2 s', () async {
      await repo.saveSnapshot(snapshot());
      await repo.saveSnapshot(snapshot(index: 1));
      final watch = Stopwatch()..start();
      final loaded = await repo.loadSnapshot('p1');
      final item = await repo.loadItem(loaded!.itemId);
      watch.stop();
      expect(watch.elapsed, lessThan(const Duration(seconds: 2)));
      expect(item, isNotNull);
      expect(loaded.itemId, 'eq_002');
      expect(loaded.plan.index, 1);
      expect(loaded.stepIndex, 1);
      expect(loaded.templateState, {'stepIndex': 1, 'phase': 'result'});
      expect(loaded.itemElapsedMs, 4200);
      expect(await db.select(db.activeSessionSnapshots).get(), hasLength(1));
    });

    test('instantané illisible : supprimé sans bloquer', () async {
      await db.into(db.activeSessionSnapshots).insert(
            ActiveSessionSnapshotsCompanion.insert(
              profileId: 'p1',
              itemId: 'eq_001',
              serializedStateJson: '{"plan": 42}',
              updatedAt: 0,
            ),
          );
      expect(await repo.loadSnapshot('p1'), isNull);
      expect(await db.select(db.activeSessionSnapshots).get(), isEmpty);
    });

    test('effacement en fin de séance', () async {
      await repo.saveSnapshot(snapshot());
      await repo.clearSnapshot('p1');
      expect(await repo.loadSnapshot('p1'), isNull);
    });
  });

  test('tentatives et temps d\'écran du jour (depuis minuit)', () async {
    Future<void> attempt(DateTime at, int ms) {
      now = at;
      return repo.recordAttempt(
        profileId: 'p1',
        itemId: 'eq_001',
        stepId: 's1',
        submitted: const {'phase': 'operation', 'op': 'sub', 'operand': '5'},
        isCorrect: true,
        durationMs: ms,
      );
    }

    await attempt(DateTime(2026, 12, 5, 23, 59), 600000);
    await attempt(DateTime(2026, 12, 6, 0, 1), 90000);
    await attempt(DateTime(2026, 12, 6, 17), 30000);
    now = DateTime(2026, 12, 6, 18);
    expect(await repo.screenTimeToday('p1'), const Duration(minutes: 2));
    final row = (await db.select(db.attemptEvents).get()).first;
    expect(row.submittedBlocksJson, contains('"op":"sub"'));
  });

  group('FSRS local et révisions à l\'ouverture', () {
    test('bilan d\'item : état FSRS et maîtrises mis à jour', () async {
      final state = await repo.applyOutcome(
        profileId: 'p1',
        conceptId: 'c_eq',
        outcome: ItemOutcome()..completed = true,
      );
      expect(state.fsrsReps, 1);
      expect(state.fsrsStability, FsrsScheduler.defaultWeights[2]);
      expect(state.proceduralMasteryPct, 40);
      expect(state.conceptualMasteryPct, 40);
      expect(state.lastReviewedAt, now.millisecondsSinceEpoch);
      expect(state.nextReviewAt, greaterThan(now.millisecondsSinceEpoch));

      final again = await repo.applyOutcome(
        profileId: 'p1',
        conceptId: 'c_eq',
        outcome: ItemOutcome()
          ..record(isCorrect: false, misconceptionId: 'MC_ONE_SIDE_ONLY')
          ..record(isCorrect: false)
          ..completed = true,
      );
      expect(again.fsrsLapses, 1);
      expect(again.proceduralMasteryPct, closeTo(40 * 0.6 + 20 * 0.4, 1e-9));
    });

    test('1 à 3 révisions dues, la plus en retard d\'abord', () async {
      expect(await repo.warmUpItemIds('p1'), isEmpty);
      for (final c in ['c_eq', 'c_prop']) {
        await repo.applyOutcome(
          profileId: 'p1',
          conceptId: c,
          outcome: ItemOutcome()..completed = true,
        );
      }
      expect(await repo.warmUpItemIds('p1'), isEmpty, reason: 'pas encore dû');

      // c_prop plus en retard que c_eq.
      await (db.update(db.reviewStates)
            ..where((r) => r.conceptId.equals('c_prop')))
          .write(const ReviewStatesCompanion(nextReviewAt: Value(1000)));
      await (db.update(db.reviewStates)
            ..where((r) => r.conceptId.equals('c_eq')))
          .write(const ReviewStatesCompanion(nextReviewAt: Value(2000)));
      // eq_001 déjà tenté : eq_002 (jamais vu) est proposé.
      await repo.recordAttempt(
        profileId: 'p1',
        itemId: 'eq_001',
        stepId: 's1',
        submitted: const {},
        isCorrect: true,
        durationMs: 1000,
      );
      expect(await repo.warmUpItemIds('p1'), ['prop_001', 'eq_002']);
      expect(await repo.warmUpItemIds('p1', max: 1), ['prop_001']);
    });
  });
}
