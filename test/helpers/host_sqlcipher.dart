import 'dart:ffi';
import 'dart:io';

import 'package:sqlite3/open.dart';
import 'package:sqlite3/sqlite3.dart';

/// Chemin d'une bibliothèque SQLCipher pour l'hôte de test : variable
/// d'environnement `SQLCIPHER_LIB`, sinon `.dart_tool/sqlcipher/`.
String? _hostLibraryPath() {
  final fromEnv = Platform.environment['SQLCIPHER_LIB'];
  if (fromEnv != null && File(fromEnv).existsSync()) return fromEnv;
  final name = Platform.isMacOS ? 'libsqlcipher.dylib' : 'libsqlcipher.so';
  final local = File('.dart_tool/sqlcipher/$name');
  return local.existsSync() ? local.path : null;
}

/// Charge SQLCipher sur l'hôte si disponible. Retourne `true` si la
/// bibliothèque active supporte réellement le chiffrement.
bool loadHostSqlCipher() {
  final path = _hostLibraryPath();
  if (path != null) {
    DynamicLibrary openCipher() => DynamicLibrary.open(path);
    open
      ..overrideFor(OperatingSystem.macOS, openCipher)
      ..overrideFor(OperatingSystem.linux, openCipher)
      ..overrideFor(OperatingSystem.windows, openCipher);
  }
  return hostSupportsCipher();
}

bool hostSupportsCipher() {
  final db = sqlite3.openInMemory();
  try {
    final rows = db.select('PRAGMA cipher_version');
    return rows.isNotEmpty && rows.first.values.first != null;
  } finally {
    db.dispose();
  }
}

const sqlCipherSkipReason =
    'SQLCipher absent sur l\'hôte : définir SQLCIPHER_LIB ou placer '
    'libsqlcipher dans .dart_tool/sqlcipher/ pour activer ce test.';
