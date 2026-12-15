import 'dart:convert';
import 'dart:io';

import 'package:flutter_test/flutter_test.dart';
import 'package:omnilearn_engine/core/content/glossary.dart';
import 'package:omnilearn_engine/core/content/misconception_ids.dart';
import 'package:omnilearn_engine/core/content/seed/seed_bundle.dart';
import 'package:omnilearn_engine/core/content/seed/seed_importer.dart';
import 'package:omnilearn_engine/core/database/app_database.dart';
import 'package:omnilearn_engine/features/session/data/learning_repository.dart';
import 'package:omnilearn_engine/features/session/domain/learning_item.dart';

import '../../helpers/content_fixtures.dart';
import '../../helpers/test_database.dart';

String readAsset(String path) => File(path).readAsStringSync();

SeedBundle parseSeed({
  String Function(String)? editCurriculum,
  String Function(String)? editGlossary,
}) {
  var curriculum = readAsset(SeedAssets.curriculum);
  var glossary = readAsset(SeedAssets.glossary);
  if (editCurriculum != null) curriculum = editCurriculum(curriculum);
  if (editGlossary != null) glossary = editGlossary(glossary);
  return SeedBundle.parse(curriculumJson: curriculum, glossaryJson: glossary);
}

/// Modifie le JSON du curriculum via une fonction sur la structure décodée.
String Function(String) mutate(void Function(Map<String, dynamic>) edit) =>
    (text) {
      final json = jsonDecode(text) as Map<String, dynamic>;
      edit(json);
      return jsonEncode(json);
    };

Map<String, dynamic> itemById(Map<String, dynamic> json, String id) =>
    (json['items'] as List<dynamic>)
        .cast<Map<String, dynamic>>()
        .firstWhere((i) => i['id'] == id);

Matcher rejectedWith(String fragment) => throwsA(
      isA<SeedValidationException>().having(
        (e) => e.errors.join('\n'),
        'errors',
        contains(fragment),
      ),
    );

void main() {
  group('seed embarqué (assets/seed)', () {
    late SeedBundle seed;
    setUpAll(() => seed = parseSeed());

    test('valide : fil des fractions jusqu\'à la stœchiométrie et au SAT', () {
      // Fil principal : les concepts réservés au module ASVAB (TA.1b) sont
      // contrôlés à part (asvab_content_test).
      final core = seed.concepts.where((c) => c.exclusiveTrack == null);
      expect(
        core.map((c) => c.conceptId),
        [
          'frac_represent',
          'frac_equivalent',
          'frac_compare',
          'frac_simplify',
          'frac_add_like',
          'frac_add',
          'frac_multiply_whole',
          'frac_decimal',
          'frac_add_to_one',
          'frac_word_problems',
          'ratio_proportion',
          'unit_rate',
          'percent',
          'ratio_scale',
          'percent_change',
          'eq_one_step',
          'eq_two_step',
          'eq_negative',
          'eq_fraction_coeff',
          'eq_word_problems',
          'slope_proportional',
          'linear_function',
          'system_substitution',
          'unit_conversion',
          'unit_speed',
          'density',
          'area_conversion',
          'volume_conversion',
          'powers_of_ten',
          'mole_mass',
          'molar_mass_other',
          'formula_rearrange',
          'molarity',
          'equation_balancing',
          'stoichiometry',
          'limiting_reagent',
          'percent_yield',
          'dilution',
          'sat_rates',
          'ideal_gas',
          'sat_linear',
          'balancing_more',
          'sat_percent',
          'sat_systems',
          'sat_units',
        ],
      );
      expect(seed.items.length, greaterThanOrEqualTo(180));
      // Chaque concept : ≥ 2 items de pratique, un pré-test, un post-test
      // et un rappel J+7 (T3.4).
      for (final c in seed.concepts) {
        final purposes = [
          for (final i in seed.items)
            if (i.conceptId == c.conceptId) i.itemPurpose,
        ];
        expect(
          purposes.where((p) => p == ItemPurpose.practice).length,
          greaterThanOrEqualTo(2),
          reason: c.conceptId,
        );
        for (final p in [
          ItemPurpose.preTest,
          ItemPurpose.postTest,
          ItemPurpose.jPlus7,
        ]) {
          expect(purposes, contains(p), reason: '${c.conceptId} $p');
        }
      }
      // Positionnement : au moins un item par tranche d'âge (hors Éveil).
      final placementBands = {
        for (final i in seed.items)
          if (i.itemPurpose == ItemPurpose.placement)
            seed.concepts
                .firstWhere((c) => c.conceptId == i.conceptId)
                .gradeBand,
      };
      expect(
        placementBands,
        {'PRIMARY_6_10', 'MIDDLE_11_14', 'HIGH_15_18'},
      );
      expect(seed.items.map((i) => i.template).toSet(), {
        ItemTemplate.fractionModel,
        ItemTemplate.stepSolver,
        ItemTemplate.dimensionalAnalysisBuilder,
        ItemTemplate.formulaRebuilder,
        ItemTemplate.dynamicBalancer,
        // Module ASVAB (TA.1b) : jamais servi dans le fil principal.
        ItemTemplate.numericResponse,
      });
      expect(
        seed.items.where(
          (i) =>
              i.conceptId == 'mole_mass' &&
              i.itemPurpose == ItemPurpose.practice,
        ),
        hasLength(3),
      );
      // Toutes les erreurs types connues des moteurs ont indices et
      // question tuteur ; celles du fil principal y renvoient.
      expect(
        seed.misconceptions.map((m) => m.misconceptionId).toSet(),
        MisconceptionIds.all,
      );
      final coreIds = core.map((c) => c.conceptId).toSet();
      expect(
        {
          for (final m in seed.misconceptions)
            if (coreIds.contains(m.remediationConceptId)) m.misconceptionId,
        },
        MisconceptionIds.core,
      );
    });

    test('textes EN + FR partout, ES structurel', () {
      // Le module ASVAB (concepts réservés) est en anglais seul.
      final exclusive = {
        for (final c in seed.concepts)
          if (c.exclusiveTrack != null) c.conceptId,
      };
      for (final row in seed.items) {
        if (exclusive.contains(row.conceptId)) continue;
        final prompt = LearningItem.decodeI18n(row.promptI18nJson);
        expect(prompt.keys, containsAll(['en', 'fr']), reason: row.itemId);
      }
      for (final c in seed.concepts) {
        expect(LearningItem.decodeI18n(c.nameI18nJson).keys,
            containsAll(['en', 'fr', 'es']));
      }
      expect(seed.glossary, hasLength(38));
      for (final g in seed.glossary) {
        final t = GlossaryTranslations.decode(g.translationsJson);
        expect(t.entries.keys, containsAll(AppLocale.values));
        // Espagnol non relu : repli anglais (développement).
        expect(
          t.forLocale(AppLocale.es, allowDraft: true)!.title,
          t.forLocale(AppLocale.en, allowDraft: true)!.title,
        );
      }
    });

    test('licences autorisées uniquement, relecteurs tracés', () {
      expect(
        seed.items.map((i) => i.licenseType).toSet(),
        {LicenseType.internalOriginal},
      );
      // Un item relu garde la trace de son relecteur (TP.1).
      for (final item in seed.items) {
        expect(
          seed.itemReviewers.containsKey(item.itemId),
          item.reviewStatus.isChecked,
          reason: item.itemId,
        );
      }
    });

    test('TP.1 : seul un humain fait passer le contenu en relu', () {
      // Décision du 13 déc. 2026 : tout le contenu signé est revenu en draft
      // ; Philippe le repasse lui-même en founder_checked.
      for (final item in seed.items) {
        expect(
          item.reviewStatus == ReviewStatus.draft ||
              seed.itemReviewers[item.itemId]!.isNotEmpty,
          isTrue,
          reason: item.itemId,
        );
      }
    });
  });

  group('validation du seed : rejets', () {
    test('licence CC_BY_SA', () {
      expect(
        () => parseSeed(
          editCurriculum: mutate(
            (j) => itemById(j, 'eq_one_step_001')['license'] = 'CC-BY-SA',
          ),
        ),
        rejectedWith('licence CC_BY_SA refusée'),
      );
    });

    test('traduction FR manquante', () {
      expect(
        () => parseSeed(
          editCurriculum: mutate(
            (j) => (itemById(j, 'frac_add_001')['prompt'] as Map).remove('fr'),
          ),
        ),
        rejectedWith('traduction "fr" manquante'),
      );
    });

    test('réponse incohérente avec le moteur', () {
      expect(
        () => parseSeed(
          editCurriculum: mutate(
            (j) => itemById(j, 'mole_mass_001')['answer'] = {'value': '23.4'},
          ),
        ),
        rejectedWith('items['),
      );
      expect(
        () => parseSeed(
          editCurriculum: mutate(
            (j) => itemById(j, 'eq_two_step_001')['answer'] = {'value': '6'},
          ),
        ),
        rejectedWith('réponse 6 ≠ 5'),
      );
    });

    test('terme de glossaire ou erreur type inconnus', () {
      expect(
        () => parseSeed(
          editCurriculum: mutate(
            (j) => itemById(j, 'frac_add_001')['glossary'] = ['nope'],
          ),
        ),
        rejectedWith('terme de glossaire inconnu nope'),
      );
      expect(
        () => parseSeed(
          editCurriculum: mutate(
            (j) => ((itemById(j, 'eq_one_step_001')['steps'] as List).first
                as Map)['misconceptions'] = ['MC_NOPE'],
          ),
        ),
        rejectedWith('erreur type non déclarée MC_NOPE'),
      );
    });

    test('prérequis placé après le concept sur le fil', () {
      expect(
        () => parseSeed(
          editCurriculum: mutate(
            (j) => ((j['concepts'] as List).first as Map)['prerequisites'] = [
              'mole_mass',
            ],
          ),
        ),
        rejectedWith('placé après'),
      );
    });
  });

  group('import en base', () {
    late AppDatabase db;
    setUp(() => db = openTestDatabase());
    tearDown(() => db.close());

    test('idempotent, graphe de prérequis et items jouables', () async {
      final seed = parseSeed();
      final importer = SeedImporter(db);
      await importer.import(seed);
      await importer.import(seed);

      expect(
        seed.concepts.where((c) => c.exclusiveTrack == null),
        hasLength(45),
      );
      expect(
        await db.select(db.concepts).get(),
        hasLength(seed.concepts.length),
      );
      expect(await db.select(db.items).get(), hasLength(seed.items.length));
      expect(await db.select(db.itemSteps).get(), hasLength(seed.steps.length));
      expect(await db.select(db.glossaryTerms).get(), hasLength(38));
      expect(
        await db.select(db.misconceptions).get(),
        hasLength(seed.misconceptions.length),
      );

      final prereqs = await db.conceptGraphDao.allPrerequisites('mole_mass');
      expect(
        prereqs.map((c) => c.conceptId),
        containsAll(['frac_equivalent', 'ratio_proportion', 'unit_conversion']),
      );

      final repo = LearningRepository(db, DateTime.now);
      for (final row in seed.items) {
        expect(await repo.loadItem(row.itemId), isNotNull, reason: row.itemId);
      }
    });

    test('parcours par tranche d\'âge et prérequis conseillés', () async {
      await SeedImporter(db).import(parseSeed());
      await insertProfile(db, ageBand: AgeBand.middle11to14);
      final repo = LearningRepository(db, DateTime.now);

      final middle = await repo.conceptPath('p1', AgeBand.middle11to14);
      expect(middle.map((c) => c.conceptId), isNot(contains('mole_mass')));
      expect(middle.first.conceptId, 'frac_represent');
      expect(middle.first.missingPrerequisites, isEmpty);
      final eq = middle.firstWhere((c) => c.conceptId == 'eq_two_step');
      expect(eq.missingPrerequisites.single.conceptId, 'eq_one_step');
      expect(eq.nameFor(AppLocale.fr), 'Équations à deux étapes');

      final high = await repo.conceptPath('p1', AgeBand.high15to18);
      expect(high.last.conceptId, 'sat_units');
      expect(high.map((c) => c.conceptId), contains('mole_mass'));
      expect(
        await repo.practiceItemIds('p1', 'mole_mass'),
        ['mole_mass_001', 'mole_mass_002', 'mole_mass_003'],
      );
    });
  });
}
