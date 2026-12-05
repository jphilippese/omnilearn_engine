import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:omnilearn_engine/core/database/app_database.dart';
import 'package:omnilearn_engine/features/parent/data/parent_settings_repository.dart';
import 'package:omnilearn_engine/features/parent/domain/parent_auth_controller.dart';
import 'package:omnilearn_engine/features/session/app_session.dart';

import '../helpers/app_harness.dart';
import '../helpers/test_database.dart';

void main() {
  late AppDatabase db;
  late ProviderContainer container;
  late DateTime now;

  setUp(() async {
    db = openTestDatabase();
    now = DateTime(2026, 12, 4, 10);
    container = ProviderContainer(
      overrides: testOverrides(db, clock: () => now),
    );
    await container
        .read(parentSettingsRepositoryProvider)
        .setPin('2580', parentLocale: AppLocale.fr);
  });

  tearDown(() async {
    container.dispose();
    await db.close();
  });

  ParentAuthController auth() => container.read(parentAuthProvider.notifier);

  test('le bon PIN déverrouille, lock() reverrouille', () async {
    expect(await auth().submit('2580'), PinCheckResult.accepted);
    expect(container.read(parentAuthProvider).unlocked, isTrue);
    auth().lock();
    expect(container.read(parentAuthProvider).unlocked, isFalse);
  });

  test('blocage de 30 s après 5 échecs consécutifs', () async {
    for (var i = 0; i < 4; i++) {
      expect(await auth().submit('0000'), PinCheckResult.rejected);
    }
    expect(await auth().submit('0000'), PinCheckResult.lockedOut);
    expect(auth().remainingLockoutSeconds(), 30);
    // Même le bon PIN est refusé pendant le blocage.
    expect(await auth().submit('2580'), PinCheckResult.lockedOut);

    now = now.add(const Duration(seconds: 31));
    expect(auth().remainingLockoutSeconds(), 0);
    expect(await auth().submit('2580'), PinCheckResult.accepted);
  });

  test('la langue parent est indépendante de celle de l\'enfant', () async {
    final sub = container.listen(appLocaleProvider, (_, __) {});
    addTearDown(sub.close);
    await container.read(parentSettingsProvider.future);
    expect(container.read(appLocaleProvider), AppLocale.fr);

    await container
        .read(parentSettingsRepositoryProvider)
        .setParentLocale(AppLocale.en);
    await pumpEventQueue();
    expect(container.read(appLocaleProvider), AppLocale.en);
  });
}
