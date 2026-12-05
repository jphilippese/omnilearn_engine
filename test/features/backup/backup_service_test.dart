import 'dart:io';

import 'package:drift/drift.dart' hide isNull, isNotNull;
import 'package:flutter_test/flutter_test.dart';
import 'package:omnilearn_engine/core/database/app_database.dart';
import 'package:omnilearn_engine/features/backup/data/backup_service.dart';
import 'package:omnilearn_engine/features/backup/data/omni_backup_codec.dart';
import 'package:omnilearn_engine/features/parent/data/parent_settings_repository.dart';
import 'package:omnilearn_engine/features/profiles/data/profile_repository.dart';
import 'package:omnilearn_engine/features/profiles/domain/profile_draft.dart';

import '../../helpers/app_harness.dart';
import '../../helpers/test_database.dart';

void main() {
  const codec = OmniBackupCodec(iterations: 1000, useIsolate: false);
  DateTime now() => DateTime(2026, 12, 5, 9);

  Future<void> seedContent(AppDatabase db) async {
    await db.into(db.concepts).insert(
          ConceptsCompanion.insert(
            conceptId: 'fractions',
            sequenceOrder: 1,
            gradeBand: 'PRIMARY',
            nameI18nJson: '{}',
          ),
        );
    await db.into(db.items).insert(
          ItemsCompanion.insert(
            itemId: 'frac_001',
            conceptId: 'fractions',
            template: ItemTemplate.fractionModel,
            itemPurpose: ItemPurpose.practice,
            promptI18nJson: '{}',
            answerJson: '{}',
            licenseType: LicenseType.internalOriginal,
            sourceReference: 'test',
          ),
        );
  }

  late AppDatabase source;
  late AppDatabase target;
  late String profileId;

  setUp(() async {
    source = openTestDatabase();
    target = openTestDatabase();
    await seedContent(source);
    await seedContent(target);
    await ParentSettingsRepository(source, testPinHasher, now)
        .setPin('2468', parentLocale: AppLocale.en);
    profileId = await ProfileRepository(source, now).save(
      ProfileDraft.initial().copyWith(displayName: 'Léa', interests: ['space']),
    );
    await source.into(source.reviewStates).insert(
          ReviewStatesCompanion.insert(
            profileId: profileId,
            conceptId: 'fractions',
            proceduralMasteryPct: const Value(72.5),
            fsrsStability: const Value(3.2),
            nextReviewAt: const Value(1234567),
          ),
        );
    await source.into(source.attemptEvents).insert(
          AttemptEventsCompanion.insert(
            eventId: 'e1',
            profileId: profileId,
            itemId: 'frac_001',
            stepId: 's1',
            submittedBlocksJson: '["1/2"]',
            isCorrect: true,
            durationMs: 4200,
            recordedAt: 99,
          ),
        );
    await source.into(source.activeSessionSnapshots).insert(
          ActiveSessionSnapshotsCompanion.insert(
            profileId: profileId,
            itemId: 'frac_001',
            serializedStateJson: '{"step":1}',
            updatedAt: 100,
          ),
        );
  });

  tearDown(() async {
    await source.close();
    await target.close();
  });

  Future<List<Map<String, Object?>>> dump(AppDatabase db, String table) async =>
      [
        for (final r in await db.customSelect('SELECT * FROM $table').get())
          r.data
      ];

  test('restaure à l\'identique profils, progression et PIN parent', () async {
    final bytes = await BackupService(source, codec, now).exportBytes('2468');
    final report =
        await BackupService(target, codec, now).importBytes(bytes, '2468');

    expect(report.profileCount, 1);
    expect(report.skippedRows, 0);
    for (final table in BackupService.userTables) {
      expect(await dump(target, table), await dump(source, table),
          reason: table);
    }
    final settings = ParentSettingsRepository(target, testPinHasher, now);
    expect(await settings.verifyPin('2468'), isTrue);
    expect((await settings.get())!.parentLocale, AppLocale.en);
  });

  test('la restauration remplace les profils existants', () async {
    await ProfileRepository(target, now)
        .save(ProfileDraft.initial().copyWith(displayName: 'Ancien'));
    final bytes = await BackupService(source, codec, now).exportBytes('2468');
    await BackupService(target, codec, now).importBytes(bytes, '2468');
    final names = (await target.select(target.learnerProfiles).get())
        .map((p) => p.displayName);
    expect(names, ['Léa']);
  });

  test('mauvais PIN : rien n\'est modifié', () async {
    final existing = await ProfileRepository(target, now)
        .save(ProfileDraft.initial().copyWith(displayName: 'Ancien'));
    final bytes = await BackupService(source, codec, now).exportBytes('2468');
    await expectLater(
      BackupService(target, codec, now).importBytes(bytes, '0000'),
      throwsA(isA<OmniBackupAuthException>()),
    );
    expect(await ProfileRepository(target, now).findById(existing), isNotNull);
  });

  test('progression liée à un contenu absent : ignorée et comptée', () async {
    final bare = openTestDatabase();
    addTearDown(bare.close);
    final bytes = await BackupService(source, codec, now).exportBytes('2468');
    final report =
        await BackupService(bare, codec, now).importBytes(bytes, '2468');
    expect(report.profileCount, 1);
    expect(report.skippedRows, 3);
  });

  test('colonne inconnue (fichier forgé) : rejet sans modification', () async {
    final forged = await codec.encrypt({
      'format': BackupService.payloadFormat,
      'schemaVersion': 1,
      'tables': {
        'learner_profiles': [
          {
            'profile_id': 'x',
            'display_name) VALUES (1); DROP TABLE items; --': 1
          },
        ],
      },
    }, '2468');
    await expectLater(
      BackupService(target, codec, now).importBytes(forged, '2468'),
      throwsA(isA<OmniBackupFormatException>()),
    );
    expect(await target.select(target.items).get(), hasLength(1));
  });

  test('sauvegarde d\'un schéma plus récent refusée', () async {
    final future = await codec.encrypt({
      'format': BackupService.payloadFormat,
      'schemaVersion': 99,
      'tables': <String, Object?>{},
    }, '2468');
    await expectLater(
      BackupService(target, codec, now).importBytes(future, '2468'),
      throwsA(isA<OmniBackupFormatException>()),
    );
  });

  test('export / import via un fichier .omni local', () async {
    final dir = Directory.systemTemp.createTempSync('omni_backup_');
    addTearDown(() => dir.deleteSync(recursive: true));
    final file =
        await BackupService(source, codec, now).exportToDirectory(dir, '2468');
    expect(file.path, endsWith('.omni'));
    expect(await BackupService.listBackups(dir), hasLength(1));

    final report =
        await BackupService(target, codec, now).importFromFile(file, '2468');
    expect(report.profileCount, 1);
  });
}
