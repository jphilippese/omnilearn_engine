import 'dart:math';

import 'package:flutter_secure_storage/flutter_secure_storage.dart';

/// Fournit la clé AES-256 (hex, 64 caractères) de la base SQLCipher.
///
/// La clé est aléatoire et indépendante du PIN parent : l'écran de sélection
/// des profils reste accessible sans PIN, tandis que le fichier de base reste
/// illisible hors de l'appareil.
abstract interface class DatabaseKeyStore {
  Future<String> obtainKeyHex();
}

/// Génère une clé 256 bits hexadécimale cryptographiquement sûre.
String generateDatabaseKeyHex([Random? random]) {
  final rng = random ?? Random.secure();
  final buffer = StringBuffer();
  for (var i = 0; i < 32; i++) {
    buffer.write(rng.nextInt(256).toRadixString(16).padLeft(2, '0'));
  }
  return buffer.toString();
}

/// Stockage matériel (Android Keystore / iOS Keychain), 100 % local.
class SecureStorageDatabaseKeyStore implements DatabaseKeyStore {
  SecureStorageDatabaseKeyStore([FlutterSecureStorage? storage])
      : _storage = storage ?? const FlutterSecureStorage();

  static const _keyName = 'omnilearn.db_key.v1';

  final FlutterSecureStorage _storage;

  @override
  Future<String> obtainKeyHex() async {
    final existing = await _storage.read(key: _keyName);
    if (existing != null && existing.length == 64) return existing;
    final created = generateDatabaseKeyHex();
    await _storage.write(key: _keyName, value: created);
    return created;
  }
}
