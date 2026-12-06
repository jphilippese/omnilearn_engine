import 'dart:convert';

import 'package:drift/drift.dart' hide isNull, isNotNull;
import 'package:flutter/material.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:omnilearn_engine/core/database/app_database.dart';
import 'package:omnilearn_engine/features/assessment/data/assessment_repository.dart';
import 'package:omnilearn_engine/features/classroom/data/classroom_repository.dart';
import 'package:omnilearn_engine/features/family_club/data/family_club_repository.dart';
import 'package:omnilearn_engine/features/profiles/data/profile_repository.dart';
import 'package:omnilearn_engine/features/profiles/presentation/learner_home_screen.dart';
import 'package:omnilearn_engine/features/progress/data/progress_repository.dart';
import 'package:omnilearn_engine/features/session/app_session.dart';
import 'package:omnilearn_engine/features/session/data/learning_repository.dart';

import '../../helpers/app_harness.dart';
import '../../helpers/content_fixtures.dart';
import '../../helpers/screen_harness.dart';
import '../../helpers/test_database.dart';

/// Mercredi 9 déc. 2026, 10 h.
final now = DateTime(2026, 12, 9, 10);

Future<void> insertBandConcept(
  AppDatabase db,
  String id,
  int order,
  AgeBand band,
) async {
  await db.into(db.concepts).insert(
        ConceptsCompanion.insert(
          conceptId: id,
          sequenceOrder: order,
          gradeBand: band.code,
          nameI18nJson: jsonEncode({'en': 'EN $id', 'fr': 'FR $id'}),
        ),
      );
  await insertStepSolverItem(db, 'i_$id', id);
}

Future<void> attempt(
  AppDatabase db,
  String profileId,
  DateTime at, {
  String itemId = 'i_c_prim',
  bool correct = true,
  String? misconception,
}) =>
    db.into(db.attemptEvents).insert(
          AttemptEventsCompanion.insert(
            eventId: '${profileId}_${at.millisecondsSinceEpoch}_$itemId'
                '_${misconception ?? ''}',
            profileId: profileId,
            itemId: itemId,
            stepId: 's2',
            submittedBlocksJson: '{}',
            isCorrect: correct,
            detectedMisconceptionId: Value(misconception),
            durationMs: 1000,
            recordedAt: at.millisecondsSinceEpoch,
          ),
        );

Future<void> mastery(AppDatabase db, String profileId, String id, double pct) =>
    db.into(db.reviewStates).insert(
          ReviewStatesCompanion.insert(
            profileId: profileId,
            conceptId: id,
            proceduralMasteryPct: Value(pct),
            conceptualMasteryPct: Value(pct),
          ),
        );

void main() {
  late AppDatabase db;
  late ClassroomRepository repo;

  setUp(() async {
    db = openTestDatabase();
    DateTime clock() => now;
    final learning = LearningRepository(db, clock);
    final assessments = AssessmentRepository(db, learning, clock);
    repo = ClassroomRepository(
      db,
      ProfileRepository(db, clock),
      learning,
      ProgressRepository(db, learning, assessments, clock),
      FamilyClubRepository(db, assessments, clock),
    );
    await insertBandConcept(db, 'c_prim', 1, AgeBand.primary6to10);
    await insertBandConcept(db, 'c_prim2', 2, AgeBand.primary6to10);
    await insertBandConcept(db, 'c_mid', 3, AgeBand.middle11to14);
    await insertBandConcept(db, 'c_high', 4, AgeBand.high15to18);
    await insertProfile(db,
        id: 'lea', name: 'Léa', ageBand: AgeBand.primary6to10);
    await insertProfile(db, id: 'tom', name: 'Tom');
    await insertProfile(
      db,
      id: 'bebe',
      name: 'Bébé',
      role: LearnerRole.early,
      ageBand: AgeBand.early3to5,
      dailyLimitMinutes: 10,
    );
    await insertProfile(db, id: 'other', name: 'Zoé');
    await insertProfile(
      db,
      id: 'awa',
      name: 'Awa',
      role: LearnerRole.tutor,
      ageBand: AgeBand.adult,
      tutoredProfileIds: ['lea', 'tom', 'bebe'],
    );
  });

  tearDown(() => db.close());

  group('tableau « Ma Classe »', () {
    test('niveau, maîtrise, série, dernière séance, 2 erreurs fréquentes',
        () async {
      await mastery(db, 'lea', 'c_prim', 90);
      await mastery(db, 'lea', 'c_prim2', 30);
      // Série de 3 jours (lundi → mercredi), dernière séance aujourd'hui.
      for (final d in [7, 8, 9]) {
        await attempt(db, 'lea', DateTime(2026, 12, d, 9));
      }
      for (var i = 0; i < 3; i++) {
        await attempt(db, 'lea', DateTime(2026, 12, 8, 9, i),
            correct: false, misconception: 'MC_A');
      }
      for (var i = 0; i < 2; i++) {
        await attempt(db, 'lea', DateTime(2026, 12, 8, 10, i),
            correct: false, misconception: 'MC_B');
      }
      await attempt(db, 'lea', DateTime(2026, 12, 8, 11),
          correct: false, misconception: 'MC_C');
      await attempt(db, 'tom', DateTime(2026, 12, 4, 9));

      final board = await repo.board('awa', AppLocale.fr);
      // L'Éveil n'est jamais dans la classe.
      expect(board.apprentices.map((a) => a.profile.profileId), ['lea', 'tom']);
      final lea = board.apprentices.first;
      expect(lea.currentConcept!.conceptId, 'c_prim2');
      expect(lea.globalMasteryPct, 60);
      expect(lea.streakDays, 3);
      expect(lea.lastSessionAt, DateTime(2026, 12, 9, 9));
      expect(lea.misconceptions.map((m) => (m.misconceptionId, m.count)), [
        ('MC_A', 3),
        ('MC_B', 2),
      ]);
      final tom = board.apprentices.last;
      expect(tom.path.map((c) => c.conceptId), ['c_prim', 'c_prim2', 'c_mid']);
      expect(tom.streakDays, 0);
      // Objectif par défaut : 5 × 2 apprentis. Une activité réussie cette
      // semaine : un item compte une fois par profil (Léa), Tom a joué
      // avant lundi.
      expect(board.challenge.goal, 10);
      expect(board.challenge.progress, 1);

      await repo.setWeeklyClassGoal('awa', 20);
      expect((await repo.board('awa', AppLocale.fr)).challenge.goal, 20);
      expect(() => repo.setWeeklyClassGoal('awa', 1000), throwsArgumentError);
    });

    test('devoirs : 3 max, dans le fil de l\'apprenti, apprenti lié', () async {
      await repo.setAssignments('awa', 'lea', ['c_prim2', 'c_prim']);
      var lea = (await repo.board('awa', AppLocale.fr)).apprentices.first;
      expect(lea.assignments.map((a) => a.conceptId), ['c_prim2', 'c_prim']);

      final rejected = throwsA(isA<ClassroomRejected>());
      expect(
        () => repo.setAssignments(
          'awa',
          'tom',
          ['c_prim', 'c_prim2', 'c_mid', 'c_high'],
        ),
        rejected,
      );
      // Concept du lycée hors du fil d'un collégien.
      expect(() => repo.setAssignments('awa', 'tom', ['c_high']), rejected);
      // Apprenti non lié, profil Éveil.
      expect(() => repo.setAssignments('awa', 'other', ['c_prim']), rejected);
      expect(() => repo.setAssignments('awa', 'bebe', ['c_prim']), rejected);

      // Toute la classe : chacun reçoit les concepts de son propre fil.
      expect(await repo.assignToClass('awa', ['c_mid', 'c_prim']), 2);
      final board = await repo.board('awa', AppLocale.fr);
      lea = board.apprentices.first;
      expect(lea.assignments.map((a) => a.conceptId), ['c_prim']);
      expect(
        board.apprentices.last.assignments.map((a) => a.conceptId),
        ['c_mid', 'c_prim'],
      );
      expect(await repo.assignToClass('awa', ['c_high']), 0);

      // Devoir terminé à 80 % de maîtrise.
      await mastery(db, 'lea', 'c_prim', 85);
      lea = (await repo.board('awa', AppLocale.fr)).apprentices.first;
      expect(lea.assignments.single.done, isTrue);
    });

    test('kudos du tuteur : catalogue, apprentis liés uniquement', () async {
      await repo.sendKudos('awa', 'lea', KudosMessage.proudOfYou);
      final k = await db.select(db.kudos).getSingle();
      expect((k.fromProfileId, k.toProfileId), ('awa', 'lea'));
      expect(k.message, KudosMessage.proudOfYou);
      final rejected = throwsA(isA<ClassroomRejected>());
      expect(
        () => repo.sendKudos('awa', 'bebe', KudosMessage.wellDone),
        rejected,
      );
      expect(
        () => repo.sendKudos('awa', 'other', KudosMessage.wellDone),
        rejected,
      );
    });

    test('lier un apprenti : plus jeune que le tuteur, jamais Éveil', () async {
      final profiles = ProfileRepository(db, () => now);
      expect(await profiles.linkTutee('awa', 'other'), isTrue);
      expect(await profiles.linkTutee('awa', 'other'), isTrue);
      expect(await profiles.linkTutee('lea', 'tom'), isFalse);
      await insertProfile(
        db,
        id: 'sam',
        name: 'Sam',
        role: LearnerRole.tutor,
        ageBand: AgeBand.high15to18,
      );
      await insertProfile(db, id: 'max', name: 'Max', ageBand: AgeBand.adult);
      expect(await profiles.linkTutee('sam', 'max'), isFalse);
      final awa = await profiles.findById('awa');
      expect(
        ProfileRepository.decodeIds(awa!.tutoredProfileIdsJson),
        ['lea', 'tom', 'bebe', 'other'],
      );
    });
  });

  group('écrans', () {
    Future<void> tapKey(WidgetTester tester, String key) async {
      await tester.ensureVisible(find.byKey(Key(key)));
      await tester.pumpAndSettle();
      await tester.tap(find.byKey(Key(key)));
      await tester.pumpAndSettle();
    }

    Future<void> pumpHome(WidgetTester tester, String id) => pumpProviderScreen(
          tester,
          [
            ...testOverrides(db, clock: () => now),
            activeProfileIdProvider.overrideWith((ref) => id),
          ],
          LearnerHomeScreen(profileId: id),
        );

    testWidgets('accueil du tuteur : cartes, objectif, kudos', (tester) async {
      await mastery(db, 'lea', 'c_prim', 50);
      await attempt(db, 'lea', DateTime(2026, 12, 8, 9),
          correct: false, misconception: 'MC_A');
      await pumpHome(tester, 'awa');

      expect(find.byKey(const Key('my_class')), findsOneWidget);
      expect(
        find.text('Primaire (6–10 ans) · En cours : FR c_prim'),
        findsOneWidget,
      );
      expect(find.text('Maîtrise globale : 25 %'), findsOneWidget);
      expect(find.text('Série : 1 jour'), findsOneWidget);
      expect(find.text('Dernière séance : hier'), findsOneWidget);
      expect(find.text('Erreurs fréquentes : MC_A (×1)'), findsOneWidget);
      expect(find.text('Aucune séance pour l\'instant'), findsOneWidget);
      expect(find.byKey(const Key('apprentice_bebe')), findsNothing);
      // Mode Famille : le tuteur n'ajoute pas lui-même d'apprentis.
      expect(find.byKey(const Key('add_apprentice')), findsNothing);

      expect(find.text('0 / 10 activités réussies ensemble'), findsOneWidget);
      await tapKey(tester, 'class_goal_more');
      expect(find.text('0 / 15 activités réussies ensemble'), findsOneWidget);
      expect(
        (await ProfileRepository(db, () => now).findById('awa'))!
            .weeklyClassGoal,
        15,
      );

      await tapKey(tester, 'class_kudos_tom');
      await tapKey(tester, 'class_kudos_KEEP_GOING');
      final k = await db.select(db.kudos).getSingle();
      expect((k.toProfileId, k.message), ('tom', KudosMessage.keepGoing));
      await unmountScreen(tester);
    });

    testWidgets('devoir attribué → épinglé en tête de « Mon parcours »',
        (tester) async {
      await pumpHome(tester, 'awa');
      await tapKey(tester, 'assign_lea');
      // Les concepts du collège ne sont pas proposés à une élève du primaire.
      expect(find.byKey(const Key('assign_concept_c_mid')), findsNothing);
      await tapKey(tester, 'assign_concept_c_prim2');
      expect(find.text('1 / 3 choisis'), findsOneWidget);
      await tapKey(tester, 'assign_save');
      expect(
        find.byKey(const Key('apprentice_assigned_lea_c_prim2')),
        findsOneWidget,
      );
      await unmountScreen(tester);

      await pumpHome(tester, 'lea');
      expect(find.byKey(const Key('assigned_section')), findsOneWidget);
      expect(find.text('À travailler (de ton tuteur)'), findsOneWidget);
      final pinned = tester.getTopLeft(
        find.byKey(const Key('assigned_concept_c_prim2')),
      );
      final path = tester.getTopLeft(find.byKey(const Key('concept_c_prim')));
      expect(pinned.dy, lessThan(path.dy));
      await unmountScreen(tester);
    });

    testWidgets('toute la classe : 3 concepts au plus', (tester) async {
      await insertProfile(db,
          id: 'ines', name: 'Inès', ageBand: AgeBand.high15to18);
      await ProfileRepository(db, () => now).linkTutee('awa', 'ines');
      await pumpHome(tester, 'awa');
      await tapKey(tester, 'assign_class');
      for (final id in ['c_prim', 'c_prim2', 'c_mid']) {
        await tapKey(tester, 'assign_concept_$id');
      }
      // Union des fils de la classe (c_high vient d'Inès), grisé une fois
      // 3 concepts choisis.
      final fourth = tester.widget<CheckboxListTile>(
        find.byKey(const Key('assign_concept_c_high')),
      );
      expect(fourth.onChanged, isNull);
      await tapKey(tester, 'assign_save');
      final profiles = ProfileRepository(db, () => now);
      final tom = await profiles.findById('tom');
      expect(
        jsonDecode(tom!.assignedConceptIdsJson),
        ['c_prim', 'c_prim2', 'c_mid'],
      );
      // Léa (primaire) ne reçoit que les concepts de son fil.
      final lea = await profiles.findById('lea');
      expect(jsonDecode(lea!.assignedConceptIdsJson), ['c_prim', 'c_prim2']);
      await unmountScreen(tester);
    });

    testWidgets('Mode Classe : le tuteur ajoute un apprenti lié',
        (tester) async {
      await db.into(db.appSettings).insert(
            AppSettingsCompanion.insert(
              id: const Value(1),
              usageMode: UsageMode.classroom,
              createdAt: 0,
            ),
          );
      await pumpHome(tester, 'awa');
      await tapKey(tester, 'add_apprentice');
      expect(find.byKey(const Key('age_EARLY_3_5')), findsNothing);
      expect(find.byKey(const Key('age_ADULT')), findsNothing);
      expect(find.byKey(const Key('role')), findsNothing);
      await tester.enterText(find.byKey(const Key('display_name')), 'Ana');
      await tapKey(tester, 'age_HIGH_15_18');
      await tapKey(tester, 'save_profile');
      final ana = (await db.select(db.learnerProfiles).get())
          .singleWhere((p) => p.displayName == 'Ana');
      expect(ana.role, LearnerRole.learner);
      expect(find.byKey(Key('apprentice_${ana.profileId}')), findsOneWidget);
      await unmountScreen(tester);
    });
  });
}
