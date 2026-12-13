import 'dart:convert';

import 'package:drift/drift.dart' hide isNull, isNotNull;
import 'package:flutter/material.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:omnilearn_engine/core/database/app_database.dart';
import 'package:omnilearn_engine/features/lesson/data/lesson_repository.dart';
import 'package:omnilearn_engine/features/lesson/presentation/concept_lesson_screen.dart';
import 'package:omnilearn_engine/features/profiles/presentation/learner_home_screen.dart';
import 'package:omnilearn_engine/features/session/domain/session_plan.dart';
import 'package:omnilearn_engine/features/session/presentation/learning_session_screen.dart';
import 'package:omnilearn_engine/features/step_solver/presentation/step_solver_view.dart';

import '../../helpers/app_harness.dart';
import '../../helpers/content_fixtures.dart';
import '../../helpers/screen_harness.dart';
import '../../helpers/test_database.dart';
import '../../helpers/widget_helpers.dart';

void main() {
  final now = DateTime(2026, 12, 6, 18);

  Future<AppDatabase> setUpDb() async {
    final db = openTestDatabase();
    await insertConceptWithLesson(db, 'c_eq', 1);
    await insertConcept(db, 'c_plain', 2);
    await insertStepSolverItem(db, 'eq_pre', 'c_eq',
        purpose: ItemPurpose.preTest);
    await insertStepSolverItem(db, 'eq_1', 'c_eq');
    await insertStepSolverItem(db, 'eq_2', 'c_eq');
    await insertStepSolverItem(db, 'plain_1', 'c_plain');
    await insertProfile(db);
    return db;
  }

  Future<void> attempt(AppDatabase db, String itemId) =>
      db.into(db.attemptEvents).insert(
            AttemptEventsCompanion.insert(
              eventId: 'e_$itemId',
              profileId: 'p1',
              itemId: itemId,
              stepId: 's1',
              submittedBlocksJson: '{}',
              isCorrect: true,
              durationMs: 1000,
              recordedAt: now.millisecondsSinceEpoch,
            ),
          );

  group('règle d\'ouverture automatique', () {
    test('nouveau concept : maîtrise < 20 % et aucune pratique', () async {
      final db = await setUpDb();
      addTearDown(db.close);
      final repo = LessonRepository(db, allowDraftContent: true);
      expect(await repo.conceptsWithLesson(), {'c_eq'});
      expect(await repo.shouldAutoOpen('p1', 'c_eq'), isTrue);
      expect(await repo.shouldAutoOpen('p1', 'c_plain'), isFalse,
          reason: 'pas de leçon');

      // Le pré-test ne compte pas : la leçon s'ouvre après lui.
      await attempt(db, 'eq_pre');
      expect(await repo.shouldAutoOpen('p1', 'c_eq'), isTrue);

      // Maîtrise ≥ 20 % (positionnement réussi, par exemple).
      await db.into(db.reviewStates).insert(
            ReviewStatesCompanion.insert(
              profileId: 'p1',
              conceptId: 'c_eq',
              proceduralMasteryPct: const Value(80),
              conceptualMasteryPct: const Value(25),
            ),
          );
      expect(await repo.shouldAutoOpen('p1', 'c_eq'), isFalse);
      await db.update(db.reviewStates).write(
            const ReviewStatesCompanion(conceptualMasteryPct: Value(10)),
          );
      expect(await repo.shouldAutoOpen('p1', 'c_eq'), isTrue,
          reason: 'la plus faible des deux maîtrises compte');

      // Une tentative de pratique : le concept n'est plus nouveau.
      await attempt(db, 'eq_1');
      expect(await repo.shouldAutoOpen('p1', 'c_eq'), isFalse);
    });

    test('release : une leçon en brouillon ne s\'ouvre jamais', () async {
      final db = await setUpDb();
      addTearDown(db.close);
      final release = LessonRepository(db, allowDraftContent: false);
      expect(await release.conceptsWithLesson(), isEmpty);
      expect(await release.shouldAutoOpen('p1', 'c_eq'), isFalse);
      await (db.update(db.concepts)..where((c) => c.conceptId.equals('c_eq')))
          .write(
        const ConceptsCompanion(
          lessonReviewStatus: Value(ReviewStatus.founderChecked),
        ),
      );
      expect(await release.shouldAutoOpen('p1', 'c_eq'), isTrue);
    });
  });

  Future<void> finishLesson(WidgetTester tester) async {
    Future<void> tap(String key) async {
      await tester.ensureVisible(find.byKey(Key(key)));
      await tester.tap(find.byKey(Key(key)));
      await tester.pumpAndSettle();
    }

    await tap('lesson_next');
    for (var i = 0; i < 3; i++) {
      await tap('lesson_reveal_step');
    }
    await tap('lesson_next');
    await tap('lesson_finish');
  }

  testWidgets(
      'séance : pré-test sans leçon, puis leçon avant la 1re pratique, '
      'une seule fois', (tester) async {
    final db = await setUpDb();
    await pumpProviderScreen(
      tester,
      testOverrides(db, clock: () => now),
      LearningSessionScreen(
        profileId: 'p1',
        plan: SessionPlan(
          mode: SessionMode.practice,
          itemIds: const ['eq_pre', 'eq_1', 'eq_2'],
        ),
      ),
    );
    // Pré-test : ni leçon, ni bouton « Revoir la leçon ».
    expect(find.byType(ConceptLessonScreen), findsNothing);
    expect(find.byKey(const Key('assessment_badge')), findsOneWidget);
    expect(find.byKey(const Key('session_review_lesson')), findsNothing);

    await tapKey(tester, 'ss_op_add');
    await typeNumber(tester, '5');
    await tapKey(tester, 'ss_apply');
    await tester.pumpAndSettle();
    await tapKey(tester, 'assessment_skip');
    await tester.pumpAndSettle();

    // Première pratique d'un concept nouveau : la leçon s'ouvre.
    expect(find.byType(ConceptLessonScreen), findsOneWidget);
    expect(find.text('Carte 1 sur 3'), findsOneWidget);
    await finishLesson(tester);
    expect(find.byType(ConceptLessonScreen), findsNothing);
    expect(find.text('Activité 2/3'), findsOneWidget);
    expect(find.byKey(const Key('session_review_lesson')), findsOneWidget);

    // Item suivant de la même séance : pas de réouverture automatique.
    await tapKey(tester, 'ss_op_add');
    await typeNumber(tester, '5');
    await tapKey(tester, 'ss_apply');
    await tester.pumpAndSettle();
    expect(find.byType(ConceptLessonScreen), findsNothing);

    await unmountScreen(tester);
    await tester.runAsync(db.close);
  });

  testWidgets('« Revoir la leçon » : l\'item en cours garde sa progression',
      (tester) async {
    final db = await setUpDb();
    await attempt(db, 'eq_2'); // concept déjà commencé : pas d'ouverture auto
    await pumpProviderScreen(
      tester,
      testOverrides(db, clock: () => now),
      LearningSessionScreen(
        profileId: 'p1',
        plan: SessionPlan(
          mode: SessionMode.practice,
          itemIds: const ['eq_1'],
        ),
      ),
    );
    expect(find.byType(ConceptLessonScreen), findsNothing);

    // Première étape juste : 3x + 5 = 20 → − 5.
    await tapKey(tester, 'ss_op_sub');
    await typeNumber(tester, '5');
    await tapKey(tester, 'ss_apply');
    await tester.pumpAndSettle();
    final view = tester.state(find.byType(StepSolverView));
    Future<String?> snapshot() async => (await tester.runAsync(
          () => db.select(db.activeSessionSnapshots).getSingleOrNull(),
        ))
            ?.serializedStateJson;
    final before = await snapshot();
    final attempts =
        (await tester.runAsync(() => db.select(db.attemptEvents).get()))!
            .length;

    final button = find.byKey(const Key('session_review_lesson'));
    expect(tester.getSize(button).height, greaterThanOrEqualTo(48));
    await tester.tap(button);
    await tester.pumpAndSettle();
    expect(find.byType(ConceptLessonScreen), findsOneWidget);
    await finishLesson(tester);
    // Libellé du bouton final dans la séance.
    expect(find.byType(ConceptLessonScreen), findsNothing);

    expect(tester.state(find.byType(StepSolverView)), same(view));
    expect(await snapshot(), before);
    expect(
      (await tester.runAsync(() => db.select(db.attemptEvents).get()))!.length,
      attempts,
      reason: 'consulter la leçon n\'écrit aucune tentative',
    );
    final state = jsonDecode(before!) as Map<String, Object?>;
    expect((state['plan']! as Map)['itemIds'], ['eq_1']);

    // Retour par la flèche système : la séance reprend aussi.
    await tester.tap(button);
    await tester.pumpAndSettle();
    expect(find.text("Reprendre l'exercice"), findsNothing,
        reason: 'pas encore sur la dernière carte');
    tester.state<NavigatorState>(find.byType(Navigator)).pop();
    await tester.pumpAndSettle();
    expect(tester.state(find.byType(StepSolverView)), same(view));

    await unmountScreen(tester);
    await tester.runAsync(db.close);
  });

  testWidgets('pas de bouton pour un concept sans leçon', (tester) async {
    final db = await setUpDb();
    await pumpProviderScreen(
      tester,
      testOverrides(db, clock: () => now),
      LearningSessionScreen(
        profileId: 'p1',
        plan: SessionPlan(
          mode: SessionMode.practice,
          itemIds: const ['plain_1'],
        ),
      ),
    );
    expect(find.byKey(const Key('session_item')), findsOneWidget);
    expect(find.byKey(const Key('session_review_lesson')), findsNothing);
    await unmountScreen(tester);
    await tester.runAsync(db.close);
  });

  testWidgets('Mon parcours : icône « Leçon » puis « Passer à la pratique »',
      (tester) async {
    final db = await setUpDb();
    await pumpProviderScreen(
      tester,
      testOverrides(db, clock: () => now),
      const LearnerHomeScreen(profileId: 'p1'),
    );
    final lesson = find.byKey(const Key('concept_lesson_c_eq'));
    await tester.scrollUntilVisible(lesson, 200);
    expect(find.byKey(const Key('concept_lesson_c_plain')), findsNothing);
    expect(tester.getSize(lesson).height, greaterThanOrEqualTo(48));
    await tester.tap(lesson);
    await tester.pumpAndSettle();
    expect(find.byType(ConceptLessonScreen), findsOneWidget);
    await finishLesson(tester);
    // La séance du concept démarre (pré-test en tête).
    expect(find.byType(LearningSessionScreen), findsOneWidget);
    expect(find.byKey(const Key('assessment_badge')), findsOneWidget);

    await unmountScreen(tester);
    await tester.runAsync(db.close);
  });
}
