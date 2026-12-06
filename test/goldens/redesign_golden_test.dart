import 'dart:io';
import 'dart:math';

import 'package:drift/drift.dart' show Value;
import 'package:flutter/material.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:omnilearn_engine/core/content/seed/seed_bundle.dart';
import 'package:omnilearn_engine/core/content/seed/seed_importer.dart';
import 'package:omnilearn_engine/core/database/app_database.dart';
import 'package:omnilearn_engine/core/theme/age_style.dart';
import 'package:omnilearn_engine/core/theme/omni_theme_data.dart';
import 'package:omnilearn_engine/features/early/presentation/early_activity_screen.dart';
import 'package:omnilearn_engine/features/lesson/presentation/concept_lesson_screen.dart';
import 'package:omnilearn_engine/features/profiles/presentation/learner_home_screen.dart';
import 'package:omnilearn_engine/features/profiles/presentation/profile_selection_screen.dart';

import '../helpers/app_harness.dart';
import '../helpers/content_fixtures.dart';
import '../helpers/omni_fonts.dart';
import '../helpers/screen_harness.dart';
import '../helpers/test_database.dart';

/// T7.2 : écrans refondus (sélection des profils, « Mon parcours »,
/// micro-leçon) dans chaque ambiance, clair et sombre, à 360 dp, texte ×1
/// et ×2 sans débordement ; audit d'accessibilité (cibles, libellés,
/// contraste AA) à texte ×1 ; goldens à texte ×2.
void main() {
  late AppDatabase db;

  /// Un profil par ambiance (Éveil, Primaire, Collège, Lycée).
  const profiles = {
    AgeStyle.eveil: ('lou', AgeBand.early3to5),
    AgeStyle.primary: ('ana', AgeBand.primary6to10),
    AgeStyle.middle: ('noe', AgeBand.middle11to14),
    AgeStyle.mature: ('zoe', AgeBand.high15to18),
  };

  setUpAll(loadOmniFonts);

  setUp(() async {
    db = openTestDatabase();
    await SeedImporter(db).import(
      SeedBundle.parse(
        curriculumJson: File(SeedAssets.curriculum).readAsStringSync(),
        glossaryJson: File(SeedAssets.glossary).readAsStringSync(),
      ),
    );
    final names = {'lou': 'Lou', 'ana': 'Ana', 'noe': 'Noé', 'zoe': 'Zoé'};
    for (final (id, band) in profiles.values) {
      final early = band == AgeBand.early3to5;
      await insertProfile(
        db,
        id: id,
        name: names[id]!,
        ageBand: band,
        role: early ? LearnerRole.early : LearnerRole.learner,
        dailyLimitMinutes: early ? 10 : 30,
      );
      if (early) continue;
      // Un concept maîtrisé, un en cours ; un devoir du tuteur.
      for (final (concept, pct) in [
        ('frac_represent', 92.0),
        ('frac_equivalent', 45.0),
      ]) {
        await db.into(db.reviewStates).insert(
              ReviewStatesCompanion.insert(
                profileId: id,
                conceptId: concept,
                proceduralMasteryPct: Value(pct),
                conceptualMasteryPct: Value(pct),
              ),
            );
      }
      await db.customStatement(
        'UPDATE learner_profiles SET assigned_concept_ids_json = '
        '\'["frac_compare"]\' WHERE profile_id = \'$id\'',
      );
    }
  });

  tearDown(() => db.close());

  Future<void> check(
    WidgetTester tester, {
    required Widget home,
    required AgeStyle style,
    required Brightness brightness,
    required double scale,
    String? golden,
  }) async {
    final semantics = tester.ensureSemantics();
    tester.platformDispatcher.textScaleFactorTestValue = scale;
    addTearDown(tester.platformDispatcher.clearTextScaleFactorTestValue);
    await pumpProviderScreen(
      tester,
      [
        ...testOverrides(db),
        earlyRandomProvider.overrideWithValue(Random(3)),
      ],
      home,
      theme: buildOmniTheme(style, brightness),
      viewSize: const Size(360, 800),
      devicePixelRatio: 2,
      settle: false,
    );
    for (var i = 0; i < 4; i++) {
      await tester.runAsync(() => Future<void>.delayed(Duration.zero));
      await tester.pump(const Duration(milliseconds: 300));
    }
    expect(tester.takeException(), isNull);
    // T7.3 : audit d'accessibilité dans chaque ambiance, clair et sombre.
    if (scale == 1.0) {
      await expectLater(tester, meetsGuideline(androidTapTargetGuideline));
      await expectLater(tester, meetsGuideline(iOSTapTargetGuideline));
      await expectLater(tester, meetsGuideline(labeledTapTargetGuideline));
      await expectLater(tester, meetsGuideline(textContrastGuideline));
    }
    if (golden != null) {
      await expectLater(
        find.byType(MaterialApp),
        matchesGoldenFile('goldens/$golden.png'),
      );
    }
    semantics.dispose();
    await unmountScreen(tester);
  }

  for (final brightness in Brightness.values) {
    for (final scale in [1.0, 2.0]) {
      final suffix = '${brightness.name}_x${scale.toInt()}';
      final golden = scale == 2.0;

      testWidgets('sélection des profils — $suffix', (tester) async {
        await check(
          tester,
          home: const ProfileSelectionScreen(),
          style: AgeStyle.mature,
          brightness: brightness,
          scale: scale,
          golden: golden ? 'selection_$suffix' : null,
        );
      });

      for (final MapEntry(key: style, value: (id, _)) in profiles.entries) {
        testWidgets('accueil ${style.name} — $suffix', (tester) async {
          await check(
            tester,
            home: LearnerHomeScreen(profileId: id),
            style: style,
            brightness: brightness,
            scale: scale,
            golden: golden ? 'home_${style.name}_$suffix' : null,
          );
        });
        if (style == AgeStyle.eveil) continue;
        testWidgets('leçon ${style.name} — $suffix', (tester) async {
          await check(
            tester,
            home: ConceptLessonScreen(
              profileId: id,
              conceptId: 'frac_equivalent',
            ),
            style: style,
            brightness: brightness,
            scale: scale,
            golden: golden ? 'lesson_${style.name}_$suffix' : null,
          );
        });
      }
    }
  }
}
