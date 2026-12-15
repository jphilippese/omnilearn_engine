import 'dart:io';

import 'package:drift/drift.dart' show Value;
import 'package:omnilearn_engine/core/config/feature_flags.dart';
import 'package:omnilearn_engine/features/profiles/presentation/learner_home_screen.dart';
import 'package:flutter/material.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:omnilearn_engine/core/content/seed/seed_bundle.dart';
import 'package:omnilearn_engine/core/content/seed/seed_importer.dart';
import 'package:omnilearn_engine/core/database/app_database.dart';
import 'package:omnilearn_engine/features/mock_test/data/mock_test_repository.dart';
import 'package:omnilearn_engine/features/mock_test/domain/mock_test.dart';
import 'package:omnilearn_engine/features/mock_test/presentation/mock_test_hub_screen.dart';
import 'package:omnilearn_engine/features/numeric_response/domain/numeric_engine.dart';
import 'package:omnilearn_engine/features/session/data/learning_repository.dart';
import 'package:omnilearn_engine/features/session/domain/learning_item.dart';

import '../../helpers/app_harness.dart';
import '../../helpers/content_fixtures.dart';
import '../../helpers/screen_harness.dart';
import '../../helpers/test_database.dart';

/// TA.2 — tests blancs : score dérivé des tentatives, mention d'estimation.
void main() {
  group('MockTestScore', () {
    MockQuestionOutcome o(
      String concept, {
      bool answered = true,
      bool correct = false,
      String? mc,
    }) =>
        MockQuestionOutcome(
          itemId: 'i_$concept',
          conceptId: concept,
          answered: answered,
          correct: correct,
          misconceptionId: mc,
        );

    test('score, sans réponse, erreurs fréquentes et concepts à revoir', () {
      final score = MockTestScore.compute([
        o('angles', correct: true),
        o('circles', mc: 'MC_RADIUS_DIAMETER'),
        o('pythagorean', mc: 'MC_PYTHAGORAS_NO_SQUARE'),
        o('circles', mc: 'MC_RADIUS_DIAMETER'),
        o('angles', answered: false),
      ]);
      expect(score.correct, 1);
      expect(score.total, 5);
      expect(score.percent, 20);
      expect(score.unanswered, 1);
      expect(score.frequentErrors.map((e) => (e.id, e.count)), [
        ('MC_RADIUS_DIAMETER', 2),
        ('MC_PYTHAGORAS_NO_SQUARE', 1),
      ]);
      // Du plus manqué au moins manqué, puis dans l'ordre du test.
      expect(score.conceptsToReview, ['circles', 'angles', 'pythagorean']);
    });

    test('test parfait ou vide', () {
      final perfect = MockTestScore.compute([o('angles', correct: true)]);
      expect(perfect.percent, 100);
      expect(perfect.conceptsToReview, isEmpty);
      expect(MockTestScore.compute(const []).percent, 0);
    });
  });

  late AppDatabase db;
  setUp(() async {
    db = openTestDatabase();
    await SeedImporter(db).import(
      SeedBundle.parse(
        curriculumJson: File(SeedAssets.curriculum).readAsStringSync(),
        glossaryJson: File(SeedAssets.glossary).readAsStringSync(),
      ),
    );
    await insertProfile(
      db,
      ageBand: AgeBand.high15to18,
      locale: AppLocale.en,
    );
  });
  tearDown(() => db.close());

  MockTestRepository repo({bool allowDraft = true}) {
    final learning =
        LearningRepository(db, DateTime.now, allowDraftContent: allowDraft);
    return MockTestRepository(db, learning, DateTime.now);
  }

  /// Indice du bon choix (A–D) de chaque question d'une forme.
  Future<List<int>> correctChoices(List<String> itemIds) async {
    final learning =
        LearningRepository(db, DateTime.now, allowDraftContent: true);
    return [
      for (final id in itemIds)
        switch ((await learning.loadItem(id))!.task) {
          NumericItemTask(:final task) =>
            NumericEngine.choices(task).indexOf(task.answer),
          _ => throw StateError(id),
        },
    ];
  }

  group('MockTestRepository', () {
    test('2 formes complètes par sous-test ; rien en release non relue',
        () async {
      final forms = await repo().availableForms();
      expect(
        forms.map((f) => '${f.subtest.code}-${f.form}'),
        ['AR-A', 'AR-B', 'MK-A', 'MK-B'],
      );
      expect(forms.every((f) => f.itemIds.length == 15), isTrue);
      expect(forms.first.itemIds.first, 'asvab_mock_a_ar_01');
      expect(await repo(allowDraft: false).availableForms(), isEmpty);
    });

    test('passage : première réponse seule, résultat dérivé des tentatives',
        () async {
      final r = repo();
      final form = (await r.availableForms()).first;
      final runId =
          await r.start(profileId: 'p1', form: form, mode: MockTestMode.timed);
      var run = await r.run(runId);
      expect(run.timeLimitMs, const Duration(minutes: 55).inMilliseconds);

      final learning =
          LearningRepository(db, DateTime.now, allowDraftContent: true);
      final first = (await learning.loadItem(form.itemIds.first))!;
      final task = (first.task as NumericItemTask).task;
      // Distracteur « reste ignoré » (26 camions au lieu de 27).
      final wrong = NumericEngine.choices(task)
          .indexWhere((v) => v != task.answer && v.toString() == '26');
      final attempt = NumericEngine.submitChoice(
        task,
        NumericEngine.selectChoice(const NumericState(), wrong),
      ).attempt!;
      expect(attempt.misconceptionId, 'MC_REMAINDER_IGNORED');
      await r.answer(
        run: run,
        itemId: first.itemId,
        attempt: attempt,
        durationMs: 30000,
      );
      // Seconde réponse ignorée.
      final right = NumericEngine.submitChoice(
        task,
        NumericEngine.selectChoice(
          const NumericState(),
          NumericEngine.choices(task).indexOf(task.answer),
        ),
      ).attempt!;
      await r.answer(
        run: run,
        itemId: first.itemId,
        attempt: right,
        durationMs: 1000,
      );
      final events = await (db.select(db.attemptEvents)
            ..where((a) => a.testRunId.equals(runId)))
          .get();
      expect(events, hasLength(1));
      expect(events.single.isCorrect, isFalse);

      await r.finish(runId);
      run = await r.run(runId);
      expect(run.finishedAt, isNotNull);
      final report = await r.report(runId);
      expect(report.score.correct, 0);
      expect(report.score.total, 15);
      expect(report.score.unanswered, 14);
      expect(report.score.frequentErrors.single.id, 'MC_REMAINDER_IGNORED');
      expect(report.errorTexts['MC_REMAINDER_IGNORED']!['en'], isNotEmpty);
      expect(report.score.conceptsToReview.first, 'ar_multistep');
      expect(report.conceptNames['ar_multistep']!['en'],
          'Multi-step word problems');

      final last = await r.lastScores('p1', await r.availableForms());
      expect(last.keys, [(PracticeSubtest.arithmeticReasoning, 'A')]);
    });
  });

  group('écrans', () {
    Future<void> settle(WidgetTester tester) async {
      for (var i = 0; i < 4; i++) {
        await tester.runAsync(
          () => Future<void>.delayed(const Duration(milliseconds: 5)),
        );
        await tester.pump(const Duration(milliseconds: 50));
      }
    }

    Future<void> tap(WidgetTester tester, String key) async {
      final finder = find.byKey(Key(key));
      // Liste paresseuse : fait défiler jusqu'au widget s'il n'est pas bâti.
      if (finder.evaluate().isEmpty) {
        await tester.scrollUntilVisible(
          finder,
          200,
          scrollable: find.byType(Scrollable).first,
        );
      }
      await tester.ensureVisible(finder);
      await tester.pump();
      await tester.tap(finder);
      await settle(tester);
    }

    Future<void> openHub(WidgetTester tester) async {
      await pumpProviderScreen(
        tester,
        testOverrides(db, deviceLocale: AppLocale.en),
        const MockTestHubScreen(profileId: 'p1'),
        locale: const Locale('en'),
        settle: false,
      );
      await settle(tester);
    }

    testWidgets('chronométré : 15 réponses, score et mention d\'estimation',
        (tester) async {
      final form = (await tester.runAsync(() => repo().availableForms()))!
          .firstWhere((f) => f.subtest == PracticeSubtest.mathematicsKnowledge);
      final right =
          (await tester.runAsync(() => correctChoices(form.itemIds)))!;
      await openHub(tester);
      expect(find.byKey(const Key('mock_disclaimer')), findsOneWidget);
      await tap(tester, 'mock_timed_MK_A');
      expect(find.text('Question 1 of 15'), findsOneWidget);
      expect(find.byKey(const Key('mock_time_left')), findsOneWidget);
      expect(find.byKey(const Key('nr_hint')), findsNothing);

      // 10 bonnes réponses, 5 fausses ; aucune correction affichée.
      for (var i = 0; i < 15; i++) {
        final choice = i < 10 ? right[i] : (right[i] + 1) % 4;
        await tap(tester, 'nr_choice_$choice');
        await tap(tester, 'nr_check');
        expect(find.byKey(const Key('mock_correction')), findsNothing);
      }
      expect(find.byKey(const Key('mock_results')), findsOneWidget);
      expect(
        find.text('Practice score: 10/15 (67%)'),
        findsOneWidget,
      );
      expect(
        find.text(
          'This is a practice estimate, not an official ASVAB or AFQT score.',
        ),
        findsOneWidget,
      );
      expect(find.textContaining('Concepts to review'), findsOneWidget);
      await unmountScreen(tester);
    });

    testWidgets('entraînement : correction après chaque question',
        (tester) async {
      final form =
          (await tester.runAsync(() => repo().availableForms()))!.first;
      final right =
          (await tester.runAsync(() => correctChoices(form.itemIds)))!;
      await openHub(tester);
      await tap(tester, 'mock_practice_AR_A');
      expect(find.byKey(const Key('mock_time_left')), findsNothing);
      await tap(tester, 'nr_choice_${(right[0] + 1) % 4}');
      await tap(tester, 'nr_check');
      expect(find.byKey(const Key('mock_correction')), findsOneWidget);
      expect(find.text('Not quite. The correct answer is:'), findsOneWidget);
      await tap(tester, 'mock_next');
      expect(find.text('Question 2 of 15'), findsOneWidget);
      await tap(tester, 'nr_choice_${right[1]}');
      await tap(tester, 'nr_check');
      expect(find.text('Correct.'), findsOneWidget);
      await unmountScreen(tester);
    });

    testWidgets('temps écoulé : questions restantes manquées', (tester) async {
      await openHub(tester);
      await tap(tester, 'mock_timed_MK_B');
      await tester.pump(const Duration(minutes: 31, seconds: 1));
      await settle(tester);
      expect(find.byKey(const Key('mock_time_up')), findsOneWidget);
      expect(find.text('Unanswered: 15'), findsOneWidget);
      expect(find.text('Practice score: 0/15 (0%)'), findsOneWidget);
      await unmountScreen(tester);
    });

    for (final enabled in [true, false]) {
      testWidgets('accueil : entrée « Practice tests » (interrupteur $enabled)',
          (tester) async {
        FeatureFlags.debugAsvabEnabled = enabled;
        addTearDown(() => FeatureFlags.debugAsvabEnabled = null);
        await tester.runAsync(
          () => db.update(db.learnerProfiles).write(
                const LearnerProfilesCompanion(
                  learningTrack: Value(LearningTrack.asvab),
                ),
              ),
        );
        await pumpProviderScreen(
          tester,
          testOverrides(db, deviceLocale: AppLocale.en),
          const LearnerHomeScreen(profileId: 'p1'),
          locale: const Locale('en'),
          settle: false,
        );
        await settle(tester);
        await tester.pump(const Duration(milliseconds: 500));
        expect(
          find.byKey(const Key('home_mock_tests')),
          enabled ? findsOneWidget : findsNothing,
        );
        if (enabled) {
          await tap(tester, 'home_mock_tests');
          expect(find.byKey(const Key('mock_hub')), findsOneWidget);
        }
        await unmountScreen(tester);
      });
    }

    testWidgets('mode GT (AFCT) : AR seul, aucun nombre GT, score officiel',
        (tester) async {
      FeatureFlags.debugAsvabEnabled = true;
      addTearDown(() => FeatureFlags.debugAsvabEnabled = null);
      await tester.runAsync(
        () => db.update(db.learnerProfiles).write(
              const LearnerProfilesCompanion(
                learningTrack: Value(LearningTrack.afct),
              ),
            ),
      );
      const gtDisclaimer = 'This is a practice estimate, not an official '
          'ASVAB, AFCT, AFQT or GT score.';
      const official = 'Your official GT score comes from your ASVAB or AFCT '
          'results. Ask your Education Center or recruiter.';
      await openHub(tester);
      expect(find.byKey(const Key('gt_card')), findsOneWidget);
      expect(find.byKey(const Key('gt_ar_none')), findsOneWidget);
      expect(find.text(official), findsOneWidget);
      expect(find.text(gtDisclaimer), findsNWidgets(2));
      await tester.scrollUntilVisible(
        find.byKey(const Key('mock_timed_AR_B')),
        200,
        scrollable: find.byType(Scrollable).first,
      );
      await tester.drag(find.byType(Scrollable).first, const Offset(0, -2000));
      await tester.pump();
      expect(find.text('Mathematics Knowledge (MK)'), findsNothing);
      expect(find.byKey(const Key('mock_timed_MK_A')), findsNothing);

      // Un test AR terminé (temps écoulé) : estimation AR, jamais de GT.
      await tap(tester, 'mock_timed_AR_A');
      await tester.pump(const Duration(minutes: 55, seconds: 1));
      await settle(tester);
      expect(find.text(gtDisclaimer), findsOneWidget);
      expect(find.byKey(const Key('gt_official_source')), findsOneWidget);
      await tap(tester, 'mock_back');
      await settle(tester);
      expect(
        find.text('Your AR practice estimate: 0/15 (0%)'),
        findsOneWidget,
      );
      expect(find.byKey(const Key('gt_to_work_on')), findsOneWidget);
      expect(find.textContaining(RegExp(r'GT\s*(score)?\s*[:=≈]\s*\d')),
          findsNothing);
      await unmountScreen(tester);
    });

    testWidgets('quitter en cours : confirmation, test non noté',
        (tester) async {
      await openHub(tester);
      await tap(tester, 'mock_timed_AR_B');
      await tester.pageBack();
      await settle(tester);
      expect(find.text('Leave the test?'), findsOneWidget);
      await tap(tester, 'mock_leave');
      expect(find.byKey(const Key('mock_hub')), findsOneWidget);
      final runs =
          (await tester.runAsync(() => db.select(db.practiceTestRuns).get()))!;
      expect(runs.single.finishedAt, isNull);
      expect(find.byKey(const Key('mock_last_AR_B')), findsNothing);
      await unmountScreen(tester);
    });
  });
}
