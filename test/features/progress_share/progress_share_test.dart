import 'dart:convert';
import 'dart:io';

import 'package:drift/drift.dart' hide isNull, isNotNull;
import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:omnilearn_engine/core/database/app_database.dart';
import 'package:omnilearn_engine/features/assessment/data/assessment_repository.dart';
import 'package:omnilearn_engine/features/backup/data/backup_service.dart';
import 'package:omnilearn_engine/features/backup/data/omni_backup_codec.dart';
import 'package:omnilearn_engine/features/classroom/data/classroom_repository.dart';
import 'package:omnilearn_engine/features/family_club/data/family_club_repository.dart';
import 'package:omnilearn_engine/features/profiles/data/profile_repository.dart';
import 'package:omnilearn_engine/features/profiles/presentation/learner_home_screen.dart';
import 'package:omnilearn_engine/features/progress/data/progress_repository.dart';
import 'package:omnilearn_engine/features/progress_share/data/progress_share_service.dart';
import 'package:omnilearn_engine/features/progress_share/domain/progress_summary.dart';
import 'package:omnilearn_engine/features/progress_share/presentation/import_progress_screen.dart';
import 'package:omnilearn_engine/features/session/app_session.dart';
import 'package:omnilearn_engine/features/session/data/learning_repository.dart';

import '../../helpers/app_harness.dart';
import '../../helpers/content_fixtures.dart';
import '../../helpers/screen_harness.dart';
import '../../helpers/test_database.dart';

const codec = OmniBackupCodec(iterations: 1000, useIsolate: false);
final now = DateTime(2026, 12, 9, 10);

ProgressShareService serviceFor(AppDatabase db, DateTime Function() clock) {
  final learning = LearningRepository(db, clock);
  final assessments = AssessmentRepository(db, learning, clock);
  final profiles = ProfileRepository(db, clock);
  final progress = ProgressRepository(db, learning, assessments, clock);
  final club = FamilyClubRepository(db, assessments, clock);
  return ProgressShareService(
    db,
    codec,
    profiles,
    learning,
    progress,
    club,
    ClassroomRepository(db, profiles, learning, progress, club),
    clock,
  );
}

/// Contenu commun aux deux appareils (celui de l'élève et celui du tuteur).
Future<void> seedContent(AppDatabase db) async {
  await insertConcept(db, 'c_eq', 1);
  await insertConcept(db, 'c_eq2', 2);
  await insertStepSolverItem(db, 'eq_1', 'c_eq');
  await insertStepSolverItem(db, 'eq_2', 'c_eq2');
  await db.into(db.misconceptions).insert(
        MisconceptionsCompanion.insert(
          misconceptionId: 'MC_INVERSE_OPERATION',
          descriptionI18nJson: jsonEncode({
            'en': 'Uses the same operation',
            'fr': 'Refait la même opération',
          }),
          learnerHintI18nJson: '{}',
          tutorQuestionI18nJson: '{}',
        ),
      );
}

/// Appareil de l'élève : Inès (collège) avec un peu de progression.
Future<void> seedStudent(AppDatabase db) async {
  await seedContent(db);
  await insertProfile(db, id: 'ines', name: 'Inès');
  await db.customStatement(
    'UPDATE learner_profiles SET interests_json = \'["space"]\', '
    'goals_text = \'secret\', assigned_concept_ids_json = \'["c_eq2"]\' '
    'WHERE profile_id = \'ines\'',
  );
  await db.into(db.reviewStates).insert(
        ReviewStatesCompanion.insert(
          profileId: 'ines',
          conceptId: 'c_eq',
          proceduralMasteryPct: const Value(90),
          conceptualMasteryPct: const Value(85),
        ),
      );
  for (final (i, mc) in ['MC_INVERSE_OPERATION', null].indexed) {
    await db.into(db.attemptEvents).insert(
          AttemptEventsCompanion.insert(
            eventId: 'e$i',
            profileId: 'ines',
            itemId: 'eq_1',
            stepId: 's1',
            submittedBlocksJson: '{"op":"add","operand":"5"}',
            isCorrect: mc == null,
            detectedMisconceptionId: Value(mc),
            durationMs: 1000,
            recordedAt: DateTime(2026, 12, 8, 9, i).millisecondsSinceEpoch,
          ),
        );
  }
}

/// Appareil du tuteur.
Future<void> seedTutor(AppDatabase db) async {
  await seedContent(db);
  await insertProfile(
    db,
    id: 'awa',
    name: 'Awa',
    role: LearnerRole.tutor,
    ageBand: AgeBand.adult,
  );
}

void main() {
  late AppDatabase student;
  late AppDatabase tutor;

  setUp(() async {
    student = openTestDatabase();
    tutor = openTestDatabase();
    await seedStudent(student);
    await seedTutor(tutor);
  });

  tearDown(() async {
    await student.close();
    await tutor.close();
  });

  group('résumé .omniprogress', () {
    test('contenu léger : indicateurs seulement, rien de sensible', () async {
      final summary = await serviceFor(student, () => now).buildSummary('ines');
      expect(summary.displayName, 'Inès');
      expect(summary.ageBand, AgeBand.middle11to14);
      expect(summary.concepts.single.conceptId, 'c_eq');
      expect(summary.concepts.single.masteryPct, 85);
      expect(summary.currentConceptId, 'c_eq2');
      expect(summary.globalMasteryPct, 42.5);
      expect(summary.streakDays, 1);
      expect(summary.lastSessionAt, DateTime(2026, 12, 8, 9, 1));
      expect(summary.assignments.single.conceptId, 'c_eq2');
      expect(summary.assignmentsDone, 0);
      expect(
        summary.misconceptions.single.misconceptionId,
        'MC_INVERSE_OPERATION',
      );

      final text = jsonEncode(summary.toJson());
      for (final forbidden in [
        'secret',
        'space',
        'submitted',
        '"op"',
        'pin',
        'locale',
        'eq_1',
      ]) {
        expect(text, isNot(contains(forbidden)), reason: forbidden);
      }
    });

    test('chiffré par le code ; mauvais code ou fichier .omni refusés',
        () async {
      final service = serviceFor(student, () => now);
      final bytes = await service.exportBytes('ines', '4821');
      expect(utf8.decode(bytes, allowMalformed: true), isNot(contains('Inès')));
      final decoded = await service.decode(bytes, '4821');
      expect(decoded.learnerKey, 'ines');
      await expectLater(
        service.decode(bytes, '0000'),
        throwsA(isA<OmniBackupAuthException>()),
      );
      // Une sauvegarde .omni n'est pas un résumé de progression.
      final backup =
          await BackupService(student, codec, () => now).exportBytes('4821');
      await expectLater(
        service.decode(backup, '4821'),
        throwsA(isA<ProgressSummaryFormatException>()),
      );
      // Ni les tuteurs ni les profils Éveil n'exportent de résumé.
      await insertProfile(
        student,
        id: 'lou',
        name: 'Lou',
        role: LearnerRole.early,
        ageBand: AgeBand.early3to5,
        dailyLimitMinutes: 10,
      );
      await expectLater(service.buildSummary('lou'), throwsArgumentError);
    });

    test('validation stricte d\'un résumé reçu', () async {
      final json =
          (await serviceFor(student, () => now).buildSummary('ines')).toJson();
      Map<String, Object?> tweak(void Function(Map<String, Object?>) f) {
        final copy = jsonDecode(jsonEncode(json)) as Map<String, Object?>;
        f(copy);
        return copy;
      }

      final bad = [
        tweak((j) => j['format'] = 'omnilearn-backup'),
        tweak((j) => j['version'] = 99),
        tweak((j) => j['globalMasteryPct'] = 140),
        tweak((j) => (j['learner']! as Map)['displayName'] = ''),
        tweak((j) => (j['learner']! as Map)['displayName'] = 'x' * 31),
        tweak((j) => (j['learner']! as Map)['ageBand'] = 'BABY'),
        tweak(
          (j) => j['assignments'] = [
            for (var i = 0; i < 4; i++) {'id': 'c$i', 'pct': 10},
          ],
        ),
        tweak((j) => j['misconceptions'] = [
              {'id': 'MC', 'count': -1}
            ]),
        tweak((j) => j['concepts'] = [
              {'id': 'a' * 65, 'pct': 10}
            ]),
        tweak((j) => j['streakDays'] = '3'),
      ];
      for (final b in bad) {
        expect(
          () => ProgressSummary.fromJson(b),
          throwsA(isA<ProgressSummaryFormatException>()),
          reason: jsonEncode(b),
        );
      }
      expect(ProgressSummary.fromJson(json).displayName, 'Inès');
    });

    test('import : ajouté, mis à jour, plus ancien ignoré', () async {
      final share = serviceFor(student, () => now);
      final older = await share.exportBytes('ines', '4821');
      final newer =
          await serviceFor(student, () => now.add(const Duration(days: 1)))
              .exportBytes('ines', '4821');

      final classroom = serviceFor(tutor, () => now);
      expect((await classroom.importBytes('awa', older, '4821')).$1,
          ProgressImportOutcome.added);
      expect((await classroom.importBytes('awa', newer, '4821')).$1,
          ProgressImportOutcome.updated);
      expect((await classroom.importBytes('awa', older, '4821')).$1,
          ProgressImportOutcome.outdated);
      final rows = await tutor.select(tutor.classProgressImports).get();
      expect(rows, hasLength(1));
      expect(rows.single.exportedAt,
          now.add(const Duration(days: 1)).millisecondsSinceEpoch);

      final remote = await classroom.remoteLearners('awa', AppLocale.fr);
      expect(remote.single.currentConceptName, 'c_eq2');
      expect(
          remote.single.misconceptions.single, ('Refait la même opération', 1));

      // Seul un tuteur importe ; supprimer le tuteur supprime ses imports.
      await insertProfile(tutor, id: 'kid', name: 'Kid');
      await expectLater(
        classroom.importBytes('kid', newer, '4821'),
        throwsArgumentError,
      );
      await ProfileRepository(tutor, () => now).delete('awa');
      expect(await tutor.select(tutor.classProgressImports).get(), isEmpty);
    });

    test('les résumés importés sont dans la sauvegarde .omni du tuteur',
        () async {
      final bytes =
          await serviceFor(student, () => now).exportBytes('ines', '4821');
      await serviceFor(tutor, () => now).importBytes('awa', bytes, '4821');
      final backup =
          await BackupService(tutor, codec, () => now).exportBytes('1357');
      final restored = openTestDatabase();
      addTearDown(restored.close);
      final report = await BackupService(restored, codec, () => now)
          .importBytes(backup, '1357');
      expect(report.restoredRows['class_progress_imports'], 1);
    });
  });

  group('écrans', () {
    late Directory dir;

    setUp(() async {
      dir = await Directory.systemTemp.createTemp('omni_progress_');
    });

    tearDown(() => dir.delete(recursive: true));

    /// Laisse aboutir les vraies entrées-sorties (fichiers, chiffrement)
    /// sans `pumpAndSettle` : la barre de progression tourne pendant ce
    /// temps.
    Future<void> settleIo(WidgetTester tester) async {
      for (var i = 0; i < 8; i++) {
        await tester.runAsync(
          () => Future<void>.delayed(const Duration(milliseconds: 50)),
        );
        await tester.pump(const Duration(milliseconds: 100));
      }
      await tester.pumpAndSettle();
    }

    Future<void> typeCode(WidgetTester tester, String code) async {
      for (final digit in code.split('')) {
        await tester.tap(find.byKey(Key('pin_key_$digit')));
        await tester.pump();
      }
      await settleIo(tester);
    }

    List<Override> overrides(AppDatabase db) => [
          ...testOverrides(db, clock: () => now),
          omniBackupCodecProvider.overrideWithValue(codec),
          progressDirectoryProvider.overrideWith((ref) => dir),
        ];

    testWidgets('l\'élève crée son résumé avec un code saisi deux fois',
        (tester) async {
      await pumpProviderScreen(
        tester,
        [
          ...overrides(student),
          activeProfileIdProvider.overrideWith((ref) => 'ines'),
        ],
        const LearnerHomeScreen(profileId: 'ines'),
      );
      await tester.ensureVisible(find.byKey(const Key('share_progress')));
      await tester.tap(find.byKey(const Key('share_progress')));
      await settleIo(tester);
      expect(
          find.text('Choisis un code de partage à 4 chiffres'), findsOneWidget);
      await typeCode(tester, '4821');
      await typeCode(tester, '1111');
      expect(find.byKey(const Key('share_error')), findsOneWidget);
      await typeCode(tester, '4821');
      await typeCode(tester, '4821');
      await settleIo(tester);
      expect(find.byKey(const Key('share_done')), findsOneWidget);
      final files = await tester.runAsync(
        () => ProgressShareService.listFiles(dir),
      );
      expect(files!.single.path, endsWith('.omniprogress'));
      expect(files.single.path, contains('progres-In_s-'));
      await unmountScreen(tester);
    });

    testWidgets('le tuteur importe le fichier ; carte « Suivi à distance »',
        (tester) async {
      await tester.runAsync(() async {
        final bytes =
            await serviceFor(student, () => now).exportBytes('ines', '4821');
        await File('${dir.path}/progres-Ines.omniprogress').writeAsBytes(bytes);
      });
      await pumpProviderScreen(
        tester,
        overrides(tutor),
        const ImportProgressScreen(tutorId: 'awa'),
      );
      await settleIo(tester);
      await tester
          .tap(find.byKey(const Key('import_progres-Ines.omniprogress')));
      await tester.pumpAndSettle();
      await typeCode(tester, '9999');
      await settleIo(tester);
      expect(find.text('Code incorrect ou fichier abîmé.'), findsOneWidget);

      await tester
          .tap(find.byKey(const Key('import_progres-Ines.omniprogress')));
      await tester.pumpAndSettle();
      await typeCode(tester, '4821');
      await settleIo(tester);
      expect(
          find.text('Progression de Inès ajoutée à ta classe'), findsOneWidget);
      await unmountScreen(tester);

      await pumpProviderScreen(
        tester,
        [
          ...overrides(tutor),
          activeProfileIdProvider.overrideWith((ref) => 'awa'),
        ],
        const LearnerHomeScreen(profileId: 'awa'),
      );
      expect(find.byKey(const Key('remote_ines')), findsOneWidget);
      expect(find.text('Maîtrise globale : 43 %'), findsOneWidget);
      expect(find.text('Devoirs terminés : 0 / 1'), findsOneWidget);
      expect(
        find.text('Erreurs fréquentes : Refait la même opération (×1)'),
        findsOneWidget,
      );
      await tester.ensureVisible(find.byKey(const Key('remote_remove_ines')));
      await tester.tap(find.byKey(const Key('remote_remove_ines')));
      await tester.pumpAndSettle();
      expect(find.byKey(const Key('remote_ines')), findsNothing);
      await unmountScreen(tester);
    });

    testWidgets('pas de partage pour un tuteur ni pour un profil Éveil',
        (tester) async {
      await pumpProviderScreen(
        tester,
        [
          ...overrides(tutor),
          activeProfileIdProvider.overrideWith((ref) => 'awa'),
        ],
        const LearnerHomeScreen(profileId: 'awa'),
      );
      expect(find.byKey(const Key('share_progress')), findsNothing);
      await unmountScreen(tester);

      await tester.runAsync(
        () => insertProfile(
          tutor,
          id: 'lou',
          name: 'Lou',
          role: LearnerRole.early,
          ageBand: AgeBand.early3to5,
          dailyLimitMinutes: 10,
        ),
      );
      await pumpProviderScreen(
        tester,
        [
          ...overrides(tutor),
          activeProfileIdProvider.overrideWith((ref) => 'lou'),
        ],
        const LearnerHomeScreen(profileId: 'lou'),
      );
      expect(find.byKey(const Key('early_count')), findsOneWidget);
      expect(find.byKey(const Key('share_progress')), findsNothing);
      await unmountScreen(tester);
    });
  });
}
