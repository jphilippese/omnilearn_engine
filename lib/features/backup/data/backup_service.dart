import 'dart:io';

import 'package:drift/drift.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:path/path.dart' as p;
import 'package:path_provider/path_provider.dart';

import '../../../core/database/app_database.dart';
import '../../../core/providers.dart';
import 'omni_backup_codec.dart';

/// Résultat d'une restauration.
class RestoreReport {
  const RestoreReport({required this.restoredRows, required this.skippedRows});

  /// Lignes restaurées par table.
  final Map<String, int> restoredRows;

  /// Lignes ignorées (contenu pédagogique absent sur cet appareil).
  final int skippedRows;

  int get profileCount => restoredRows['learner_profiles'] ?? 0;
}

/// Export / import local des profils et progressions au format `.omni`.
class BackupService {
  BackupService(this._db, this._codec, this._now);

  static const fileExtension = '.omni';
  static const payloadFormat = 'omnilearn-backup';

  /// Tables utilisateur sauvegardées, dans l'ordre d'insertion (FK).
  static const userTables = [
    'learner_profiles',
    'kudos',
    'class_progress_imports',
    'review_states',
    // Schéma 5 : tests blancs, avant les tentatives qui y renvoient.
    'practice_test_runs',
    'attempt_events',
    // Schéma 7 : retours du pilote (TP.3).
    'content_feedback',
    'active_session_snapshots',
  ];

  final AppDatabase _db;
  final OmniBackupCodec _codec;
  final DateTime Function() _now;

  /// Construit la sauvegarde chiffrée avec le [pin] parent.
  Future<Uint8List> exportBytes(String pin) async {
    final settings = await _db.select(_db.parentSettings).getSingleOrNull();
    final app = await _db.select(_db.appSettings).getSingleOrNull();
    final tables = <String, Object?>{};
    for (final table in userTables) {
      final rows = await _db.customSelect('SELECT * FROM $table').get();
      tables[table] = [for (final r in rows) r.data];
    }
    return _codec.encrypt({
      'format': payloadFormat,
      'schemaVersion': _db.schemaVersion,
      'exportedAt': _now().millisecondsSinceEpoch,
      'parentSettings': settings == null
          ? null
          : {
              'pin_hash': settings.pinHash,
              'parent_locale': settings.parentLocale.code,
              'weekly_family_goal': settings.weeklyFamilyGoal,
            },
      // Schéma 4 : mode d'utilisation (absent des sauvegardes antérieures).
      'appSettings': app == null ? null : {'usage_mode': app.usageMode.code},
      'tables': tables,
    }, pin);
  }

  /// Remplace les profils et progressions locaux par ceux de la sauvegarde.
  /// Lève [OmniBackupAuthException] si [pin] ne correspond pas.
  Future<RestoreReport> importBytes(Uint8List bytes, String pin) async {
    final payload = await _codec.decrypt(bytes, pin);
    if (payload['format'] != payloadFormat) {
      throw const OmniBackupFormatException('type de contenu inconnu');
    }
    final schema = payload['schemaVersion'];
    if (schema is! int || schema > _db.schemaVersion) {
      throw OmniBackupFormatException(
        'sauvegarde issue d\'une version plus récente (schéma $schema)',
      );
    }
    final tables = payload['tables'];
    if (tables is! Map<String, Object?>) {
      throw const OmniBackupFormatException('tables absentes');
    }

    final restored = <String, int>{};
    var skipped = 0;
    await _db.transaction(() async {
      for (final table in userTables.reversed) {
        await _db.customStatement('DELETE FROM $table');
      }
      final knownConcepts = await _ids('concepts', 'concept_id');
      final knownItems = await _ids('items', 'item_id');
      final columnsByTable = {
        for (final t in _db.allTables)
          t.actualTableName: {
            for (final c in t.$columns) c.name,
          },
      };

      for (final table in userTables) {
        final rows = tables[table];
        if (rows == null) continue;
        if (rows is! List<Object?>) {
          throw OmniBackupFormatException('table $table invalide');
        }
        final allowed = columnsByTable[table]!;
        var count = 0;
        for (final raw in rows) {
          if (raw is! Map<String, Object?>) {
            throw OmniBackupFormatException('ligne invalide dans $table');
          }
          if (!raw.keys.every(allowed.contains)) {
            throw OmniBackupFormatException('colonne inconnue dans $table');
          }
          final concept = raw['concept_id'];
          final item = raw['item_id'];
          if ((concept is String && !knownConcepts.contains(concept)) ||
              (item is String && !knownItems.contains(item))) {
            skipped++;
            continue;
          }
          await _insert(table, raw);
          count++;
        }
        restored[table] = count;
      }

      final settings = payload['parentSettings'];
      if (settings is Map<String, Object?>) {
        final hash = settings['pin_hash'];
        final locale = settings['parent_locale'];
        // Absent des sauvegardes antérieures au Club Famille (schéma 1).
        final goal = settings['weekly_family_goal'];
        if (hash is String && locale is String) {
          await _db.into(_db.parentSettings).insertOnConflictUpdate(
                ParentSettingsCompanion.insert(
                  id: const Value(1),
                  pinHash: hash,
                  parentLocale: AppLocale.converter.fromSql(locale),
                  createdAt: _now().millisecondsSinceEpoch,
                  weeklyFamilyGoal: Value(
                    goal is int && goal >= 1 && goal <= 500 ? goal : null,
                  ),
                ),
              );
        }
      }
      final app = payload['appSettings'];
      final mode = app is Map<String, Object?> ? app['usage_mode'] : null;
      if (mode is String && UsageMode.converter.codes.contains(mode)) {
        await _db.into(_db.appSettings).insertOnConflictUpdate(
              AppSettingsCompanion.insert(
                id: const Value(1),
                usageMode: UsageMode.converter.fromSql(mode),
                createdAt: _now().millisecondsSinceEpoch,
              ),
            );
      }
    });
    return RestoreReport(restoredRows: restored, skippedRows: skipped);
  }

  Future<Set<String>> _ids(String table, String column) async {
    final rows =
        await _db.customSelect('SELECT $column AS id FROM $table').get();
    return {for (final r in rows) r.read<String>('id')};
  }

  Future<void> _insert(String table, Map<String, Object?> row) {
    // Noms de colonnes validés contre le schéma ; valeurs liées.
    final columns = row.keys.toList();
    final placeholders = List.filled(columns.length, '?').join(', ');
    return _db.customInsert(
      'INSERT INTO $table (${columns.join(', ')}) VALUES ($placeholders)',
      variables: [for (final c in columns) _variable(row[c])],
    );
  }

  static Variable<Object> _variable(Object? value) => switch (value) {
        null => const Variable(null),
        final int v => Variable.withInt(v),
        final double v => Variable.withReal(v),
        final String v => Variable.withString(v),
        final bool v => Variable.withBool(v),
        _ => throw const OmniBackupFormatException('valeur non supportée'),
      };

  // --- Fichiers locaux --------------------------------------------------

  /// Dossier de sauvegarde : sur Android, le dossier externe propre à l'app
  /// (accessible par câble USB / gestionnaire de fichiers, sans permission) ;
  /// ailleurs, le dossier Documents de l'application.
  static Future<Directory> backupDirectory() => exchangeDirectory('backups');

  /// Dossier d'échange [name] (sauvegardes, résumés `.omniprogress`).
  static Future<Directory> exchangeDirectory(String name) async {
    final base = Platform.isAndroid
        ? (await getExternalStorageDirectory() ??
            await getApplicationDocumentsDirectory())
        : await getApplicationDocumentsDirectory();
    final dir = Directory(p.join(base.path, name));
    await dir.create(recursive: true);
    return dir;
  }

  Future<File> exportToDirectory(Directory dir, String pin) async {
    final bytes = await exportBytes(pin);
    final stamp = _now().toIso8601String().replaceAll(RegExp(r'[:.]'), '-');
    final file = File(p.join(dir.path, 'omnilearn-$stamp$fileExtension'));
    await file.writeAsBytes(bytes, flush: true);
    return file;
  }

  static Future<List<File>> listBackups(Directory dir) async {
    if (!dir.existsSync()) return const [];
    final files = await dir
        .list()
        .where((e) => e is File && e.path.endsWith(fileExtension))
        .cast<File>()
        .toList();
    files.sort((a, b) => b.path.compareTo(a.path));
    return files;
  }

  Future<RestoreReport> importFromFile(File file, String pin) async =>
      importBytes(await file.readAsBytes(), pin);
}

final omniBackupCodecProvider =
    Provider<OmniBackupCodec>((ref) => const OmniBackupCodec());

final backupDirectoryProvider =
    FutureProvider<Directory>((ref) => BackupService.backupDirectory());

final backupServiceProvider = Provider<BackupService>(
  (ref) => BackupService(
    ref.watch(appDatabaseProvider),
    ref.watch(omniBackupCodecProvider),
    ref.watch(clockProvider),
  ),
);
