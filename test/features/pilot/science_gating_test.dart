import 'dart:io';

import 'package:flutter_test/flutter_test.dart';
import 'package:omnilearn_engine/core/content/content_policy.dart';
import 'package:omnilearn_engine/core/content/review/content_review.dart';
import 'package:omnilearn_engine/core/content/seed/seed_bundle.dart';
import 'package:omnilearn_engine/core/content/seed/seed_importer.dart';
import 'package:omnilearn_engine/core/database/app_database.dart';
import 'package:omnilearn_engine/features/lesson/data/lesson_repository.dart';
import 'package:omnilearn_engine/features/session/data/learning_repository.dart';

import '../../helpers/content_fixtures.dart';
import '../../helpers/test_database.dart';

/// TP.4 — chimie du lycée désactivée en release tant qu'elle n'est pas
/// `expert_reviewed` par un enseignant de sciences.
void main() {
  final seed = SeedBundle.parse(
    curriculumJson: File(SeedAssets.curriculum).readAsStringSync(),
    glossaryJson: File(SeedAssets.glossary).readAsStringSync(),
  );
  const chemistry = ContentPolicy.scienceConceptIds;
  final day = DateTime(2026, 12, 13);

  test('liste : concepts existants, lycée, prérequis fermés', () {
    final byId = {for (final c in seed.concepts) c.conceptId: c};
    expect(chemistry, hasLength(11));
    for (final id in chemistry) {
      expect(byId[id]?.gradeBand, AgeBand.high15to18.code, reason: id);
    }
    // Aucun concept servi ne dépend d'un concept de chimie : rien ne
    // reste bloqué derrière un prérequis invisible.
    for (final dependency in seed.dependencies) {
      if (chemistry.contains(dependency.prerequisiteConceptId)) {
        expect(chemistry, contains(dependency.conceptId),
            reason: dependency.conceptId);
      }
    }
  });

  test('rapport : la chimie annonce la relecture par un enseignant', () {
    final report = ContentReview.report(seed, conceptId: 'stoichiometry');
    expect(report, contains('**Chimie (TP.4)**'));
    expect(
      ContentReview.report(seed, conceptId: 'sat_rates'),
      isNot(contains('Chimie (TP.4)')),
    );
  });

  group('release', () {
    late AppDatabase db;

    setUp(() async {
      db = openTestDatabase();
      await SeedImporter(db).import(seed);
      // Tout le contenu vérifié par le fondateur.
      await db.customStatement(
        "UPDATE items SET review_status = 'founder_checked'",
      );
      await db.customStatement(
        "UPDATE concepts SET lesson_review_status = 'founder_checked'",
      );
      await insertProfile(db, ageBand: AgeBand.high15to18);
    });
    tearDown(() => db.close());

    test('founder_checked ne suffit pas pour la chimie', () async {
      final release =
          LearningRepository(db, () => day, allowDraftContent: false);
      final lessons = LessonRepository(db, allowDraftContent: false);
      for (final id in chemistry) {
        expect(await release.playableItems(id), isEmpty, reason: id);
        expect(await lessons.lessonFor(id), isNull, reason: id);
      }
      expect(await lessons.conceptsWithLesson(),
          isNot(containsAll(chemistry.take(1))));
      final path = await release.conceptPath('p1', AgeBand.high15to18);
      final ids = path.map((c) => c.concept.conceptId).toSet();
      expect(ids.intersection(chemistry), isEmpty);
      // Le reste du lycée (SAT) et les maths restent servis.
      expect(ids, containsAll(['sat_rates', 'sat_linear', 'eq_two_step']));
      expect(await lessons.lessonFor('sat_rates'), isNotNull);
      for (final c in path) {
        expect(
          c.missingPrerequisites
              .map((p) => p.conceptId)
              .toSet()
              .intersection(chemistry),
          isEmpty,
          reason: c.concept.conceptId,
        );
      }

      // Développement : la chimie reste jouable pour la relecture.
      final debug = LearningRepository(db, () => day);
      expect(await debug.playableItems('stoichiometry'), isNotEmpty);
    });

    test('expert_reviewed par un enseignant : la chimie est servie', () async {
      await db.customStatement(
        "UPDATE items SET review_status = 'expert_reviewed' "
        "WHERE concept_id = 'stoichiometry'",
      );
      await db.customStatement(
        "UPDATE concepts SET lesson_review_status = 'expert_reviewed' "
        "WHERE concept_id = 'stoichiometry'",
      );
      final release =
          LearningRepository(db, () => day, allowDraftContent: false);
      final lessons = LessonRepository(db, allowDraftContent: false);
      expect(await release.playableItems('stoichiometry'), isNotEmpty);
      expect(await lessons.lessonFor('stoichiometry'), isNotNull);
      expect(await release.playableItems('limiting_reagent'), isEmpty);
    });
  });
}
