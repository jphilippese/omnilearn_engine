import 'dart:convert';

import 'package:drift/drift.dart' hide isNull, isNotNull;
import 'package:flutter/material.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:omnilearn_engine/core/database/app_database.dart';
import 'package:omnilearn_engine/features/assessment/data/assessment_repository.dart';
import 'package:omnilearn_engine/features/progress/data/progress_repository.dart';
import 'package:omnilearn_engine/features/progress/presentation/progress_screen.dart';
import 'package:omnilearn_engine/features/session/data/learning_repository.dart';
import 'package:omnilearn_engine/features/session/domain/session_plan.dart';

import '../../helpers/app_harness.dart';
import '../../helpers/content_fixtures.dart';
import '../../helpers/screen_harness.dart';
import '../../helpers/test_database.dart';

void main() {
  late AppDatabase db;
  late DateTime now;
  late LearningRepository learning;
  late ProgressRepository progress;

  setUp(() async {
    db = openTestDatabase();
    now = DateTime(2026, 12, 6, 18);
    learning = LearningRepository(db, () => now);
    progress = ProgressRepository(
      db,
      learning,
      AssessmentRepository(db, learning, () => now),
      () => now,
    );
    await insertConcept(db, 'c_eq', 1);
    await insertStepSolverItem(db, 'eq_001', 'c_eq');
    await insertStepSolverItem(db, 'eq_pre', 'c_eq',
        purpose: ItemPurpose.preTest);
    await insertStepSolverItem(db, 'eq_post', 'c_eq',
        purpose: ItemPurpose.postTest);
    for (final (id, remedy) in [
      ('MC_INVERSE_OPERATION', 'c_eq'),
      ('MC_ONE_SIDE_ONLY', null),
    ]) {
      await db.into(db.misconceptions).insert(
            MisconceptionsCompanion.insert(
              misconceptionId: id,
              descriptionI18nJson: jsonEncode({'en': '$id en', 'fr': '$id fr'}),
              learnerHintI18nJson: '{}',
              tutorQuestionI18nJson: jsonEncode({'en': '?', 'fr': '?'}),
              remediationConceptId: Value(remedy),
            ),
          );
    }
    await insertProfile(db, dailyLimitMinutes: 20);
  });

  Future<void> attempt(
    String item, {
    bool ok = true,
    String? mc,
    int minutes = 1,
    bool tutored = false,
  }) =>
      learning.recordAttempt(
        profileId: 'p1',
        itemId: item,
        stepId: 's1',
        submitted: const {},
        isCorrect: ok,
        misconceptionId: mc,
        durationMs: minutes * 60000,
        isTutoredSession: tutored,
      );

  Future<void> seedHistory() async {
    final today = now;
    // Il y a 8 jours : hors de la fenêtre de 7 jours.
    now = today.subtract(const Duration(days: 8));
    await attempt('eq_001', minutes: 30);
    // Il y a 2 jours : pré-test échoué, erreurs types.
    now = today.subtract(const Duration(days: 2));
    await attempt('eq_pre', ok: false, mc: 'MC_INVERSE_OPERATION', minutes: 3);
    await attempt('eq_001', ok: false, mc: 'MC_INVERSE_OPERATION', minutes: 2);
    await attempt('eq_001', ok: false, mc: 'MC_ONE_SIDE_ONLY', minutes: 1);
    await attempt('eq_001', minutes: 2, tutored: true);
    // Aujourd'hui : post-test réussi.
    now = today;
    await attempt('eq_post', minutes: 4);
    await learning.applyOutcome(
      profileId: 'p1',
      conceptId: 'c_eq',
      outcome: ItemOutcome()..completed = true,
    );
  }

  test('bilan : 7 jours, erreurs fréquentes, tests et tutorat', () async {
    await seedHistory();
    final profile = (await db.select(db.learnerProfiles).get()).single;
    final r = await progress.report(profile, AppLocale.fr);

    expect(r.days, hasLength(7));
    expect(r.days.first.day, DateTime(2026, 11, 30));
    expect(r.days.last.day, DateTime(2026, 12, 6));
    expect(r.days[4].duration, const Duration(minutes: 8));
    expect(r.days.last.duration, const Duration(minutes: 4));
    expect(r.weekTotal, const Duration(minutes: 12));

    expect(r.misconceptions.map((m) => m.misconceptionId),
        ['MC_INVERSE_OPERATION', 'MC_ONE_SIDE_ONLY']);
    expect(r.misconceptions.first.count, 2);
    expect(r.misconceptions.first.description, 'MC_INVERSE_OPERATION fr');
    expect(r.misconceptions.first.remediationConceptName, 'c_eq');
    expect(r.misconceptions.last.remediationConceptName, isNull);

    final a = r.assessments['c_eq']!;
    expect(a.prePct, 0);
    expect(a.postPct, 100);
    expect(a.gainPts, 100);

    expect(r.tutoredReceived, 1);
    expect(r.tutoredReceivedTime, const Duration(minutes: 2));
    expect(r.concepts.single.proceduralMasteryPct, 40);
    expect(r.isEmpty, isFalse);
  });

  testWidgets('écran parent : graphique, erreurs, tests, maîtrise',
      (tester) async {
    await tester.runAsync(seedHistory);
    final profile =
        (await tester.runAsync(() => db.select(db.learnerProfiles).get()))!
            .single;
    await pumpProviderScreen(
      tester,
      testOverrides(db, clock: () => now),
      ProgressScreen(profile: profile),
    );
    expect(find.textContaining('Progression de Noé'), findsOneWidget);
    expect(find.text('Temps d\'écran des 7 derniers jours : 12 min'),
        findsOneWidget);
    expect(find.byKey(const Key('progress_chart')), findsOneWidget);
    expect(
        find.text('Séances accompagnées : 1 réponse, 2 min'), findsOneWidget);
    expect(find.text('MC_INVERSE_OPERATION fr'), findsOneWidget);
    expect(find.text('À revoir : c_eq'), findsOneWidget);
    expect(find.text('2 fois'), findsOneWidget);
    expect(
        find.text('Avant 0 % · Après 100 % · Gain +100 pts'), findsOneWidget);
    await tester.scrollUntilVisible(
      find.byKey(const Key('progress_concept_c_eq')),
      200,
    );
    expect(find.text('Procédurale 40 % · Conceptuelle 40 %'), findsOneWidget);
    await unmountScreen(tester);
    await tester.runAsync(db.close);
  });

  testWidgets('profil Éveil : aucune donnée, message dédié', (tester) async {
    await insertProfile(
      db,
      id: 'early',
      name: 'Lou',
      role: LearnerRole.early,
      ageBand: AgeBand.early3to5,
      dailyLimitMinutes: 10,
    );
    final profile = (await (db.select(db.learnerProfiles)
          ..where((p) => p.profileId.equals('early')))
        .getSingle());
    await pumpProviderScreen(
      tester,
      testOverrides(db, clock: () => now),
      ProgressScreen(profile: profile),
    );
    expect(find.byKey(const Key('progress_early')), findsOneWidget);
    await unmountScreen(tester);
    await tester.runAsync(db.close);
  });
}
