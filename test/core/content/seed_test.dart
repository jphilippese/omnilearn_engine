import 'dart:convert';
import 'dart:io';

import 'package:flutter_test/flutter_test.dart';
import 'package:omnilearn_engine/core/content/glossary.dart';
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

    test('valide : fil des fractions jusqu\'aux moles de NaCl', () {
      expect(
        seed.concepts.map((c) => c.conceptId),
        [
          'frac_represent',
          'frac_equivalent',
          'frac_add',
          'ratio_proportion',
          'eq_one_step',
          'eq_two_step',
          'unit_conversion',
          'mole_mass',
        ],
      );
      for (final c in seed.concepts) {
        expect(
          seed.items.where((i) => i.conceptId == c.conceptId),
          isNotEmpty,
          reason: c.conceptId,
        );
      }
      expect(seed.items.map((i) => i.template).toSet(), {
        ItemTemplate.fractionModel,
        ItemTemplate.stepSolver,
        ItemTemplate.dimensionalAnalysisBuilder,
      });
      expect(
        seed.items.where((i) => i.itemId.startsWith('mole_mass')),
        hasLength(3),
      );
    });

    test('textes EN + FR partout, ES structurel', () {
      for (final row in seed.items) {
        final prompt = LearningItem.decodeI18n(row.promptI18nJson);
        expect(prompt.keys, containsAll(['en', 'fr']), reason: row.itemId);
      }
      for (final c in seed.concepts) {
        expect(LearningItem.decodeI18n(c.nameI18nJson).keys,
            containsAll(['en', 'fr', 'es']));
      }
      expect(seed.glossary, hasLength(14));
      for (final g in seed.glossary) {
        final t = GlossaryTranslations.decode(g.translationsJson);
        expect(t.entries.keys, containsAll(AppLocale.values));
        // Espagnol non relu : repli anglais.
        expect(
            t.forLocale(AppLocale.es).title, t.forLocale(AppLocale.en).title);
      }
    });

    test('licences autorisées uniquement, contenu en brouillon à signer', () {
      expect(
        seed.items.map((i) => i.licenseType).toSet(),
        {LicenseType.internalOriginal},
      );
      expect(
        seed.items.map((i) => i.reviewStatus).toSet(),
        {ReviewStatus.draft},
      );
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

      expect(await db.select(db.concepts).get(), hasLength(8));
      expect(await db.select(db.items).get(), hasLength(seed.items.length));
      expect(await db.select(db.itemSteps).get(), hasLength(seed.steps.length));
      expect(await db.select(db.glossaryTerms).get(), hasLength(14));
      expect(await db.select(db.misconceptions).get(), hasLength(5));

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
      expect(high.last.conceptId, 'mole_mass');
      expect(
        await repo.practiceItemIds('p1', 'mole_mass'),
        ['mole_mass_001', 'mole_mass_002', 'mole_mass_003'],
      );
    });
  });
}
