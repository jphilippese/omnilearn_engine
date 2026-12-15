import 'dart:io';
import 'dart:math';

import 'package:flutter/material.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:omnilearn_engine/core/content/seed/seed_bundle.dart';
import 'package:omnilearn_engine/core/content/seed/seed_importer.dart';
import 'package:omnilearn_engine/core/database/app_database.dart';
import 'package:omnilearn_engine/features/classroom/presentation/assign_concepts_screen.dart';
import 'package:omnilearn_engine/features/early/domain/early_activity.dart';
import 'package:omnilearn_engine/features/early/presentation/early_activity_screen.dart';
import 'package:omnilearn_engine/features/mock_test/presentation/mock_test_hub_screen.dart';
import 'package:omnilearn_engine/features/onboarding/presentation/onboarding_screen.dart';
import 'package:omnilearn_engine/features/onboarding/presentation/quick_profile_setup_screen.dart';
import 'package:omnilearn_engine/features/parent/presentation/parent_dashboard_screen.dart';
import 'package:omnilearn_engine/features/parent/presentation/pin_screen.dart';
import 'package:omnilearn_engine/features/profiles/presentation/learner_home_screen.dart';
import 'package:omnilearn_engine/features/profiles/presentation/profile_selection_screen.dart';
import 'package:omnilearn_engine/features/progress/presentation/progress_screen.dart';
import 'package:omnilearn_engine/features/session/domain/session_plan.dart';
import 'package:omnilearn_engine/features/session/presentation/learning_session_screen.dart';

import '../helpers/app_harness.dart';
import '../helpers/content_fixtures.dart';
import '../helpers/screen_harness.dart';
import '../helpers/test_database.dart';

/// Contrôles d'accessibilité de Flutter (cibles ≥ 48 dp Android, ≥ 44 pt
/// iOS, libellés, contraste WCAG AA) sur les écrans principaux, à la
/// taille de texte normale puis agrandie ×2 (sans débordement).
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
    await insertProfile(db, ageBand: AgeBand.middle11to14);
    await insertProfile(
      db,
      id: 'early',
      name: 'Lou',
      role: LearnerRole.early,
      ageBand: AgeBand.early3to5,
      dailyLimitMinutes: 10,
    );
    // « Ma Classe » (T6.2) : un tuteur adulte et un devoir épinglé.
    await insertProfile(
      db,
      id: 'tutor',
      name: 'Awa',
      role: LearnerRole.tutor,
      ageBand: AgeBand.adult,
      tutoredProfileIds: ['p1'],
    );
    await db.customStatement(
      'UPDATE learner_profiles SET assigned_concept_ids_json = '
      '\'["eq_two_step"]\' WHERE profile_id = \'p1\'',
    );
  });

  Future<LearnerProfileRow> profile(WidgetTester tester, String id) async =>
      (await tester.runAsync(
        () => (db.select(db.learnerProfiles)
              ..where((p) => p.profileId.equals(id)))
            .getSingle(),
      ))!;

  final screens = <String, Future<Widget> Function(WidgetTester)>{
    'choix du mode': (_) async => const OnboardingScreen(),
    'profil autonome': (_) async =>
        const QuickProfileSetupScreen(mode: UsageMode.solo),
    'sélection des profils': (_) async => const ProfileSelectionScreen(),
    'Ma Classe (tuteur)': (_) async =>
        const LearnerHomeScreen(profileId: 'tutor'),
    'devoirs de la classe': (_) async =>
        const AssignConceptsScreen(tutorId: 'tutor'),
    'code PIN': (_) async => const PinScreen(mode: PinScreenMode.verify),
    'accueil apprenant': (_) async => const LearnerHomeScreen(profileId: 'p1'),
    'accueil Éveil': (_) async => const LearnerHomeScreen(profileId: 'early'),
    'Éveil : compter': (_) async => const EarlyActivityScreen(
        profileId: 'early', kind: EarlyActivityKind.count),
    'Éveil : comparer': (_) async => const EarlyActivityScreen(
        profileId: 'early', kind: EarlyActivityKind.compare),
    'Éveil : trier': (_) async => const EarlyActivityScreen(
        profileId: 'early', kind: EarlyActivityKind.sort),
    'espace parent': (_) async => const ParentDashboardScreen(),
    'tests blancs (ASVAB, TA.2)': (_) async =>
        const MockTestHubScreen(profileId: 'p1'),
    'progression': (t) async => ProgressScreen(profile: await profile(t, 'p1')),
    'séance (équation)': (_) async => LearningSessionScreen(
          profileId: 'p1',
          plan: SessionPlan(
            mode: SessionMode.practice,
            itemIds: const ['eq_two_step_001', 'unit_speed_001'],
          ),
        ),
  };

  for (final MapEntry(key: name, value: build) in screens.entries) {
    for (final scale in [1.0, 2.0]) {
      testWidgets('$name — texte ×$scale', (tester) async {
        final semantics = tester.ensureSemantics();
        tester.platformDispatcher.textScaleFactorTestValue = scale;
        addTearDown(tester.platformDispatcher.clearTextScaleFactorTestValue);
        final home = await build(tester);
        await pumpProviderScreen(
          tester,
          [
            ...testOverrides(db),
            earlyRandomProvider.overrideWithValue(Random(3)),
          ],
          home,
          settle: false,
        );
        await tester.pump(const Duration(milliseconds: 500));
        await tester.pump(const Duration(milliseconds: 500));
        expect(tester.takeException(), isNull);
        if (scale == 1.0) {
          await expectLater(tester, meetsGuideline(androidTapTargetGuideline));
          await expectLater(tester, meetsGuideline(iOSTapTargetGuideline));
          await expectLater(tester, meetsGuideline(labeledTapTargetGuideline));
          await expectLater(tester, meetsGuideline(textContrastGuideline));
        }
        semantics.dispose();
        await unmountScreen(tester);
      });
    }
  }

  tearDown(() => db.close());
}
