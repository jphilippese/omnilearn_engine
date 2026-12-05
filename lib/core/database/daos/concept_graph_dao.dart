import 'package:drift/drift.dart';

import '../app_database.dart';

part 'concept_graph_dao.g.dart';

/// Requêtes sur le graphe de prérequis du fil proportionnel.
@DriftAccessor(tables: [Concepts, ConceptDependencies, ReviewStates])
class ConceptGraphDao extends DatabaseAccessor<AppDatabase>
    with _$ConceptGraphDaoMixin {
  ConceptGraphDao(super.attachedDatabase);

  /// Prérequis directs de [conceptId], triés selon l'ordre du fil.
  Future<List<ConceptRow>> directPrerequisites(String conceptId) {
    final query = select(concepts).join([
      innerJoin(
        conceptDependencies,
        conceptDependencies.prerequisiteConceptId.equalsExp(concepts.conceptId),
      ),
    ])
      ..where(conceptDependencies.conceptId.equals(conceptId))
      ..orderBy([OrderingTerm.asc(concepts.sequenceOrder)]);
    return query.map((row) => row.readTable(concepts)).get();
  }

  /// Fermeture transitive des prérequis de [conceptId] (CTE récursive),
  /// triée selon l'ordre du fil. N'inclut pas [conceptId] lui-même.
  Future<List<ConceptRow>> allPrerequisites(String conceptId) {
    return customSelect(
      '''
      WITH RECURSIVE prereq(id) AS (
        SELECT prerequisite_concept_id FROM concept_dependencies
         WHERE concept_id = ?1
        UNION
        SELECT d.prerequisite_concept_id FROM concept_dependencies d
          JOIN prereq p ON d.concept_id = p.id
      )
      SELECT c.* FROM concepts c
       WHERE c.concept_id IN (SELECT id FROM prereq)
         AND c.concept_id <> ?1
       ORDER BY c.sequence_order
      ''',
      variables: [Variable.withString(conceptId)],
      readsFrom: {concepts, conceptDependencies},
    ).asyncMap((row) => concepts.mapFromRow(row)).get();
  }

  /// Prérequis directs non maîtrisés par [profileId] : maîtrise
  /// procédurale ET conceptuelle sous [masteryThresholdPct], ou jamais vus.
  Future<List<ConceptRow>> missingPrerequisites({
    required String profileId,
    required String conceptId,
    double masteryThresholdPct = 80,
  }) {
    return customSelect(
      '''
      SELECT c.* FROM concept_dependencies d
        JOIN concepts c ON c.concept_id = d.prerequisite_concept_id
        LEFT JOIN review_states r
          ON r.concept_id = d.prerequisite_concept_id AND r.profile_id = ?1
       WHERE d.concept_id = ?2
         AND (r.profile_id IS NULL
              OR r.procedural_mastery_pct < ?3
              OR r.conceptual_mastery_pct < ?3)
       ORDER BY c.sequence_order
      ''',
      variables: [
        Variable.withString(profileId),
        Variable.withString(conceptId),
        Variable.withReal(masteryThresholdPct),
      ],
      readsFrom: {concepts, conceptDependencies, reviewStates},
    ).asyncMap((row) => concepts.mapFromRow(row)).get();
  }

  /// Un concept est débloqué quand tous ses prérequis directs sont maîtrisés.
  Future<bool> isUnlocked({
    required String profileId,
    required String conceptId,
    double masteryThresholdPct = 80,
  }) async =>
      (await missingPrerequisites(
        profileId: profileId,
        conceptId: conceptId,
        masteryThresholdPct: masteryThresholdPct,
      ))
          .isEmpty;

  /// Vérifie que l'ajout de l'arête `conceptId -> prerequisiteId`
  /// n'introduirait pas de cycle dans le graphe.
  Future<bool> wouldCreateCycle({
    required String conceptId,
    required String prerequisiteId,
  }) async {
    if (conceptId == prerequisiteId) return true;
    final ancestors = await allPrerequisites(prerequisiteId);
    return ancestors.any((c) => c.conceptId == conceptId);
  }
}
