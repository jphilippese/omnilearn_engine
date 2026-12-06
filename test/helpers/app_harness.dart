import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:omnilearn_engine/app/app.dart';
import 'package:omnilearn_engine/core/database/app_database.dart';
import 'package:omnilearn_engine/core/providers.dart';
import 'package:omnilearn_engine/core/security/pin_hasher.dart';
import 'package:omnilearn_engine/core/tts/speech_service.dart';
import 'package:omnilearn_engine/features/session/app_session.dart';

import 'fake_speech.dart';

/// Hachage rapide et synchrone pour les tests.
const testPinHasher = PinHasher(iterations: 500, useIsolate: false);

List<Override> testOverrides(
  AppDatabase db, {
  AppLocale deviceLocale = AppLocale.fr,
  DateTime Function()? clock,
  SpeechService? speech,
}) =>
    [
      speechServiceProvider.overrideWithValue(speech ?? FakeSpeechService()),
      appDatabaseProvider.overrideWithValue(db),
      pinHasherProvider.overrideWithValue(testPinHasher),
      deviceLocaleProvider.overrideWithValue(deviceLocale),
      if (clock != null) clockProvider.overrideWithValue(clock),
    ];

Future<void> pumpOmniLearn(
  WidgetTester tester,
  AppDatabase db, {
  AppLocale deviceLocale = AppLocale.fr,
}) async {
  tester.view.physicalSize = const Size(1080, 2400);
  tester.view.devicePixelRatio = 2.5;
  addTearDown(tester.view.reset);
  await tester.pumpWidget(
    ProviderScope(
      overrides: testOverrides(db, deviceLocale: deviceLocale),
      child: const OmniLearnApp(),
    ),
  );
  await tester.pumpAndSettle();
}

/// Démonte l'arbre et ferme la base proprement en fin de test.
Future<void> disposeOmniLearn(WidgetTester tester, AppDatabase db) async {
  await tester.pumpWidget(const SizedBox.shrink());
  // Les timers de nettoyage des flux Drift s'écoulent en temps simulé ;
  // la fermeture, elle, doit s'exécuter hors de la zone FakeAsync.
  await tester.pump(const Duration(seconds: 1));
  await tester.runAsync(db.close);
}

Future<void> enterPin(WidgetTester tester, String pin) async {
  for (final digit in pin.split('')) {
    await tester.tap(find.byKey(Key('pin_key_$digit')));
    await tester.pump();
  }
  await tester.pumpAndSettle();
}
