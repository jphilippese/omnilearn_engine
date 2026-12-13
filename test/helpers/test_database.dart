import 'package:drift/drift.dart';
import 'package:drift/native.dart';
import 'package:omnilearn_engine/core/database/app_database.dart';

import 'schema_v4.dart';
import 'schema_v5.dart';

/// Base en mémoire (non chiffrée) pour les tests de logique de schéma.
AppDatabase openTestDatabase() {
  driftRuntimeOptions.dontWarnAboutMultipleDatabases = true;
  return AppDatabase(
    NativeDatabase.memory(
      setup: (db) => db.execute('PRAGMA foreign_keys = ON'),
    ),
  );
}

/// Ramène une base créée au schéma courant au schéma 6 (sans
/// `content_feedback`), pour tester la migration v6 → v7 (TP.3).
Future<void> downgradeToV6(AppDatabase db) async {
  for (final sql in [
    'DROP TABLE IF EXISTS content_feedback',
    'PRAGMA user_version = 6',
  ]) {
    await db.customStatement(sql);
  }
}

/// Recrée [tables] (nom → `CREATE TABLE`) avec un DDL ancien, données
/// copiées colonne par colonne (clés étrangères suspendues).
Future<void> _rebuildWith(AppDatabase db, Map<String, String> tables) async {
  for (final MapEntry(key: table, value: create) in tables.entries) {
    final old = '${table}__old';
    await db.customStatement(
      create.replaceFirst('CREATE TABLE "$table"', 'CREATE TABLE "$old"'),
    );
    final columns = [
      for (final r in await db.customSelect('PRAGMA table_info($old)').get())
        r.read<String>('name'),
    ].join(', ');
    for (final sql in [
      'INSERT INTO $old ($columns) SELECT $columns FROM $table',
      'DROP TABLE $table',
      'ALTER TABLE $old RENAME TO $table',
    ]) {
      await db.customStatement(sql);
    }
  }
}

/// Ramène une base créée au schéma courant à la forme exacte du schéma 5
/// (`items` et `concepts` avec le statut `signed`), pour tester la
/// migration v5 → v6 (TP.1).
Future<void> downgradeToV5(AppDatabase db) async {
  await downgradeToV6(db);
  await db.customStatement('PRAGMA foreign_keys = OFF');
  await _rebuildWith(db, schemaV5Tables);
  for (final sql in [...schemaV5Indexes, 'PRAGMA user_version = 5']) {
    await db.customStatement(sql);
  }
  await db.customStatement('PRAGMA foreign_keys = ON');
}

/// Ramène une base créée au schéma courant à la forme exacte du schéma 4
/// (DDL de `schema_v4.dart`), données conservées, pour tester la migration
/// v4 → v5 (TA.1a).
Future<void> downgradeToV4(AppDatabase db) async {
  await db.customStatement('PRAGMA foreign_keys = OFF');
  for (final sql in [
    'DROP TABLE IF EXISTS content_feedback',
    'DROP TABLE IF EXISTS track_concepts',
    'DROP TABLE IF EXISTS practice_test_runs',
  ]) {
    await db.customStatement(sql);
  }
  await _rebuildWith(db, schemaV4Tables);
  for (final sql in [...schemaV4Indexes, 'PRAGMA user_version = 4']) {
    await db.customStatement(sql);
  }
  await db.customStatement('PRAGMA foreign_keys = ON');
}

/// Colonnes de `learner_profiles` au schéma 3.
const _v3ProfileColumns = 'profile_id, display_name, avatar_id, age_band, '
    'role, learning_locale, decimal_separator, interests_json, goals_text, '
    'daily_limit_minutes, tts_enabled, tutored_profile_ids_json, created_at';

/// Ramène une base créée au schéma courant à la forme exacte du schéma 3
/// (sans `app_settings`, `class_progress_imports`, tranche `ADULT` ni
/// colonnes de classe), pour tester les migrations (T6.1).
Future<void> downgradeToV3(AppDatabase db) async {
  await downgradeToV4(db);
  for (final sql in [
    'PRAGMA foreign_keys = OFF',
    'DROP TABLE class_progress_imports',
    'DROP TABLE app_settings',
    'CREATE TABLE lp_v3 ("profile_id" TEXT NOT NULL, "display_name" TEXT NOT '
        'NULL CHECK(LENGTH(TRIM("display_name")) > 0), "avatar_id" TEXT NOT '
        'NULL, "age_band" TEXT NOT NULL CHECK("age_band" IN (\'EARLY_3_5\', '
        '\'PRIMARY_6_10\', \'MIDDLE_11_14\', \'HIGH_15_18\')), "role" TEXT NOT '
        'NULL CHECK("role" IN (\'LEARNER\', \'TUTOR\', \'EARLY\')), '
        '"learning_locale" TEXT NOT NULL CHECK("learning_locale" IN (\'en\', '
        '\'fr\', \'es\')), "decimal_separator" TEXT NOT NULL '
        'CHECK("decimal_separator" IN (\'.\', \',\')), "interests_json" TEXT '
        'NOT NULL DEFAULT \'[]\', "goals_text" TEXT NULL, '
        '"daily_limit_minutes" INTEGER NOT NULL DEFAULT 15 '
        'CHECK("daily_limit_minutes" BETWEEN 1 AND 120), "tts_enabled" '
        'INTEGER NOT NULL DEFAULT 1 CHECK ("tts_enabled" IN (0, 1)), '
        '"tutored_profile_ids_json" TEXT NOT NULL DEFAULT \'[]\', '
        '"created_at" INTEGER NOT NULL, PRIMARY KEY ("profile_id"), '
        'CHECK (role <> \'EARLY\' OR daily_limit_minutes <= 10))',
    'INSERT INTO lp_v3 SELECT $_v3ProfileColumns FROM learner_profiles',
    'DROP TABLE learner_profiles',
    'ALTER TABLE lp_v3 RENAME TO learner_profiles',
    'PRAGMA foreign_keys = ON',
    'PRAGMA user_version = 3',
  ]) {
    await db.customStatement(sql);
  }
}
