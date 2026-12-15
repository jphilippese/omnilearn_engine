import 'package:drift/drift.dart' hide isNull;
import 'package:flutter_test/flutter_test.dart';
import 'package:omnilearn_engine/core/config/feature_flags.dart';
import 'package:omnilearn_engine/core/content/misconception_ids.dart';
import 'package:omnilearn_engine/core/content/seed/seed_importer.dart';
import 'package:omnilearn_engine/core/database/app_database.dart';
import 'package:omnilearn_engine/features/assessment/data/assessment_repository.dart';
import 'package:omnilearn_engine/features/session/data/learning_repository.dart';

import '../../core/content/seed_test.dart'
    show itemById, mutate, parseSeed, rejectedWith;
import '../../helpers/content_fixtures.dart';
import '../../helpers/test_database.dart';

/// Parcours ASVAB **fictif** (données de test, pas du contenu) : un concept
/// réservé en anglais seul, un item clavier, une question de test blanc et
/// une inéquation. Sert à prouver le socle de TA.1a.
void addFixture(Map<String, dynamic> j) {
  stripAsvab(j);
  (j['concepts'] as List).add({
    'id': 'tst_track_only',
    'order': 900,
    'gradeBand': 'HIGH_15_18',
    'exclusiveTrack': 'ASVAB',
    'name': {'en': 'Track-only test concept', 'fr': 'Concept de test réservé'},
    'prerequisites': ['percent'],
  });
  j['tracks'] = [
    {
      'id': 'ASVAB',
      'concepts': ['percent', 'tst_track_only'],
    },
  ];
  (j['misconceptions'] as List).add({
    'id': MisconceptionIds.inequalityNoFlip,
    'remediationConcept': 'tst_track_only',
    'description': {'en': 'Test description.'},
    'learnerHints': {
      'en': ['Test hint 1.', 'Test hint 2.', 'Test hint 3.'],
    },
    'tutorQuestion': {'en': 'Test question?'},
  });
  Map<String, dynamic> item(
    String id,
    String template,
    String purpose,
    Map<String, dynamic> params,
    Map<String, dynamic> answer, [
    List<Map<String, dynamic>> steps = const [],
  ]) =>
      {
        'id': id,
        'concept': 'tst_track_only',
        'template': template,
        'purpose': purpose,
        'prompt': {'en': 'Test prompt $id.'},
        'glossary': <String>[],
        'params': params,
        'answer': answer,
        'license': 'INTERNAL_ORIGINAL',
        'source': 'test-fixture',
        'reviewStatus': 'draft',
        'steps': steps,
      };
  (j['items'] as List).addAll([
    item('tst_nr_practice', 'NUMERIC_RESPONSE', 'PRACTICE', {
      'compute': '1200 * 0.05 * 3',
      'distractors': [
        {'value': '60', 'misconception': MisconceptionIds.inequalityNoFlip},
      ],
    }, {
      'value': '180',
    }),
    item('tst_nr_placement', 'NUMERIC_RESPONSE', 'PLACEMENT', {
      'compute': '2 + 2',
    }, {
      'value': '4',
    }),
    item('tst_nr_mock', 'NUMERIC_RESPONSE', 'MOCK_TEST', {
      'compute': 'pi * 3^2',
      'distractors': [
        {'value': '6*pi'},
        {'value': '3*pi'},
        {'value': '18*pi'},
      ],
    }, {
      'value': '9*pi',
    }),
    item('tst_ineq', 'STEP_SOLVER', 'PRACTICE', {
      'a': '-2',
      'b': '4',
      'c': '10',
      'relation': '<',
    }, {
      'value': '-3',
      'relation': '>',
    }, [
      {
        'id': 's1',
        'blocks': {'op': 'sub', 'operand': '4', 'result': '6'},
      },
      {
        'id': 's2',
        'blocks': {'op': 'div', 'operand': '-2', 'result': '-3'},
        'misconceptions': [MisconceptionIds.inequalityNoFlip],
      },
    ]),
  ]);
}

/// Retire le vrai module ASVAB (TA.1b) du seed : le socle se teste seul.
void stripAsvab(Map<String, dynamic> j) {
  final exclusive = {
    for (final c in (j['concepts'] as List).cast<Map<String, dynamic>>())
      if (c['exclusiveTrack'] != null) c['id'],
  };
  (j['concepts'] as List).removeWhere(
    (c) => exclusive.contains((c as Map<String, dynamic>)['id']),
  );
  (j['items'] as List).removeWhere((i) {
    final item = i as Map<String, dynamic>;
    return exclusive.contains(item['concept']) ||
        item['purpose'] == 'MOCK_TEST';
  });
  (j['misconceptions'] as List).removeWhere(
    (m) => exclusive.contains(
      (m as Map<String, dynamic>)['remediationConcept'],
    ),
  );
  j.remove('tracks');
}

String Function(String) fixture([void Function(Map<String, dynamic>)? edit]) =>
    mutate((j) {
      addFixture(j);
      edit?.call(j);
    });

Map<String, dynamic> conceptById(Map<String, dynamic> j, String id) =>
    (j['concepts'] as List)
        .cast<Map<String, dynamic>>()
        .firstWhere((c) => c['id'] == id);

void main() {
  group('Interrupteur OMNI_ENABLE_ASVAB', () {
    tearDown(() => FeatureFlags.debugAsvabEnabled = null);

    test(
        'désactivé par défaut : fil principal seul, profil ASVAB ramené à CORE',
        () {
      // Le build de test, comme l'APK du pilote, est compilé sans
      // `--dart-define=OMNI_ENABLE_ASVAB=true`.
      expect(const bool.fromEnvironment('OMNI_ENABLE_ASVAB'), isFalse);
      expect(FeatureFlags.asvabEnabled, isFalse);
      expect(FeatureFlags.selectableTracks, [LearningTrack.core]);
      expect(
        FeatureFlags.effectiveTrack(LearningTrack.asvab),
        LearningTrack.core,
      );
    });

    test('activé : parcours dédiés proposés', () {
      FeatureFlags.debugAsvabEnabled = true;
      expect(FeatureFlags.selectableTracks, LearningTrack.values);
      expect(
        FeatureFlags.effectiveTrack(LearningTrack.asvab),
        LearningTrack.asvab,
      );
    });

    test('sans le module, le seed n\'a aucun parcours dédié', () {
      final seed = parseSeed(editCurriculum: mutate(stripAsvab));
      expect(seed.trackConcepts, isEmpty);
      expect(seed.concepts.where((c) => c.exclusiveTrack != null), isEmpty);
      expect(
        seed.items.where(
          (i) =>
              i.template == ItemTemplate.numericResponse ||
              i.itemPurpose == ItemPurpose.mockTest,
        ),
        isEmpty,
      );
    });
  });

  group('SeedBundle : parcours dédiés et gabarits du Sprint A', () {
    test('parcours fictif accepté : anglais seul pour le concept réservé', () {
      final seed = parseSeed(editCurriculum: fixture());
      final concept =
          seed.concepts.firstWhere((c) => c.conceptId == 'tst_track_only');
      expect(concept.exclusiveTrack, LearningTrack.asvab);
      expect(
        seed.trackConcepts
            .map((r) => (r.trackId, r.conceptId, r.sequenceOrder)),
        [
          (LearningTrack.asvab, 'percent', 0),
          (LearningTrack.asvab, 'tst_track_only', 1),
        ],
      );
      expect(
        seed.items.where((i) => i.conceptId == 'tst_track_only'),
        hasLength(4),
      );
    });

    test('rejets', () {
      // Nom du concept : EN + FR toujours exigés.
      expect(
        () => parseSeed(
          editCurriculum: fixture(
            (j) =>
                (conceptById(j, 'tst_track_only')['name'] as Map).remove('fr'),
          ),
        ),
        rejectedWith('traduction "fr" manquante'),
      );
      // Concept réservé absent de son parcours.
      expect(
        () => parseSeed(
          editCurriculum: fixture(
            (j) => j['tracks'] = [
              {
                'id': 'ASVAB',
                'concepts': ['percent'],
              },
            ],
          ),
        ),
        rejectedWith('absent du parcours'),
      );
      // Le fil principal n'est pas un parcours dédié.
      expect(
        () => parseSeed(
          editCurriculum: fixture(
            (j) => (j['tracks'] as List).add({
              'id': 'CORE',
              'concepts': ['percent'],
            }),
          ),
        ),
        rejectedWith('tracks[1]'),
      );
      // Réponse déclarée ≠ réponse recalculée depuis l'expression.
      expect(
        () => parseSeed(
          editCurriculum: fixture(
            (j) => itemById(j, 'tst_nr_practice')['answer'] = {'value': '18'},
          ),
        ),
        rejectedWith('recalculée depuis params.compute'),
      );
      // Test blanc : exactement 3 distracteurs.
      expect(
        () => parseSeed(
          editCurriculum: fixture(
            (j) => ((itemById(j, 'tst_nr_mock')['params'] as Map)['distractors']
                    as List)
                .removeLast(),
          ),
        ),
        rejectedWith('MOCK_TEST'),
      );
      // Erreur type citée par un distracteur mais non déclarée.
      expect(
        () => parseSeed(
          editCurriculum: fixture(
            (j) => (j['misconceptions'] as List).removeLast(),
          ),
        ),
        rejectedWith('erreur type non déclarée MC_INEQUALITY_NO_FLIP'),
      );
      // Inéquation : le sens de la réponse est vérifié.
      expect(
        () => parseSeed(
          editCurriculum: fixture(
            (j) => itemById(j, 'tst_ineq')['answer'] = {
              'value': '-3',
              'relation': '<',
            },
          ),
        ),
        rejectedWith('sens < ≠ >'),
      );
      // Licence non commerciale refusée.
      expect(
        () => parseSeed(
          editCurriculum: fixture(
            (j) => itemById(j, 'tst_nr_practice')['license'] = 'CC_BY_NC',
          ),
        ),
        rejectedWith('licence CC_BY_NC refusée'),
      );
      // Anglais seul refusé pour un item du fil principal.
      expect(
        () => parseSeed(
          editCurriculum: fixture(
            (j) => itemById(j, 'tst_nr_practice')['concept'] = 'percent',
          ),
        ),
        rejectedWith('traduction "fr" manquante'),
      );
    });
  });

  group('Pilote inchangé quand le contenu ASVAB est présent', () {
    late AppDatabase db;
    setUp(() => db = openTestDatabase());
    tearDown(() => db.close());

    test('parcours et positionnement du fil principal identiques', () async {
      Future<(List<String>, List<String>)> pilotView() async {
        final learning = LearningRepository(
          db,
          DateTime.now,
          allowDraftContent: true,
        );
        final assessment = AssessmentRepository(db, learning, DateTime.now);
        return (
          [
            for (final c in await learning.conceptPath('p1', AgeBand.adult))
              c.conceptId,
          ],
          await assessment.placementItemIds(AgeBand.adult),
        );
      }

      await insertProfile(db, ageBand: AgeBand.adult);
      await SeedImporter(db)
          .import(parseSeed(editCurriculum: mutate(stripAsvab)));
      final before = await pilotView();

      await SeedImporter(db).import(parseSeed(editCurriculum: fixture()));
      expect(await db.select(db.trackConcepts).get(), hasLength(2));
      final after = await pilotView();
      expect(after.$1, before.$1);
      expect(after.$1, isNot(contains('tst_track_only')));
      expect(after.$2, before.$2);
      expect(after.$2, isNot(contains('tst_nr_placement')));

      // Les items de test blanc ne sont jamais proposés en pratique.
      final learning =
          LearningRepository(db, DateTime.now, allowDraftContent: true);
      expect(
        (await learning.playableItems('tst_track_only')).map((i) => i.itemId),
        unorderedEquals(['tst_nr_practice', 'tst_ineq']),
      );
      final profile = await db.select(db.learnerProfiles).getSingle();
      expect(profile.learningTrack, LearningTrack.core);
      await (db.update(db.learnerProfiles)).write(
        const LearnerProfilesCompanion(
          learningTrack: Value(LearningTrack.asvab),
        ),
      );
      expect(
        FeatureFlags.effectiveTrack(
          (await db.select(db.learnerProfiles).getSingle()).learningTrack,
        ),
        LearningTrack.core,
      );
    });
  });
}
