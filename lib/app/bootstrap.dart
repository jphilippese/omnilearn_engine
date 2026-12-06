import 'dart:io';

import 'package:path/path.dart' as p;
import 'package:path_provider/path_provider.dart';
import 'package:sqlcipher_flutter_libs/sqlcipher_flutter_libs.dart';

import '../core/database/app_database.dart';
import '../core/database/connection.dart';
import '../core/security/database_key_store.dart';

/// Ouvre la base chiffrée locale (dossier privé de l'application).
///
/// [directory] et [fileName] ne servent qu'aux tests d'intégration, pour
/// simuler un premier lancement sans toucher aux données réelles.
Future<AppDatabase> openAppDatabase({
  DatabaseKeyStore? keyStore,
  Directory? directory,
  String fileName = 'omnilearn.db',
}) async {
  configureSqlCipherLibrary();
  if (Platform.isAndroid) {
    await applyWorkaroundToOpenSqlCipherOnOldAndroidVersions();
  }
  final dir = directory ?? await getApplicationSupportDirectory();
  final key =
      await (keyStore ?? SecureStorageDatabaseKeyStore()).obtainKeyHex();
  return AppDatabase(
    openEncryptedExecutor(
      file: File(p.join(dir.path, fileName)),
      hexKey: key,
    ),
  );
}
