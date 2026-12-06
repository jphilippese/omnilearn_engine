import 'dart:convert';

import 'package:flutter/material.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:omnilearn_engine/core/database/app_database.dart';
import 'package:omnilearn_engine/features/profiles/data/profile_repository.dart';
import 'package:omnilearn_engine/features/profiles/domain/profile_draft.dart';
import 'package:omnilearn_engine/features/profiles/presentation/learner_home_screen.dart';
import 'package:omnilearn_engine/features/session/app_session.dart';
import 'package:omnilearn_engine/features/session/data/learning_repository.dart';
import 'package:omnilearn_engine/features/session/domain/session_plan.dart';
import 'package:omnilearn_engine/features/session/presentation/learning_session_screen.dart';
import 'package:omnilearn_engine/features/tutor/domain/tutor_guide.dart';

import '../../helpers/app_harness.dart';
import '../../helpers/content_fixtures.dart';
import '../../helpers/screen_harness.dart';
import '../../helpers/test_database.dart';
import '../../helpers/widget_helpers.dart';

void main() {
  late AppDatabase db;
  final now = DateTime(2026, 12, 6, 18);

  setUp(() async {
    db = openTestDatabase();
    await insertConcept(db, 'c_eq', 1);
    await insertStepSolverItem(db, 'eq_001', 'c_eq');
    await db.into(db.misconceptions).insert(
          MisconceptionsCompanion.insert(
            misconceptionId: 'MC_INVERSE_OPERATION',
            descriptionI18nJson: jsonEncode({
              'en': 'Repeats the operation instead of undoing it.',
              'fr': "Refait l'opération au lieu de l'annuler.",
            }),
            learnerHintI18nJson: jsonEncode({
              'en': ['What is done to x?', 'Which undoes it?', 'Use − 5.'],
              'fr': ['Que subit x ?', "Qu'est-ce qui l'annule ?", '− 5.'],
            }),
            tutorQuestionI18nJson: jsonEncode({
              'en': 'If you add 5 twice, are you back where you started?',
              'fr': 'Si tu ajoutes 5 deux fois, reviens-tu au départ ?',
            }),
          ),
        );
  });

  tearDown(() async => db.close());

  group('liens de tutorat', () {
    test('seuls des apprenants plus jeunes peuvent être guidés', () async {
      final repo = ProfileRepository(db, () => now);
      final child = await insertProfile(db, id: 'child');
      await insertProfile(
        db,
        id: 'early',
        role: LearnerRole.early,
        ageBand: AgeBand.early3to5,
        dailyLimitMinutes: 10,
      );
      await insertProfile(db, id: 'peer', ageBand: AgeBand.high15to18);

      final tutor = await repo.save(
        ProfileDraft.initial(ageBand: AgeBand.high15to18).copyWith(
          displayName: 'Sarah',
          role: LearnerRole.tutor,
          tutoredProfileIds: ['peer', child, 'early', 'ghost'],
        ),
      );
      final row = (await repo.findById(tutor))!;
      expect(ProfileRepository.decodeIds(row.tutoredProfileIdsJson), [child]);
      expect(
        [for (final p in await repo.tutoredProfiles(tutor)) p.profileId],
        [child],
      );
      // Un apprenant ordinaire n'a personne à guider.
      expect(await repo.tutoredProfiles(child), isEmpty);
    });
  });

  test('attendu du tuteur : réponse finale et geste de l\'étape', () async {
    final item = (await LearningRepository(db, () => now).loadItem('eq_001'))!;
    final first = TutorExpectation.of(item, 0, DecimalSeparator.comma);
    expect(first.answer, 'x = 5');
    expect(first.currentStep, '− 5 → 15');
    expect(
      TutorExpectation.of(item, 1, DecimalSeparator.comma).currentStep,
      '÷ 3 → 5',
    );
  });

  testWidgets('séance accompagnée : écrite sur l\'enfant, panneau tuteur',
      (tester) async {
    await insertProfile(db, id: 'child', name: 'Noé', locale: AppLocale.fr);
    await insertProfile(
      db,
      id: 'tutor',
      name: 'Sarah',
      role: LearnerRole.tutor,
      ageBand: AgeBand.high15to18,
      locale: AppLocale.en,
      tutoredProfileIds: ['child'],
    );
    await pumpProviderScreen(
      tester,
      [
        ...testOverrides(db, clock: () => now),
        activeProfileIdProvider.overrideWith((ref) => 'tutor'),
      ],
      LearningSessionScreen(
        profileId: 'child',
        tutorProfileId: 'tutor',
        plan: SessionPlan(
          mode: SessionMode.practice,
          itemIds: const ['eq_001'],
        ),
      ),
      locale: const Locale('en'),
    );

    // Consigne dans la langue de l'enfant, bandeau et panneau du tuteur
    // dans la sienne.
    expect(find.text('Résous 3x + 5 = 20.'), findsOneWidget);
    expect(find.text('Tutored session: Noé works, you guide.'), findsOneWidget);
    await tapKey(tester, 'tutor_panel_toggle');
    await tester.pumpAndSettle();
    expect(find.text('Expected answer: x = 5'), findsOneWidget);
    expect(find.text('Expected move: − 5 → 15'), findsOneWidget);
    expect(find.byKey(const Key('tutor_no_error')), findsOneWidget);

    // L'enfant refait l'opération au lieu de l'annuler.
    await tapKey(tester, 'ss_op_add');
    await typeNumber(tester, '5');
    await tapKey(tester, 'ss_apply');
    await tester.pumpAndSettle();
    expect(
      find.text('Ask: If you add 5 twice, are you back where you started?'),
      findsOneWidget,
    );
    expect(find.byKey(const Key('tutor_hint_3')), findsOneWidget);

    final attempt = await db.select(db.attemptEvents).getSingle();
    expect(attempt.profileId, 'child');
    expect(attempt.isTutoredSession, isTrue);
    expect(attempt.detectedMisconceptionId, 'MC_INVERSE_OPERATION');
    // Pas d'instantané : la reprise personnelle de l'enfant reste intacte.
    expect(await db.select(db.activeSessionSnapshots).get(), isEmpty);
    // Le temps compte sur la limite de l'enfant, pas sur celle du tuteur.
    final repo = LearningRepository(db, () => now);
    expect(
      await repo.screenTimeToday('child'),
      Duration(milliseconds: attempt.durationMs),
    );
    expect(
      await db.select(db.attemptEvents).get(),
      everyElement(
        isA<AttemptEventRow>().having((a) => a.profileId, 'profil', 'child'),
      ),
    );

    await unmountScreen(tester);
  });

  testWidgets('accueil du tuteur : section « Guider » vers le parcours',
      (tester) async {
    await insertProfile(db, id: 'child', name: 'Noé');
    await insertProfile(
      db,
      id: 'tutor',
      name: 'Sarah',
      role: LearnerRole.tutor,
      ageBand: AgeBand.high15to18,
      tutoredProfileIds: ['child'],
    );
    await pumpProviderScreen(
      tester,
      [
        ...testOverrides(db, clock: () => now),
        activeProfileIdProvider.overrideWith((ref) => 'tutor'),
      ],
      const LearnerHomeScreen(profileId: 'tutor'),
    );
    expect(find.text('Guider Noé'), findsOneWidget);
    await tapKey(tester, 'tutee_child');
    await tester.pumpAndSettle();
    await tapKey(tester, 'tutor_concept_c_eq');
    await tester.pumpAndSettle();
    expect(find.byKey(const Key('tutor_banner')), findsOneWidget);
    await unmountScreen(tester);
  });
}
