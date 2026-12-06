import 'dart:io';

import 'package:flutter/material.dart';
import 'package:flutter_localizations/flutter_localizations.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:omnilearn_engine/core/config/feature_flags.dart';
import 'package:omnilearn_engine/core/content/seed/seed_bundle.dart';
import 'package:omnilearn_engine/core/content/seed/seed_importer.dart';
import 'package:omnilearn_engine/core/database/app_database.dart';
import 'package:omnilearn_engine/core/l10n/l10n.dart';
import 'package:omnilearn_engine/features/profiles/presentation/learner_home_screen.dart';
import 'package:omnilearn_engine/features/session/app_session.dart';

import '../helpers/app_harness.dart';
import '../helpers/content_fixtures.dart';
import '../helpers/test_database.dart';
import '../helpers/widget_helpers.dart';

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

  Future<void> pumpHome(
    WidgetTester tester, {
    required AgeBand ageBand,
    AppLocale locale = AppLocale.fr,
  }) async {
    await insertProfile(db, ageBand: ageBand, locale: locale);
    tester.view.physicalSize = const Size(1200, 2800);
    tester.view.devicePixelRatio = 2.0;
    addTearDown(tester.view.reset);
    await tester.pumpWidget(
      ProviderScope(
        overrides: [
          ...testOverrides(db),
          activeProfileIdProvider.overrideWith((ref) => 'p1'),
        ],
        child: Consumer(
          builder: (context, ref, _) => MaterialApp(
            locale: toFlutterLocale(ref.watch(appLocaleProvider)),
            supportedLocales: AppLocalizations.supportedLocales,
            localizationsDelegates: const [
              AppLocalizations.delegate,
              GlobalMaterialLocalizations.delegate,
              GlobalWidgetsLocalizations.delegate,
              GlobalCupertinoLocalizations.delegate,
            ],
            home: const LearnerHomeScreen(profileId: 'p1'),
          ),
        ),
      ),
    );
    await tester.pumpAndSettle();
  }

  Future<void> dispose(WidgetTester tester) async {
    await tester.pumpWidget(const SizedBox.shrink());
    await tester.pump(const Duration(seconds: 1));
    await tester.runAsync(db.close);
  }

  testWidgets('collège (FR) : parcours, équation, glossaire', (tester) async {
    await pumpHome(tester, ageBand: AgeBand.middle11to14);
    expect(find.text('Mon parcours'), findsOneWidget);
    // Premier lancement : test de positionnement proposé (non bloquant).
    expect(find.byKey(const Key('start_placement')), findsOneWidget);
    expect(find.text('Fractions équivalentes'), findsOneWidget);
    await tester.scrollUntilVisible(find.text('Conversions d\'unités'), 300);
    expect(find.text('Conversions d\'unités'), findsOneWidget);
    expect(find.byKey(const Key('concept_mole_mass')), findsNothing);
    await tester.scrollUntilVisible(
      find.byKey(const Key('concept_hint_eq_one_step')),
      -300,
    );

    await tapKey(tester, 'concept_eq_one_step');
    await tester.pumpAndSettle();
    // Pré-test d'abord, sans indice.
    expect(find.text('Résous x − 4 = 9.'), findsOneWidget);
    expect(find.text('Activité 1/3'), findsOneWidget);
    expect(find.byKey(const Key('ss_hint')), findsNothing);
    await tapKey(tester, 'ss_op_add');
    await typeNumber(tester, '4');
    await tapKey(tester, 'ss_apply');
    await typeNumber(tester, '13');
    await tapKey(tester, 'ss_check');
    await tester.pumpAndSettle();
    await tapKey(tester, 'session_next');
    await tester.pumpAndSettle();

    // Concept nouveau : la micro-leçon s'ouvre après le pré-test (T5.3).
    expect(find.text('Carte 1 sur 3'), findsOneWidget);
    expect(find.textContaining('Une équation est une balance'), findsOneWidget);
    await finishLesson(tester);

    expect(find.text('Résous x + 7 = 12.'), findsOneWidget);
    expect(find.byKey(const Key('session_review_lesson')), findsOneWidget);
    expect(find.text('Activité 2/3'), findsOneWidget);

    await tapKey(tester, 'glossary_inverse_operation');
    await tester.pumpAndSettle();
    expect(find.text('Opération réciproque'), findsWidgets);
    expect(find.textContaining('la soustraction annule l\'addition'),
        findsOneWidget);
    await tester.tapAt(const Offset(20, 20));
    await tester.pumpAndSettle();

    // Indice de l'item (contenu FR du seed).
    await tapKey(tester, 'ss_hint');
    expect(find.text('1. Qu\'ajoute-t-on à x ?'), findsOneWidget);

    await tapKey(tester, 'ss_op_sub');
    await typeNumber(tester, '7');
    await tapKey(tester, 'ss_apply');
    await typeNumber(tester, '5');
    await tapKey(tester, 'ss_check');
    await tester.pumpAndSettle();
    expect(find.text('Résolu : x = 5'), findsOneWidget);
    expect(await db.select(db.attemptEvents).get(), hasLength(4));
    await dispose(tester);
  });

  testWidgets('lycée (EN) : 2.50 mol NaCl → 146 g NaCl', (tester) async {
    await pumpHome(tester, ageBand: AgeBand.high15to18, locale: AppLocale.en);
    await tester.scrollUntilVisible(find.text('Moles and grams (NaCl)'), 300);
    expect(find.text('Moles and grams (NaCl)'), findsOneWidget);

    await tapKey(tester, 'concept_mole_mass');
    await tester.pumpAndSettle();
    // Pré-test : 1.00 mol → 58.4 g (3 chiffres significatifs).
    expect(
      find.text('What is the mass of 1.00 mol of NaCl (M = 58.44 g/mol)?'),
      findsOneWidget,
    );
    await tapKey(tester, 'da_tray_nacl_molar_mass');
    await tapKey(tester, 'da_check_chain');
    await tester.pumpAndSettle();
    await typeNumber(tester, '58.4');
    await tapKey(tester, 'da_check_value');
    await tester.pumpAndSettle();
    expect(await db.select(db.reviewStates).get(), isEmpty);
    await tapKey(tester, 'session_next');
    await tester.pumpAndSettle();
    expect(find.text('Card 1 of 3'), findsOneWidget);
    expect(find.textContaining('The mole counts particles'), findsOneWidget);
    await finishLesson(tester);

    expect(
      find.text('What is the mass of 2.50 mol of sodium chloride '
          '(NaCl, M = 58.44 g/mol)?'),
      findsOneWidget,
    );

    await tapKey(tester, 'da_tray_nacl_molar_mass');
    await tapKey(tester, 'da_check_chain');
    await tester.pumpAndSettle();
    await typeNumber(tester, '146');
    await tapKey(tester, 'da_check_value');
    await tester.pumpAndSettle();
    expect(find.text('Excellent! Conversion complete.'), findsOneWidget);

    final review = await db.select(db.reviewStates).getSingle();
    expect(review.conceptId, 'mole_mass');
    expect(review.proceduralMasteryPct, 40);
    await dispose(tester);
  });

  /// Fait défiler la tuile jusqu'au milieu de l'écran, puis l'ouvre.
  Future<void> openConcept(WidgetTester tester, String id) async {
    final tile = find.byKey(Key('concept_$id'));
    await tester.scrollUntilVisible(tile, 300);
    // Centre la tuile (le bord de l'écran de test n'est pas touchable).
    final scroll =
        Scrollable.ensureVisible(tester.element(tile), alignment: 0.5);
    await tester.pumpAndSettle();
    await scroll;
    await tester.tap(tile);
    await tester.pumpAndSettle();
  }

  testWidgets('lycée (FR) : formule puis équation chimique, jouées en séance',
      (tester) async {
    await pumpHome(tester, ageBand: AgeBand.high15to18);

    await openConcept(tester, 'formula_rearrange');
    await tester.pumpAndSettle();
    expect(
      find.text("Moles à partir d'une masse : construis la formule de n."),
      findsOneWidget,
    );
    await tapKey(tester, 'fx_top_m');
    await tapKey(tester, 'fx_bottom_M');
    await tapKey(tester, 'fx_check');
    await tester.pumpAndSettle();
    expect(find.text('Bravo ! n = m / M'), findsOneWidget);
    await tapKey(tester, 'session_next');
    await tester.pumpAndSettle();
    expect(find.text('Carte 1 sur 3'), findsOneWidget);
    await finishLesson(tester);
    expect(
        find.text('Concentration d\'une solution : construis la formule '
            'de C.'),
        findsOneWidget);
    tester.state<NavigatorState>(find.byType(Navigator).first).pop();
    await tester.pumpAndSettle();

    await openConcept(tester, 'equation_balancing');
    await tester.pumpAndSettle();
    expect(find.text('Équilibre : H2 + O2 → H2O'), findsOneWidget);
    await tapKey(tester, 'db_plus_0');
    await tapKey(tester, 'db_plus_2');
    await tapKey(tester, 'db_check');
    await tester.pumpAndSettle();
    expect(find.text('Équilibrée ! 2 H2 + O2 → 2 H2O'), findsOneWidget);

    final steps = {
      for (final a in await db.select(db.attemptEvents).get())
        a.itemId: a.stepId,
    };
    expect(steps, {'formula_pre': 'formula', 'balance_pre': 'balance'});
    await dispose(tester);
  });

  testWidgets(
      'espagnol activé (OMNI_ENABLE_ES) : parcours, consigne, indice, '
      'glossaire replié sur l\'anglais', (tester) async {
    FeatureFlags.debugSpanishEnabled = true;
    addTearDown(() => FeatureFlags.debugSpanishEnabled = null);
    await pumpHome(tester, ageBand: AgeBand.middle11to14, locale: AppLocale.es);
    expect(find.text('Mi recorrido'), findsOneWidget);
    await tester.scrollUntilVisible(
      find.byKey(const Key('concept_hint_eq_one_step')),
      300,
    );
    await tapKey(tester, 'concept_eq_one_step');
    await tester.pumpAndSettle();
    expect(find.text('Resuelve x − 4 = 9.'), findsOneWidget);
    await tapKey(tester, 'ss_op_add');
    await typeNumber(tester, '4');
    await tapKey(tester, 'ss_apply');
    await typeNumber(tester, '13');
    await tapKey(tester, 'ss_check');
    await tester.pumpAndSettle();
    await tapKey(tester, 'session_next');
    await tester.pumpAndSettle();
    // Micro-leçon en espagnol (brouillon servi en debug).
    expect(find.text('Tarjeta 1 de 3'), findsOneWidget);
    expect(find.textContaining('Una ecuación es una balanza'), findsOneWidget);
    await finishLesson(tester);
    expect(find.text('Resuelve x + 7 = 12.'), findsOneWidget);

    // Indice de l'item en espagnol (contenu du seed).
    await tapKey(tester, 'ss_hint');
    expect(find.text('1. ¿Qué se le suma a x?'), findsOneWidget);

    // Glossaire : espagnol non relu → repli sur l'anglais.
    await tapKey(tester, 'glossary_inverse_operation');
    await tester.pumpAndSettle();
    expect(find.text('Inverse operation'), findsWidgets);
    await tester.tapAt(const Offset(20, 20));
    await tester.pumpAndSettle();
    await dispose(tester);
  });

  test('espagnol désactivé par défaut : repli sur l\'anglais', () {
    expect(FeatureFlags.spanishEnabled, isFalse);
    expect(effectiveLocale(AppLocale.es), AppLocale.en);
    FeatureFlags.debugSpanishEnabled = true;
    addTearDown(() => FeatureFlags.debugSpanishEnabled = null);
    expect(effectiveLocale(AppLocale.es), AppLocale.es);
  });
}
