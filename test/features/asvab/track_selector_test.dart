import 'dart:io';

import 'package:flutter/material.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:omnilearn_engine/core/config/feature_flags.dart';
import 'package:omnilearn_engine/core/content/seed/seed_bundle.dart';
import 'package:omnilearn_engine/core/content/seed/seed_importer.dart';
import 'package:omnilearn_engine/core/database/app_database.dart';
import 'package:omnilearn_engine/features/onboarding/presentation/quick_profile_setup_screen.dart';

import '../../helpers/app_harness.dart';
import '../../helpers/screen_harness.dart';
import '../../helpers/test_database.dart';

/// TA.1b — choix du parcours au profil rapide (mode autonome).
void main() {
  late AppDatabase db;

  setUp(() async {
    db = openTestDatabase();
    await SeedImporter(db).import(
      SeedBundle.parse(
        curriculumJson: File(SeedAssets.curriculum).readAsStringSync(),
        glossaryJson: File(SeedAssets.glossary).readAsStringSync(),
      ),
    );
  });
  tearDown(() {
    FeatureFlags.debugAsvabEnabled = null;
    return db.close();
  });

  Future<void> open(WidgetTester tester, double scale) async {
    tester.platformDispatcher.textScaleFactorTestValue = scale;
    addTearDown(tester.platformDispatcher.clearTextScaleFactorTestValue);
    await pumpProviderScreen(
      tester,
      testOverrides(db),
      const QuickProfileSetupScreen(mode: UsageMode.solo),
      settle: false,
      viewSize: const Size(360, 780),
      devicePixelRatio: 3,
    );
    await tester.runAsync(() => Future<void>.delayed(Duration.zero));
    await tester.pumpAndSettle();
  }

  Future<void> tap(WidgetTester tester, String key) async {
    // Liste paresseuse à ×2 : remonte jusqu'au widget s'il n'est pas bâti.
    if (find.byKey(Key(key)).evaluate().isEmpty) {
      await tester.scrollUntilVisible(
        find.byKey(Key(key)),
        -100,
        scrollable: find.byType(Scrollable).first,
      );
    }
    await tester.ensureVisible(find.byKey(Key(key)));
    await tester.pumpAndSettle();
    await tester.tap(find.byKey(Key(key)));
    await tester.runAsync(() => Future<void>.delayed(Duration.zero));
    await tester.pumpAndSettle();
  }

  Future<AppLocale> locale(WidgetTester tester) async {
    final finder = find.byKey(const Key('setup_locale'));
    await tester.scrollUntilVisible(
      finder,
      100,
      scrollable: find.byType(Scrollable).first,
    );
    return tester.widget<SegmentedButton<AppLocale>>(finder).selected.single;
  }

  for (final scale in [1.0, 2.0]) {
    testWidgets('interrupteur activé : ASVAB au lycée, en anglais (×$scale)',
        (tester) async {
      FeatureFlags.debugAsvabEnabled = true;
      await open(tester, scale);
      // Le profil autonome démarre en 15–18 ans.
      await tap(tester, 'setup_age_HIGH_15_18');
      expect(find.byKey(const Key('track_CORE')), findsOneWidget);
      expect(find.byKey(const Key('track_ASVAB')), findsOneWidget);
      // Mode GT (TA.3) : parcours AFCT présent dans le seed.
      expect(find.byKey(const Key('track_AFCT')), findsOneWidget);

      await tap(tester, 'track_ASVAB');
      expect(find.byKey(const Key('track_info')), findsOneWidget);
      expect(await locale(tester), AppLocale.en);
      expect(tester.takeException(), isNull);

      await tap(tester, 'setup_age_MIDDLE_11_14');
      expect(find.byKey(const Key('track_ASVAB')), findsNothing);
      await unmountScreen(tester);
    });
  }

  testWidgets('APK du pilote (interrupteur absent) : aucun choix de parcours',
      (tester) async {
    await open(tester, 1);
    await tap(tester, 'setup_age_HIGH_15_18');
    expect(find.byKey(const Key('track_ASVAB')), findsNothing);
    expect(find.byKey(const Key('track_CORE')), findsNothing);
    await unmountScreen(tester);
  });
}
