import 'dart:io';

import 'package:drift/native.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:omnilearn_engine/core/database/app_database.dart';
import 'package:omnilearn_engine/core/database/connection.dart';
import 'package:omnilearn_engine/core/security/database_key_store.dart';
import 'package:sqlite3/sqlite3.dart';

import '../../helpers/host_sqlcipher.dart';

void main() {
  final cipherAvailable = loadHostSqlCipher();
  final validKey = 'a' * 64;

  group('garde-fous de connexion', () {
    test(
      'refuse d\'ouvrir une base si SQLCipher n\'est pas chargé',
      () {
        final raw = sqlite3.openInMemory();
        addTearDown(raw.dispose);
        expect(
          () => applyEncryptionKey(raw, validKey),
          throwsA(isA<SqlCipherUnavailableException>()),
        );
      },
      skip: cipherAvailable ? 'SQLCipher est chargé sur cet hôte' : false,
    );

    test('rejette une clé qui n\'est pas 256 bits hexadécimaux', () {
      final raw = sqlite3.openInMemory();
      addTearDown(raw.dispose);
      for (final bad in ['', 'abc', 'g' * 64, 'a' * 63, "a' OR 1=1"]) {
        expect(() => applyEncryptionKey(raw, bad), throwsArgumentError);
      }
    });

    test('génère des clés 256 bits hexadécimales uniques', () {
      final keys = {for (var i = 0; i < 50; i++) generateDatabaseKeyHex()};
      expect(keys, hasLength(50));
      for (final key in keys) {
        expect(key, matches(RegExp(r'^[0-9a-f]{64}$')));
      }
    });
  });

  group(
    'chiffrement SQLCipher AES-256',
    () {
      late Directory dir;
      late File file;

      setUp(() {
        dir = Directory.systemTemp.createTempSync('omni_enc_');
        file = File('${dir.path}/omnilearn.db');
      });
      tearDown(() => dir.deleteSync(recursive: true));

      Future<void> writeProfile(String key) async {
        final db = AppDatabase(
          NativeDatabase(file, setup: (raw) => applyEncryptionKey(raw, key)),
        );
        await db.into(db.learnerProfiles).insert(
              LearnerProfilesCompanion.insert(
                profileId: 'p1',
                displayName: 'Secret-Prénom',
                avatarId: 'fox',
                ageBand: AgeBand.primary6to10,
                role: LearnerRole.learner,
                learningLocale: AppLocale.fr,
                decimalSeparator: DecimalSeparator.comma,
                createdAt: 0,
              ),
            );
        await db.close();
      }

      test('le fichier sur disque est illisible en clair', () async {
        await writeProfile(validKey);
        final bytes = file.readAsBytesSync();
        expect(
          String.fromCharCodes(bytes.take(15)),
          isNot('SQLite format 3'),
        );
        expect(
          String.fromCharCodes(bytes).contains('Secret-Prénom'),
          isFalse,
        );
      });

      test('une mauvaise clé ne permet pas d\'ouvrir la base', () async {
        await writeProfile(validKey);
        final raw = sqlite3.open(file.path);
        addTearDown(raw.dispose);
        expect(
          () => applyEncryptionKey(raw, 'b' * 64),
          throwsA(isA<SqliteException>()),
        );
      });

      test('la bonne clé relit les données', () async {
        await writeProfile(validKey);
        final db = AppDatabase(
          NativeDatabase(
            file,
            setup: (raw) => applyEncryptionKey(raw, validKey),
          ),
        );
        addTearDown(db.close);
        final profile = await db.select(db.learnerProfiles).getSingle();
        expect(profile.displayName, 'Secret-Prénom');
      });
    },
    skip: cipherAvailable ? false : sqlCipherSkipReason,
  );
}
