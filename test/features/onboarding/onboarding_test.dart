import 'dart:io';

import 'package:drift/drift.dart' hide isNull, isNotNull;
import 'package:drift/native.dart';
import 'package:flutter/material.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:omnilearn_engine/core/database/app_database.dart';
import 'package:omnilearn_engine/features/backup/data/backup_service.dart';
import 'package:omnilearn_engine/features/backup/data/omni_backup_codec.dart';
import 'package:omnilearn_engine/features/parent/data/parent_settings_repository.dart';
import 'package:omnilearn_engine/features/session/data/learning_repository.dart';

import '../../helpers/app_harness.dart';
import '../../helpers/content_fixtures.dart';
import '../../helpers/test_database.dart';

void main() {
  late AppDatabase db;

  setUp(() => db = openTestDatabase());

  Future<void> tapKey(WidgetTester tester, String key) async {
    await tester.ensureVisible(find.byKey(Key(key)));
    await tester.pumpAndSettle();
    await tester.tap(find.byKey(Key(key)));
    await tester.pumpAndSettle();
  }

  Future<void> quickSetup(
    WidgetTester tester, {
    required String mode,
    required String name,
    required AgeBand band,
    String? localeLabel,
  }) async {
    await tapKey(tester, mode);
    await tester.enterText(find.byKey(const Key('setup_name')), name);
    await tapKey(tester, 'setup_age_${band.code}');
    if (localeLabel != null) {
      await tester.tap(
        find.descendant(
          of: find.byKey(const Key('setup_locale')),
          matching: find.text(localeLabel),
        ),
      );
      await tester.pumpAndSettle();
    }
    await tapKey(tester, 'setup_start');
  }

  group('Apprenant autonome', () {
    testWidgets('profil créé sans PIN, accueil ouvert dans sa langue',
        (tester) async {
      await pumpOmniLearn(tester, db);
      await quickSetup(
        tester,
        mode: 'mode_solo',
        name: 'Maya',
        band: AgeBand.adult,
        localeLabel: 'English',
      );
      expect(find.text('Hello Maya!'), findsOneWidget);

      final profile = await db.select(db.learnerProfiles).getSingle();
      expect(profile.role, LearnerRole.learner);
      expect(profile.ageBand, AgeBand.adult);
      expect(profile.learningLocale, AppLocale.en);
      expect(profile.dailyLimitMinutes, 60);
      expect(await db.select(db.parentSettings).get(), isEmpty);
      expect(
        (await db.select(db.appSettings).getSingle()).usageMode,
        UsageMode.solo,
      );

      // Retour : sélection des profils, dans la langue de Maya, avec
      // « Réglages » au lieu de l'espace parent et sans Club Famille.
      await tapKey(tester, 'back_to_profiles');
      expect(find.text('Who is learning today?'), findsOneWidget);
      expect(find.text('Settings'), findsOneWidget);
      expect(find.byKey(const Key('family_club')), findsNothing);
      await disposeOmniLearn(tester, db);
    });

    testWidgets('13–14 ans = tranche Collège ; nom vide refusé',
        (tester) async {
      await pumpOmniLearn(tester, db);
      await tapKey(tester, 'mode_solo');
      expect(find.text('13–14 ans'), findsOneWidget);
      expect(find.byKey(const Key('setup_age_PRIMARY_6_10')), findsNothing);
      await tapKey(tester, 'setup_start');
      expect(
        find.text('Saisis un prénom ou un pseudo (30 caractères max).'),
        findsOneWidget,
      );
      expect(await db.select(db.learnerProfiles).get(), isEmpty);
      expect(await db.select(db.appSettings).get(), isEmpty);

      await tester.enterText(find.byKey(const Key('setup_name')), 'Inès');
      await tapKey(tester, 'setup_age_MIDDLE_11_14');
      await tapKey(tester, 'setup_start');
      expect(
        (await db.select(db.learnerProfiles).getSingle()).ageBand,
        AgeBand.middle11to14,
      );
      await disposeOmniLearn(tester, db);
    });

    testWidgets('Réglages sans PIN, puis PIN ajouté plus tard', (tester) async {
      await pumpOmniLearn(tester, db);
      await quickSetup(
        tester,
        mode: 'mode_solo',
        name: 'Maya',
        band: AgeBand.high15to18,
      );
      await tapKey(tester, 'back_to_profiles');

      // Aucun PIN : les Réglages s'ouvrent directement.
      await tapKey(tester, 'open_parent_area');
      expect(find.byKey(const Key('pin_protect_card')), findsOneWidget);
      expect(find.byKey(const Key('parent_locale')), findsNothing);
      await tapKey(tester, 'add_pin');
      await enterPin(tester, '4321');
      await enterPin(tester, '4321');
      expect(find.byKey(const Key('pin_protect_done')), findsOneWidget);
      expect(await db.select(db.parentSettings).get(), hasLength(1));

      await tapKey(tester, 'lock_parent');
      await tapKey(tester, 'open_parent_area');
      expect(find.text('Saisis le code PIN parent'), findsOneWidget);
      await disposeOmniLearn(tester, db);
    });

    testWidgets('passer en Mode Famille exige de créer un PIN', (tester) async {
      await pumpOmniLearn(tester, db);
      await quickSetup(
        tester,
        mode: 'mode_solo',
        name: 'Maya',
        band: AgeBand.high15to18,
      );
      await tapKey(tester, 'back_to_profiles');
      await tapKey(tester, 'open_parent_area');
      await tester.tap(
        find.descendant(
          of: find.byKey(const Key('usage_mode')),
          matching: find.text('Famille'),
        ),
      );
      await tester.pumpAndSettle();
      expect(find.text('Crée un code PIN parent à 4 chiffres'), findsOneWidget);
      await enterPin(tester, '1111');
      await enterPin(tester, '1111');
      expect(
        (await db.select(db.appSettings).getSingle()).usageMode,
        UsageMode.family,
      );
      expect(find.text('Espace parent'), findsOneWidget);
      await disposeOmniLearn(tester, db);
    });

    test('tranche Université/Adulte : tout le fil est visible', () async {
      for (final (id, order, band) in [
        ('c_primary', 1, 'PRIMARY_6_10'),
        ('c_high', 2, 'HIGH_15_18'),
      ]) {
        await db.into(db.concepts).insert(
              ConceptsCompanion.insert(
                conceptId: id,
                sequenceOrder: order,
                gradeBand: band,
                nameI18nJson: '{"en":"$id","fr":"$id"}',
              ),
            );
      }
      await insertStepSolverItem(db, 'i_primary', 'c_primary');
      await insertStepSolverItem(db, 'i_high', 'c_high');
      final repo = LearningRepository(db, DateTime.now);
      final adult = await repo.conceptPath('x', AgeBand.adult);
      expect(adult.map((c) => c.conceptId), ['c_primary', 'c_high']);
      final middle = await repo.conceptPath('x', AgeBand.middle11to14);
      expect(middle.map((c) => c.conceptId), ['c_primary']);
      await db.close();
    });
  });

  group('Tuteur / Salle de classe', () {
    testWidgets('profil tuteur créé sans PIN', (tester) async {
      await pumpOmniLearn(tester, db);
      await tapKey(tester, 'mode_classroom');
      // Un tuteur de classe a au moins 15 ans.
      expect(find.byKey(const Key('setup_age_MIDDLE_11_14')), findsNothing);
      await tester.enterText(find.byKey(const Key('setup_name')), 'M. Diallo');
      await tapKey(tester, 'setup_start');
      expect(find.text('Bonjour M. Diallo !'), findsOneWidget);

      final tutor = await db.select(db.learnerProfiles).getSingle();
      expect(tutor.role, LearnerRole.tutor);
      expect(tutor.ageBand, AgeBand.adult);
      expect(
        (await db.select(db.appSettings).getSingle()).usageMode,
        UsageMode.classroom,
      );
      expect(await db.select(db.parentSettings).get(), isEmpty);
      await disposeOmniLearn(tester, db);
    });

    testWidgets('PIN facultatif : il protège le profil tuteur', (tester) async {
      await insertProfile(
        db,
        id: 'tutor',
        name: 'Awa',
        role: LearnerRole.tutor,
        ageBand: AgeBand.adult,
      );
      await insertProfile(db, id: 'kid', name: 'Noé');
      await db.into(db.appSettings).insert(
            AppSettingsCompanion.insert(
              id: const Value(1),
              usageMode: UsageMode.classroom,
              createdAt: 0,
            ),
          );
      await ParentSettingsRepository(db, testPinHasher, DateTime.now)
          .setPin('2468', parentLocale: AppLocale.fr);
      await pumpOmniLearn(tester, db);

      // L'apprenti entre librement ; le tuteur doit saisir le PIN.
      await tapKey(tester, 'profile_kid');
      expect(find.text('Bonjour Noé !'), findsOneWidget);
      await tapKey(tester, 'back_to_profiles');

      await tapKey(tester, 'profile_tutor');
      expect(find.text('Saisis le code PIN pour ouvrir la classe'),
          findsOneWidget);
      await enterPin(tester, '0000');
      expect(find.byKey(const Key('pin_dialog_error')), findsOneWidget);
      await enterPin(tester, '2468');
      expect(find.text('Bonjour Awa !'), findsOneWidget);
      await disposeOmniLearn(tester, db);
    });
  });

  group('Schéma v4', () {
    test('migration v3 → v4 : données conservées, Mode Famille, ADULT',
        () async {
      final dir = await Directory.systemTemp.createTemp('omni_mig4_');
      addTearDown(() => dir.delete(recursive: true));
      final file = File('${dir.path}/v3.db');

      var db = AppDatabase(
        NativeDatabase(
          file,
          setup: (raw) => raw.execute('PRAGMA foreign_keys = ON'),
        ),
      );
      await insertConcept(db, 'c_eq', 1);
      await insertStepSolverItem(db, 'eq_1', 'c_eq');
      await insertProfile(db, id: 'lea', name: 'Léa');
      await insertProfile(db, id: 'tom', name: 'Tom');
      await db.into(db.reviewStates).insert(
            ReviewStatesCompanion.insert(
              profileId: 'lea',
              conceptId: 'c_eq',
              proceduralMasteryPct: const Value(55),
            ),
          );
      await db.into(db.attemptEvents).insert(
            AttemptEventsCompanion.insert(
              eventId: 'e1',
              profileId: 'lea',
              itemId: 'eq_1',
              stepId: 's1',
              submittedBlocksJson: '{}',
              isCorrect: true,
              durationMs: 1000,
              recordedAt: 0,
            ),
          );
      await db.into(db.kudos).insert(
            KudosCompanion.insert(
              kudosId: 'k1',
              fromProfileId: 'tom',
              toProfileId: 'lea',
              message: KudosMessage.wellDone,
              sentAt: 0,
            ),
          );
      await downgradeToV3(db);
      // Au schéma 3, la tranche ADULT est refusée par la contrainte CHECK.
      await expectLater(
        db.customStatement(
          "UPDATE learner_profiles SET age_band = 'ADULT' WHERE profile_id = 'tom'",
        ),
        throwsA(anything),
      );
      await db.close();

      db = AppDatabase(
        NativeDatabase(
          file,
          setup: (raw) => raw.execute('PRAGMA foreign_keys = ON'),
        ),
      );
      addTearDown(db.close);
      final profiles = await db.select(db.learnerProfiles).get();
      expect(profiles.map((p) => p.profileId), unorderedEquals(['lea', 'tom']));
      expect(profiles.first.assignedConceptIdsJson, '[]');
      expect(profiles.first.weeklyClassGoal, isNull);
      // Aucune suppression en cascade pendant la reconstruction.
      expect(await db.select(db.reviewStates).get(), hasLength(1));
      expect(await db.select(db.attemptEvents).get(), hasLength(1));
      expect(await db.select(db.kudos).get(), hasLength(1));
      expect(
        (await db.select(db.appSettings).getSingle()).usageMode,
        UsageMode.family,
      );
      await (db.update(db.learnerProfiles)
            ..where((p) => p.profileId.equals('tom')))
          .write(const LearnerProfilesCompanion(ageBand: Value(AgeBand.adult)));
      // Les clés étrangères sont de nouveau actives.
      await db.customStatement(
          "DELETE FROM learner_profiles WHERE profile_id = 'lea'");
      expect(await db.select(db.attemptEvents).get(), isEmpty);
      // La migration enchaîne jusqu'au schéma courant (v5 depuis TA.1a).
      final version = await db.customSelect('PRAGMA user_version').getSingle();
      expect(version.data.values.single, db.schemaVersion);
    });

    test('migration d\'une base vide : premier lancement conservé', () async {
      final dir = await Directory.systemTemp.createTemp('omni_mig4e_');
      addTearDown(() => dir.delete(recursive: true));
      final file = File('${dir.path}/v3.db');
      var db = AppDatabase(NativeDatabase(file));
      await downgradeToV3(db);
      await db.close();
      db = AppDatabase(NativeDatabase(file));
      addTearDown(db.close);
      expect(await db.select(db.appSettings).get(), isEmpty);
    });

    test('sauvegarde .omni : mode conservé ; schéma 3 toujours restaurable',
        () async {
      const codec = OmniBackupCodec(iterations: 1000, useIsolate: false);
      DateTime now() => DateTime(2026, 12, 6);
      final target = openTestDatabase();
      addTearDown(target.close);
      addTearDown(db.close);
      await insertProfile(
        db,
        id: 'awa',
        name: 'Awa',
        role: LearnerRole.tutor,
        ageBand: AgeBand.adult,
      );
      await db.into(db.appSettings).insert(
            AppSettingsCompanion.insert(
              id: const Value(1),
              usageMode: UsageMode.classroom,
              createdAt: 0,
            ),
          );
      final bytes = await BackupService(db, codec, now).exportBytes('1357');
      final report =
          await BackupService(target, codec, now).importBytes(bytes, '1357');
      expect(report.profileCount, 1);
      expect(
        (await target.select(target.learnerProfiles).getSingle()).ageBand,
        AgeBand.adult,
      );
      expect(
        (await target.select(target.appSettings).getSingle()).usageMode,
        UsageMode.classroom,
      );

      // Sauvegarde au schéma 3 : ni mode ni colonnes de classe.
      final payload = await codec.decrypt(bytes, '1357');
      final tables = payload['tables']! as Map<String, Object?>;
      final rows = (tables['learner_profiles']! as List)
          .cast<Map<String, Object?>>()
          .map(
            (r) => {
              ...r,
              'age_band': 'HIGH_15_18',
            }
              ..remove('assigned_concept_ids_json')
              ..remove('weekly_class_goal'),
          )
          .toList();
      final v3 = await codec.encrypt({
        ...payload,
        'schemaVersion': 3,
        'appSettings': null,
        'tables': {...tables, 'learner_profiles': rows}
          ..remove('class_progress_imports'),
      }, '1357');
      final fresh = openTestDatabase();
      addTearDown(fresh.close);
      final again =
          await BackupService(fresh, codec, now).importBytes(v3, '1357');
      expect(again.profileCount, 1);
      expect(await fresh.select(fresh.appSettings).get(), isEmpty);
    });
  });
}
