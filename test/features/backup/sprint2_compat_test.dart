import 'dart:io';

import 'package:flutter_test/flutter_test.dart';
import 'package:omnilearn_engine/core/content/seed/seed_bundle.dart';
import 'package:omnilearn_engine/core/content/seed/seed_importer.dart';
import 'package:omnilearn_engine/features/backup/data/backup_service.dart';
import 'package:omnilearn_engine/features/backup/data/omni_backup_codec.dart';

import '../../helpers/test_database.dart';

/// T4.6 — `test/fixtures/sprint2_backup.omni` a été produit par le code du
/// Sprint 2 (commit a6ce2cc, PIN 2468) : deux profils, une maîtrise, deux
/// tentatives. Il doit toujours se restaurer dans la version courante.
void main() {
  test('une sauvegarde .omni du Sprint 2 se restaure sur une base vide',
      () async {
    final db = openTestDatabase();
    addTearDown(db.close);
    await SeedImporter(db).import(
      SeedBundle.parse(
        curriculumJson: File(SeedAssets.curriculum).readAsStringSync(),
        glossaryJson: File(SeedAssets.glossary).readAsStringSync(),
      ),
    );
    final bytes = File('test/fixtures/sprint2_backup.omni').readAsBytesSync();
    final service = BackupService(
      db,
      const OmniBackupCodec(useIsolate: false),
      DateTime.now,
    );

    await expectLater(
      service.importBytes(bytes, '0000'),
      throwsA(isA<OmniBackupAuthException>()),
    );

    final report = await service.importBytes(bytes, '2468');
    expect(report.profileCount, 2);
    expect(report.skippedRows, 0);
    final profiles = await db.select(db.learnerProfiles).get();
    expect(profiles.map((p) => p.displayName), unorderedEquals(['Léa', 'Tom']));
    final lea = profiles.firstWhere((p) => p.displayName == 'Léa');
    final mastery = await db.select(db.reviewStates).getSingle();
    expect(mastery.profileId, lea.profileId);
    expect(mastery.conceptId, 'eq_one_step');
    expect(mastery.proceduralMasteryPct, 72.5);
    expect(await db.select(db.attemptEvents).get(), hasLength(2));

    // Les données restaurées se réexportent au format courant.
    final again = await service.exportBytes('2468');
    expect(again, isNotEmpty);
  });
}
