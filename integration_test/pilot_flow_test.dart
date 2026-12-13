import 'dart:io';

import 'package:flutter/material.dart';
import 'package:flutter/services.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:integration_test/integration_test.dart';
import 'package:omnilearn_engine/app/app.dart';
import 'package:omnilearn_engine/app/bootstrap.dart';
import 'package:omnilearn_engine/core/content/seed/seed_importer.dart';
import 'package:omnilearn_engine/core/database/app_database.dart';
import 'package:omnilearn_engine/core/providers.dart';
import 'package:omnilearn_engine/core/security/database_key_store.dart';
import 'package:omnilearn_engine/features/backup/data/backup_service.dart';
import 'package:omnilearn_engine/features/backup/data/omni_backup_codec.dart';
import 'package:omnilearn_engine/features/session/app_session.dart';

/// Clé de base fixe pour la durée du test (le vrai trousseau n'est pas
/// touché : les données réelles de l'appareil restent intactes).
class _MemoryKeyStore implements DatabaseKeyStore {
  _MemoryKeyStore(this.key);
  final String key;
  @override
  Future<String> obtainKeyHex() async => key;
}

/// T4.6 — parcours du pilote sur appareil réel ou émulateur, base SQLCipher
/// réelle : premier lancement, PIN, profil, positionnement, fermeture puis
/// reprise < 2 s, sauvegarde `.omni` puis restauration sur une base vide.
///
/// `flutter test integration_test -d <appareil>`
void main() {
  IntegrationTestWidgetsFlutterBinding.ensureInitialized();

  const pin = '2468';
  final keyStore = _MemoryKeyStore(generateDatabaseKeyHex());

  Future<AppDatabase> open(Directory dir) async {
    final db = await openAppDatabase(keyStore: keyStore, directory: dir);
    await SeedImporter(db).importFromAssets(rootBundle);
    return db;
  }

  Future<void> launch(WidgetTester tester, AppDatabase db) async {
    await tester.pumpWidget(
      ProviderScope(
        overrides: [
          appDatabaseProvider.overrideWithValue(db),
          deviceLocaleProvider.overrideWithValue(AppLocale.fr),
        ],
        child: const OmniLearnApp(),
      ),
    );
    await tester.pumpAndSettle();
  }

  Future<void> close(WidgetTester tester, AppDatabase db) async {
    await tester.pumpWidget(const SizedBox.shrink());
    await tester.pumpAndSettle();
    await db.close();
  }

  Future<void> tap(WidgetTester tester, Finder finder) async {
    await tester.ensureVisible(finder);
    await tester.pumpAndSettle();
    await tester.tap(finder);
    await tester.pumpAndSettle();
  }

  Future<void> tapKey(WidgetTester tester, String key) =>
      tap(tester, find.byKey(Key(key)));

  Future<void> enterPin(WidgetTester tester) async {
    for (final digit in pin.split('')) {
      await tester.tap(find.byKey(Key('pin_key_$digit')));
      await tester.pump();
    }
    await tester.pumpAndSettle();
  }

  /// Le hachage du PIN (PBKDF2 réel, hors du fil d'images) peut finir
  /// après `pumpAndSettle` sur un appareil lent : on attend l'écran suivant.
  Future<void> pumpUntilFound(WidgetTester tester, Finder finder) async {
    final deadline = DateTime.now().add(const Duration(seconds: 20));
    while (finder.evaluate().isEmpty && DateTime.now().isBefore(deadline)) {
      await tester.pump(const Duration(milliseconds: 100));
    }
    await tester.pumpAndSettle();
  }

  final profileTile = find.byWidgetPredicate(
    (w) =>
        w.key is ValueKey<String> &&
        (w.key! as ValueKey<String>).value.startsWith('profile_'),
  );

  testWidgets('pilote : premier lancement → reprise → sauvegarde', (
    tester,
  ) async {
    final dir = await Directory.systemTemp.createTemp('omni_it_');
    var db = await open(dir);

    // 1. Premier lancement : choix du mode d'utilisation (T6.1).
    await launch(tester, db);
    expect(find.byKey(const Key('mode_solo')), findsOneWidget);

    // 2. Mode Famille : création du PIN parent (saisie + confirmation).
    await tapKey(tester, 'mode_family');
    await enterPin(tester);
    await enterPin(tester);
    await pumpUntilFound(tester, find.byKey(const Key('add_profile')));
    expect(find.byKey(const Key('add_profile')), findsOneWidget);
    final settings = await db.select(db.parentSettings).getSingle();
    expect(settings.pinHash, isNot(contains(pin)));

    // 3. Création d'un profil Primaire.
    await tapKey(tester, 'add_profile');
    await tester.enterText(find.byKey(const Key('display_name')), 'Léa');
    await tapKey(tester, 'age_${AgeBand.primary6to10.code}');
    await tapKey(tester, 'save_profile');
    await tapKey(tester, 'lock_parent');
    expect(profileTile, findsOneWidget);

    // 4. Positionnement : une réponse, puis activité suivante.
    await tap(tester, profileTile);
    await tapKey(tester, 'start_placement');
    expect(find.byKey(const Key('session_item')), findsOneWidget);
    await tapKey(tester, 'fm_shade_more');
    await tapKey(tester, 'fm_check');
    // Réponse juste → « Suivant » ; fausse → « Passer » (item de test).
    final next = find.byKey(const Key('session_next'));
    await tapKey(
      tester,
      next.evaluate().isNotEmpty ? 'session_next' : 'assessment_skip',
    );
    expect(await db.select(db.attemptEvents).get(), isNotEmpty);
    expect(await db.select(db.activeSessionSnapshots).get(), hasLength(1));

    // 5. Fermeture de l'application, puis réouverture et reprise < 2 s.
    await close(tester, db);
    db = await open(dir);
    await launch(tester, db);
    await tap(tester, profileTile);
    final watch = Stopwatch()..start();
    await tapKey(tester, 'resume_session');
    watch.stop();
    expect(find.byKey(const Key('session_item')), findsOneWidget);
    expect(watch.elapsed, lessThan(const Duration(seconds: 2)));

    // 6. Sauvegarde .omni, puis restauration sur une base vide.
    final bytes = await BackupService(
      db,
      const OmniBackupCodec(),
      DateTime.now,
    ).exportBytes(pin);
    final attempts = (await db.select(db.attemptEvents).get()).length;
    await close(tester, db);

    final emptyDir = await Directory.systemTemp.createTemp('omni_it_empty_');
    final fresh = await open(emptyDir);
    expect(await fresh.select(fresh.learnerProfiles).get(), isEmpty);
    final service = BackupService(fresh, const OmniBackupCodec(), DateTime.now);
    await expectLater(
      service.importBytes(bytes, '0000'),
      throwsA(isA<OmniBackupAuthException>()),
    );
    final report = await service.importBytes(bytes, pin);
    expect(report.profileCount, 1);
    final restored = await fresh.select(fresh.learnerProfiles).getSingle();
    expect(restored.displayName, 'Léa');
    expect(await fresh.select(fresh.attemptEvents).get(), hasLength(attempts));
    expect(
        await fresh.select(fresh.parentSettings).getSingleOrNull(), isNotNull);

    // L'application démarre sur la base restaurée.
    await launch(tester, fresh);
    expect(profileTile, findsOneWidget);
    await close(tester, fresh);
    await dir.delete(recursive: true);
    await emptyDir.delete(recursive: true);
  });
}
