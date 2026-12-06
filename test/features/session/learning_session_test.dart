import 'package:flutter/material.dart';
import 'package:flutter_localizations/flutter_localizations.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:omnilearn_engine/core/database/app_database.dart';
import 'package:omnilearn_engine/core/l10n/l10n.dart';
import 'package:omnilearn_engine/features/profiles/presentation/learner_home_screen.dart';
import 'package:omnilearn_engine/features/session/data/learning_repository.dart';
import 'package:omnilearn_engine/features/session/domain/session_plan.dart';
import 'package:omnilearn_engine/features/session/presentation/learning_session_screen.dart';

import '../../helpers/app_harness.dart';
import '../../helpers/content_fixtures.dart';
import '../../helpers/test_database.dart';
import '../../helpers/widget_helpers.dart';

void main() {
  late AppDatabase db;
  late DateTime now;

  setUp(() async {
    db = openTestDatabase();
    now = DateTime(2026, 12, 6, 18);
    await insertConcept(db, 'c_eq', 1);
    await insertStepSolverItem(db, 'eq_001', 'c_eq');
    await insertStepSolverItem(db, 'eq_002', 'c_eq');
  });

  LearningRepository repo() => LearningRepository(db, () => now);

  Future<void> pumpScreen(WidgetTester tester, Widget home) async {
    tester.view.physicalSize = const Size(1080, 2600);
    tester.view.devicePixelRatio = 2.5;
    addTearDown(tester.view.reset);
    await tester.pumpWidget(
      ProviderScope(
        overrides: testOverrides(db, clock: () => now),
        child: MaterialApp(
          locale: const Locale('fr'),
          supportedLocales: AppLocalizations.supportedLocales,
          localizationsDelegates: const [
            AppLocalizations.delegate,
            GlobalMaterialLocalizations.delegate,
            GlobalWidgetsLocalizations.delegate,
            GlobalCupertinoLocalizations.delegate,
          ],
          home: home,
        ),
      ),
    );
    await tester.pumpAndSettle();
  }

  Future<void> closeApp(WidgetTester tester) async {
    await tester.pumpWidget(const SizedBox.shrink());
    await tester.pump(const Duration(seconds: 1));
  }

  Future<void> solveOperationStep(WidgetTester tester) async {
    await tapKey(tester, 'ss_op_sub');
    await typeNumber(tester, '5');
    await tapKey(tester, 'ss_apply');
    await tester.pumpAndSettle();
  }

  Future<void> solveRemaining(WidgetTester tester) async {
    await typeNumber(tester, '15');
    await tapKey(tester, 'ss_check');
    await tapKey(tester, 'ss_op_div');
    await typeNumber(tester, '3');
    await tapKey(tester, 'ss_apply');
    await typeNumber(tester, '5');
    await tapKey(tester, 'ss_check');
    await tester.pumpAndSettle();
  }

  final practice = SessionPlan(
    mode: SessionMode.practice,
    itemIds: const ['eq_001', 'eq_002'],
  );

  testWidgets('sauvegarde à chaque action validée puis reprise après fermeture',
      (tester) async {
    await insertProfile(db);
    await pumpScreen(
      tester,
      LearningSessionScreen(profileId: 'p1', plan: practice),
    );
    expect(find.text('Résous 3x + 5 = 20.'), findsOneWidget);
    expect(find.text('Activité 1/2'), findsOneWidget);
    await solveOperationStep(tester);

    // L'application est fermée en pleine étape.
    await closeApp(tester);
    final snapshot = await repo().loadSnapshot('p1');
    expect(snapshot, isNotNull);
    expect(snapshot!.itemId, 'eq_001');
    expect(snapshot.templateState?['phase'], 'result');
    final attempts = await db.select(db.attemptEvents).get();
    expect(attempts.single.stepId, 's1');
    expect(attempts.single.isCorrect, isTrue);

    // Réouverture : l'accueil propose la reprise, qui restaure l'étape.
    await pumpScreen(tester, const LearnerHomeScreen(profileId: 'p1'));
    expect(find.text('Encore 15 minutes aujourd\'hui'), findsOneWidget);
    final watch = Stopwatch()..start();
    await tapKey(tester, 'resume_session');
    await tester.pumpAndSettle();
    watch.stop();
    expect(watch.elapsed, lessThan(const Duration(seconds: 2)));
    expect(find.byKey(const Key('ss_result_block')), findsOneWidget);
    expect(find.text('Étape 1 sur 2'), findsOneWidget);

    await solveRemaining(tester);
    expect(find.text('Résolu : x = 5'), findsOneWidget);
    final review = await db.select(db.reviewStates).getSingle();
    expect(review.conceptId, 'c_eq');
    expect(review.fsrsReps, 1);

    await tapKey(tester, 'session_next');
    await tester.pumpAndSettle();
    expect(find.text('Activité 2/2'), findsOneWidget);
    expect((await repo().loadSnapshot('p1'))?.itemId, 'eq_002');

    await solveOperationStep(tester);
    await solveRemaining(tester);
    await tapKey(tester, 'session_next');
    await tester.pumpAndSettle();
    expect(find.byKey(const Key('session_done')), findsOneWidget);
    expect(await repo().loadSnapshot('p1'), isNull);

    await closeApp(tester);
    await tester.runAsync(db.close);
  });

  testWidgets('limite quotidienne : arrêt en cours de séance, état conservé',
      (tester) async {
    await insertProfile(db, dailyLimitMinutes: 1);
    // 30 s déjà utilisées aujourd'hui.
    await repo().recordAttempt(
      profileId: 'p1',
      itemId: 'eq_002',
      stepId: 's1',
      submitted: const {},
      isCorrect: true,
      durationMs: 30000,
    );
    await pumpScreen(
      tester,
      LearningSessionScreen(profileId: 'p1', plan: practice),
    );
    await solveOperationStep(tester);
    expect(find.byKey(const Key('session_time_up')), findsNothing);

    await tester.pump(const Duration(seconds: 31));
    await tester.pumpAndSettle();
    expect(find.byKey(const Key('session_time_up')), findsOneWidget);
    expect(find.byKey(const Key('ss_apply')), findsNothing);
    expect(
        (await repo().loadSnapshot('p1'))?.templateState?['phase'], 'result');

    await closeApp(tester);
    await tester.runAsync(db.close);
  });

  testWidgets('limite atteinte : accueil verrouillé jusqu\'au lendemain',
      (tester) async {
    await insertProfile(db, dailyLimitMinutes: 1);
    await repo().recordAttempt(
      profileId: 'p1',
      itemId: 'eq_002',
      stepId: 's1',
      submitted: const {},
      isCorrect: true,
      durationMs: 61000,
    );
    await pumpScreen(tester, const LearnerHomeScreen(profileId: 'p1'));
    expect(find.byKey(const Key('home_time_up')), findsOneWidget);
    expect(find.byKey(const Key('resume_session')), findsNothing);

    await closeApp(tester);
    await tester.runAsync(db.close);
  });

  testWidgets('révisions express à l\'ouverture : 60 s par item',
      (tester) async {
    await insertProfile(db);
    await repo().applyOutcome(
      profileId: 'p1',
      conceptId: 'c_eq',
      outcome: ItemOutcome()..completed = true,
    );
    now = now.add(const Duration(days: 5));

    await pumpScreen(tester, const LearnerHomeScreen(profileId: 'p1'));
    expect(find.text('Échauffement : 1 révision express'), findsOneWidget);
    await tapKey(tester, 'start_warm_up');
    await tester.pumpAndSettle();
    expect(find.text('Échauffement 1/1'), findsOneWidget);
    expect(find.byKey(const Key('warm_up_timer')), findsOneWidget);

    await tester.pump(const Duration(seconds: 61));
    await tester.pumpAndSettle();
    expect(find.byKey(const Key('warm_up_expired')), findsOneWidget);
    final review = await db.select(db.reviewStates).getSingle();
    expect(review.fsrsLapses, 1, reason: 'non terminé à temps → again');

    await tapKey(tester, 'session_next');
    await tester.pumpAndSettle();
    expect(find.byKey(const Key('session_done')), findsOneWidget);

    await closeApp(tester);
    await tester.runAsync(db.close);
  });

  testWidgets('profil Éveil : aucune donnée enregistrée', (tester) async {
    await insertProfile(
      db,
      role: LearnerRole.early,
      ageBand: AgeBand.early3to5,
      dailyLimitMinutes: 10,
    );
    await pumpScreen(
      tester,
      LearningSessionScreen(profileId: 'p1', plan: practice),
    );
    await solveOperationStep(tester);
    await solveRemaining(tester);
    await closeApp(tester);
    expect(await db.select(db.attemptEvents).get(), isEmpty);
    expect(await db.select(db.activeSessionSnapshots).get(), isEmpty);
    expect(await db.select(db.reviewStates).get(), isEmpty);
    await tester.runAsync(db.close);
  });
}
