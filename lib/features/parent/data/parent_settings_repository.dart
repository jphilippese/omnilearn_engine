import 'package:drift/drift.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';

import '../../../core/database/app_database.dart';
import '../../../core/providers.dart';
import '../../../core/security/pin_hasher.dart';

/// Réglages parent : code PIN haché et langue du parent.
class ParentSettingsRepository {
  ParentSettingsRepository(this._db, this._hasher, this._now);

  final AppDatabase _db;
  final PinHasher _hasher;
  final DateTime Function() _now;

  Stream<ParentSettingsRow?> watch() =>
      _db.select(_db.parentSettings).watchSingleOrNull();

  Future<ParentSettingsRow?> get() =>
      _db.select(_db.parentSettings).getSingleOrNull();

  /// Définit (ou remplace) le code PIN parent.
  Future<void> setPin(String pin, {required AppLocale parentLocale}) async {
    final hash = await _hasher.hash(pin);
    await _db.into(_db.parentSettings).insertOnConflictUpdate(
          ParentSettingsCompanion.insert(
            id: const Value(1),
            pinHash: hash,
            parentLocale: parentLocale,
            createdAt: _now().millisecondsSinceEpoch,
          ),
        );
  }

  Future<bool> verifyPin(String pin) async {
    final settings = await get();
    if (settings == null) return false;
    return _hasher.verify(pin, settings.pinHash);
  }

  Future<void> setParentLocale(AppLocale locale) async {
    final updated = await (_db.update(_db.parentSettings)
          ..where((s) => s.id.equals(1)))
        .write(ParentSettingsCompanion(parentLocale: Value(locale)));
    if (updated == 0) {
      throw StateError('Code PIN parent non configuré');
    }
  }
}

final parentSettingsRepositoryProvider = Provider<ParentSettingsRepository>(
  (ref) => ParentSettingsRepository(
    ref.watch(appDatabaseProvider),
    ref.watch(pinHasherProvider),
    ref.watch(clockProvider),
  ),
);

final parentSettingsProvider = StreamProvider<ParentSettingsRow?>(
  (ref) => ref.watch(parentSettingsRepositoryProvider).watch(),
);
