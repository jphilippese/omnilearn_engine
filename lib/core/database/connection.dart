import 'dart:io';

import 'package:drift/drift.dart';
import 'package:drift/native.dart';
import 'package:sqlcipher_flutter_libs/sqlcipher_flutter_libs.dart';
import 'package:sqlite3/open.dart';
import 'package:sqlite3/sqlite3.dart';

/// Levée si la bibliothèque SQLite chargée n'est pas SQLCipher : on refuse
/// alors d'ouvrir la base plutôt que d'écrire des données en clair (NFR-2).
class SqlCipherUnavailableException implements Exception {
  const SqlCipherUnavailableException();

  @override
  String toString() =>
      'SqlCipherUnavailableException: SQLCipher non chargé, ouverture refusée '
      '(la base ne doit jamais être écrite en clair).';
}

/// Format attendu d'une clé brute SQLCipher : 256 bits en hexadécimal.
final _hexKeyPattern = RegExp(r'^[0-9a-fA-F]{64}$');

/// Configure la résolution native de SQLCipher (à appeler dans chaque isolat).
void configureSqlCipherLibrary() {
  open.overrideFor(OperatingSystem.android, openCipherOnAndroid);
}

/// Applique la clé AES-256 à une connexion brute. Doit être la première
/// opération sur la base. Vérifie que SQLCipher est bien actif.
void applyEncryptionKey(Database database, String hexKey) {
  if (!_hexKeyPattern.hasMatch(hexKey)) {
    throw ArgumentError.value('***', 'hexKey', 'clé 256 bits hex attendue');
  }
  final version = database.select('PRAGMA cipher_version');
  if (version.isEmpty || version.first.values.first == null) {
    throw const SqlCipherUnavailableException();
  }
  database.execute("PRAGMA key = \"x'$hexKey'\"");
  // Lecture du schéma : échoue immédiatement si la clé est incorrecte.
  database.select('SELECT count(*) FROM sqlite_master');
  database.execute('PRAGMA foreign_keys = ON');
}

/// Ouvre la base chiffrée [file] dans un isolat d'arrière-plan.
QueryExecutor openEncryptedExecutor({
  required File file,
  required String hexKey,
  bool logStatements = false,
}) {
  return NativeDatabase.createInBackground(
    file,
    isolateSetup: configureSqlCipherLibrary,
    setup: (db) => applyEncryptionKey(db, hexKey),
    logStatements: logStatements,
  );
}
