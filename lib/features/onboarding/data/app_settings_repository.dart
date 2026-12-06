import 'package:drift/drift.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';

import '../../../core/database/app_database.dart';
import '../../../core/providers.dart';
import '../../parent/data/parent_settings_repository.dart';
import '../../profiles/data/profile_repository.dart';

/// Mode d'utilisation de l'appareil (T6.1, table `app_settings`).
class AppSettingsRepository {
  AppSettingsRepository(this._db, this._now);

  final AppDatabase _db;
  final DateTime Function() _now;

  Stream<UsageMode?> watchMode() => _db
      .select(_db.appSettings)
      .watchSingleOrNull()
      .map((row) => row?.usageMode);

  Future<UsageMode?> mode() async =>
      (await _db.select(_db.appSettings).getSingleOrNull())?.usageMode;

  Future<void> setMode(UsageMode mode) =>
      _db.into(_db.appSettings).insertOnConflictUpdate(
            AppSettingsCompanion.insert(
              id: const Value(1),
              usageMode: mode,
              createdAt: _now().millisecondsSinceEpoch,
            ),
          );
}

final appSettingsRepositoryProvider = Provider<AppSettingsRepository>(
  (ref) => AppSettingsRepository(
    ref.watch(appDatabaseProvider),
    ref.watch(clockProvider),
  ),
);

final _storedUsageModeProvider = StreamProvider<UsageMode?>(
  (ref) => ref.watch(appSettingsRepositoryProvider).watchMode(),
);

/// Mode effectif : celui choisi au premier lancement. Une base qui a déjà
/// un PIN ou des profils sans mode enregistré (restauration d'une ancienne
/// sauvegarde) est traitée en Mode Famille ; null = premier lancement, à
/// orienter vers le choix du mode.
final usageModeProvider = Provider<AsyncValue<UsageMode?>>((ref) {
  final stored = ref.watch(_storedUsageModeProvider);
  final profiles = ref.watch(profilesProvider);
  final settings = ref.watch(parentSettingsProvider);
  if (stored.isLoading || profiles.isLoading || settings.isLoading) {
    return const AsyncValue.loading();
  }
  final mode = stored.valueOrNull;
  if (mode != null) return AsyncValue.data(mode);
  final hasData = (profiles.valueOrNull?.isNotEmpty ?? false) ||
      settings.valueOrNull != null;
  return AsyncValue.data(hasData ? UsageMode.family : null);
});
