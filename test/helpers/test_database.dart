import 'package:drift/drift.dart';
import 'package:drift/native.dart';
import 'package:omnilearn_engine/core/database/app_database.dart';

/// Base en mémoire (non chiffrée) pour les tests de logique de schéma.
AppDatabase openTestDatabase() {
  driftRuntimeOptions.dontWarnAboutMultipleDatabases = true;
  return AppDatabase(
    NativeDatabase.memory(
      setup: (db) => db.execute('PRAGMA foreign_keys = ON'),
    ),
  );
}
