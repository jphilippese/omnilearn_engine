import 'package:drift/drift.dart' hide isNull, isNotNull;
import 'package:flutter/material.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:omnilearn_engine/core/database/app_database.dart';
import 'package:omnilearn_engine/features/assessment/data/assessment_repository.dart';
import 'package:omnilearn_engine/features/assessment/domain/concept_assessment.dart';
import 'package:omnilearn_engine/features/session/data/learning_repository.dart';
import 'package:omnilearn_engine/features/session/domain/session_plan.dart';
import 'package:omnilearn_engine/features/session/presentation/learning_session_screen.dart';

import '../../helpers/app_harness.dart';
import '../../helpers/content_fixtures.dart';
import '../../helpers/screen_harness.dart';
import '../../helpers/test_database.dart';
import '../../helpers/widget_helpers.dart';

void main() {
  group('ConceptAssessment', () {
    final t0 = DateTime(2026, 12, 1, 10);

    test('gain pré → post et maîtrise confirmée', () {
      final a = ConceptAssessment(
        conceptId: 'c',
        preTotal: 2,
        prePassed: 1,
        postTotal: 2,
        postPassed: 2,
        postLastAt: t0,
      );
      expect(a.prePct, 50);
      expect(a.postPct, 100);
      expect(a.gainPts, 50);
      expect(a.mastered, isTrue);
      expect(a.masteredAt, t0);
      expect(const ConceptAssessment(conceptId: 'c').gainPts, isNull);
    });

    test('rappel J+7 : dû 7 jours après la maîtrise, une seule fois', () {
      final a = ConceptAssessment(
        conceptId: 'c',
        postTotal: 1,
        postPassed: 1,
        postLastAt: t0,
      );
      expect(
          a.jPlus7DueAt(t0.add(const Duration(days: 6, hours: 23))), isFalse);
      expect(a.jPlus7DueAt(t0.add(const Duration(days: 7))), isTrue);
      final done = ConceptAssessment(
        conceptId: 'c',
        postTotal: 1,
        postPassed: 1,
        postLastAt: t0,
        jPlus7LastAt: t0.add(const Duration(days: 8)),
      );
      expect(done.jPlus7DueAt(t0.add(const Duration(days: 9))), isFalse);
    });

    test('post-test repassé seulement après de la pratique', () {
      final failed = ConceptAssessment(
        conceptId: 'c',
        postTotal: 2,
        postPassed: 1,
        postLastAt: t0,
        practiceLastAt: t0.subtract(const Duration(hours: 1)),
      );
      expect(failed.postTestWanted(masteryPct: 90), isFalse);
      final practisedAgain = ConceptAssessment(
        conceptId: 'c',
        postTotal: 2,
        postPassed: 1,
        postLastAt: t0,
        practiceLastAt: t0.add(const Duration(hours: 1)),
      );
      expect(practisedAgain.postTestWanted(masteryPct: 90), isTrue);
      expect(practisedAgain.postTestWanted(masteryPct: 60), isFalse);
      expect(
        const ConceptAssessment(conceptId: 'c').postTestWanted(masteryPct: 80),
        isTrue,
      );
    });
  });

  group('AssessmentRepository', () {
    late AppDatabase db;
    late DateTime now;
    late LearningRepository learning;
    late AssessmentRepository repo;

    setUp(() async {
      db = openTestDatabase();
      now = DateTime(2026, 12, 6, 18);
      learning = LearningRepository(db, () => now);
      repo = AssessmentRepository(db, learning, () => now);
      await insertConcept(db, 'c1', 1);
      await insertConcept(db, 'c2', 2);
      for (final (id, purpose) in [
        ('c1_place', ItemPurpose.placement),
        ('c1_pre', ItemPurpose.preTest),
        ('c1_practice', ItemPurpose.practice),
        ('c1_post', ItemPurpose.postTest),
        ('c1_j7', ItemPurpose.jPlus7),
        ('c2_place', ItemPurpose.placement),
      ]) {
        await insertStepSolverItem(db, id, id.substring(0, 2),
            purpose: purpose);
      }
      await insertProfile(db);
    });

    tearDown(() => db.close());

    Future<void> attempt(String itemId, bool ok, {bool tutored = false}) =>
        learning.recordAttempt(
          profileId: 'p1',
          itemId: itemId,
          stepId: 's1',
          submitted: const {},
          isCorrect: ok,
          durationMs: 1000,
          isTutoredSession: tutored,
        );

    test('pré-test, pratique, post-test puis rappel J+7', () async {
      // 1re séance : pré-test puis pratique ; seule la pratique est listée
      // dans le parcours.
      expect(
        (await repo.conceptPlan('p1', 'c1', masteryPct: 0))!.itemIds,
        ['c1_pre', 'c1_practice'],
      );
      expect(
        (await learning.playableItems('c1')).map((i) => i.itemId),
        ['c1_practice'],
      );
      await attempt('c1_pre', false);
      await attempt('c1_practice', true);

      // Pré-test fait : pratique seule tant que la maîtrise est faible.
      expect(
        (await repo.conceptPlan('p1', 'c1', masteryPct: 40))!.itemIds,
        ['c1_practice'],
      );
      // Maîtrise atteinte : post-test seul.
      final post = await repo.conceptPlan('p1', 'c1', masteryPct: 85);
      expect(post!.itemIds, ['c1_post']);
      now = now.add(const Duration(minutes: 5));
      await attempt('c1_post', true);

      final a = await repo.assessment('p1', 'c1');
      expect(a.prePct, 0);
      expect(a.postPct, 100);
      expect(a.gainPts, 100);
      expect(
        (await repo.conceptPlan('p1', 'c1', masteryPct: 85))!.itemIds,
        ['c1_practice'],
      );

      // Rappel J+7 servi en échauffement, une seule fois.
      expect(await repo.dueJPlus7ItemIds('p1'), isEmpty);
      now = now.add(const Duration(days: 7));
      expect(await repo.warmUpItemIds('p1'), contains('c1_j7'));
      expect((await repo.warmUpItemIds('p1')).first, 'c1_j7');
      await attempt('c1_j7', true);
      expect(await repo.dueJPlus7ItemIds('p1'), isEmpty);
    });

    test('un post-test échoué se repasse après de la pratique', () async {
      await attempt('c1_pre', true);
      now = now.add(const Duration(minutes: 1));
      await attempt('c1_practice', true);
      now = now.add(const Duration(minutes: 1));
      await attempt('c1_post', false);
      expect((await repo.assessment('p1', 'c1')).mastered, isFalse);
      expect(
        (await repo.conceptPlan('p1', 'c1', masteryPct: 90))!.itemIds,
        ['c1_practice'],
      );
      now = now.add(const Duration(minutes: 1));
      await attempt('c1_practice', true);
      expect(
        (await repo.conceptPlan('p1', 'c1', masteryPct: 90))!.itemIds,
        ['c1_post'],
      );
      now = now.add(const Duration(minutes: 1));
      await attempt('c1_post', true);
      // Seule la dernière passation compte.
      expect((await repo.assessment('p1', 'c1')).mastered, isTrue);
    });

    test('les séances tutorées ne comptent pas dans les tests', () async {
      await attempt('c1_pre', true, tutored: true);
      expect((await repo.assessment('p1', 'c1')).preDone, isFalse);
    });

    test('positionnement : proposé une fois, place sur le fil', () async {
      expect(await repo.needsPlacement('p1', AgeBand.middle11to14), isTrue);
      expect(
        await repo.placementItemIds(AgeBand.middle11to14),
        ['c1_place', 'c2_place'],
      );
      // Aucun item de positionnement pour une tranche plus jeune.
      expect(await repo.placementItemIds(AgeBand.primary6to10), isEmpty);

      await attempt('c1_place', true);
      await learning.applyPlacementSuccess(profileId: 'p1', conceptId: 'c1');
      final state = await learning.reviewState('p1', 'c1');
      expect(state!.proceduralMasteryPct, 80);
      expect(state.conceptualMasteryPct, 80);
      expect(state.fsrsReps, 1);
      expect(await repo.needsPlacement('p1', AgeBand.middle11to14), isFalse);

      // Ne fait jamais régresser un état existant.
      await db.update(db.reviewStates).write(
            const ReviewStatesCompanion(
              proceduralMasteryPct: Value(95),
            ),
          );
      await learning.applyPlacementSuccess(profileId: 'p1', conceptId: 'c1');
      expect(
          (await learning.reviewState('p1', 'c1'))!.proceduralMasteryPct, 95);
    });
  });

  testWidgets(
      'séance de positionnement : sans indice, « Passer » après une erreur, '
      'arrêt après deux échecs', (tester) async {
    final db = openTestDatabase();
    final now = DateTime(2026, 12, 6, 18);
    for (final c in ['c1', 'c2', 'c3']) {
      await insertConcept(db, c, int.parse(c.substring(1)));
      await insertStepSolverItem(db, '${c}_place', c,
          purpose: ItemPurpose.placement);
    }
    await insertProfile(db);
    await pumpProviderScreen(
      tester,
      testOverrides(db, clock: () => now),
      LearningSessionScreen(
        profileId: 'p1',
        plan: SessionPlan(
          mode: SessionMode.placement,
          itemIds: const ['c1_place', 'c2_place', 'c3_place'],
        ),
      ),
    );
    expect(find.text('Par où commencer ? 1/3'), findsOneWidget);
    expect(find.byKey(const Key('assessment_badge')), findsOneWidget);
    expect(find.byKey(const Key('ss_hint')), findsNothing);
    expect(find.byKey(const Key('assessment_skip')), findsNothing);

    Future<void> failAndSkip() async {
      await tapKey(tester, 'ss_op_add');
      await typeNumber(tester, '5');
      await tapKey(tester, 'ss_apply');
      await tester.pumpAndSettle();
      await tapKey(tester, 'assessment_skip');
      await tester.pumpAndSettle();
    }

    await failAndSkip();
    expect(find.text('Par où commencer ? 2/3'), findsOneWidget);
    await failAndSkip();
    // Deux échecs consécutifs : le positionnement s'arrête.
    expect(find.byKey(const Key('session_done')), findsOneWidget);
    expect(await db.select(db.reviewStates).get(), isEmpty);
    final items = {
      for (final a in await db.select(db.attemptEvents).get()) a.itemId,
    };
    expect(items, {'c1_place', 'c2_place'});

    await unmountScreen(tester);
    await tester.runAsync(db.close);
  });
}
