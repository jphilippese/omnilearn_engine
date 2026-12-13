import 'package:drift/drift.dart';

import 'daos/concept_graph_dao.dart';
import 'enums.dart';
import 'tables.dart';

export 'enums.dart';
export 'tables.dart';

part 'app_database.g.dart';

/// Base locale chiffrée (SQLCipher AES-256) d'OmniLearn V0.
///
/// Aucune table de synchronisation : toute persistance reste sur l'appareil.
@DriftDatabase(
  tables: [
    ParentSettings,
    LearnerProfiles,
    Concepts,
    TrackConcepts,
    ConceptDependencies,
    Items,
    ItemSteps,
    Misconceptions,
    GlossaryTerms,
    ReviewStates,
    PracticeTestRuns,
    AttemptEvents,
    ContentFeedback,
    ActiveSessionSnapshots,
    Kudos,
    AppSettings,
    ClassProgressImports,
  ],
  daos: [ConceptGraphDao],
)
class AppDatabase extends _$AppDatabase {
  AppDatabase(super.executor);

  @override
  int get schemaVersion => 7;

  @override
  MigrationStrategy get migration => MigrationStrategy(
        onCreate: (m) async {
          await m.createAll();
          await customStatement(
            'CREATE INDEX idx_items_concept ON items (concept_id)',
          );
          await customStatement(
            'CREATE INDEX idx_attempts_profile_time '
            'ON attempt_events (profile_id, recorded_at)',
          );
          await customStatement(
            'CREATE INDEX idx_review_due '
            'ON review_states (profile_id, next_review_at)',
          );
          await customStatement(
            'CREATE INDEX idx_kudos_to ON kudos (to_profile_id, seen_at)',
          );
          await customStatement(
            'CREATE INDEX idx_attempts_test_run ON attempt_events (test_run_id)',
          );
        },
        // v2 (T4.7) : Club Famille — table `kudos`, objectif hebdomadaire.
        onUpgrade: (m, from, to) async {
          if (from < 2) {
            await m.createTable(kudos);
            await m.addColumn(parentSettings, parentSettings.weeklyFamilyGoal);
            await customStatement(
              'CREATE INDEX idx_kudos_to ON kudos (to_profile_id, seen_at)',
            );
          }
          // v3 (T5.1) : micro-leçons sur `concepts` ; le contenu est
          // réimporté depuis les assets au démarrage suivant.
          if (from < 3) {
            await m.addColumn(concepts, concepts.keyIdeaI18nJson);
            await m.addColumn(concepts, concepts.workedExampleI18nJson);
            await m.addColumn(concepts, concepts.commonPitfallI18nJson);
            await m.addColumn(concepts, concepts.lessonReviewStatus);
          }
          // v4 (Sprint 6) : modes d'utilisation, tranche `ADULT`, devoirs et
          // objectif de classe, résumés `.omniprogress` importés.
          if (from < 4) await _migrateToV4(m);
          if (from < 5) await _migrateToV5(m, addTrackColumn: from >= 4);
          if (from < 6) await _migrateToV6(m);
          // v7 (TP.3) : retours du pilote (« J'ai compris »…).
          if (from < 7) await m.createTable(contentFeedback);
        },
        beforeOpen: (details) async {
          // Réactivées ici après une éventuelle reconstruction de table.
          await customStatement('PRAGMA foreign_keys = ON');
        },
      );

  /// La contrainte `CHECK` de `age_band` change : `learner_profiles` est
  /// reconstruite (copie intégrale). Les clés étrangères sont suspendues
  /// le temps de la copie, sinon la suppression de l'ancienne table
  /// effacerait en cascade tentatives, états FSRS, instantanés et kudos.
  Future<void> _migrateToV4(Migrator m) async {
    await customStatement('PRAGMA foreign_keys = OFF');
    await m.alterTable(
      TableMigration(
        learnerProfiles,
        newColumns: [
          learnerProfiles.assignedConceptIdsJson,
          learnerProfiles.weeklyClassGoal,
          // Reconstruction avec la définition courante : les colonnes
          // ajoutées depuis (schéma 5) naissent ici avec leur défaut.
          learnerProfiles.learningTrack,
        ],
      ),
    );
    await m.createTable(appSettings);
    await m.createTable(classProgressImports);
    // Installation existante : elle reste en Mode Famille.
    await customStatement(
      'INSERT INTO app_settings (id, usage_mode, created_at) '
      "SELECT 1, 'FAMILY', CAST(strftime('%s', 'now') AS INTEGER) * 1000 "
      'WHERE EXISTS (SELECT 1 FROM parent_settings) '
      'OR EXISTS (SELECT 1 FROM learner_profiles)',
    );
    final broken = await customSelect('PRAGMA foreign_key_check').get();
    if (broken.isNotEmpty) {
      throw StateError('Migration v4 : clés étrangères invalides ($broken)');
    }
  }

  /// v5 (Sprint A, TA.1a) : parcours dédiés (ASVAB, AFCT), tests blancs,
  /// gabarit `NUMERIC_RESPONSE`, but `MOCK_TEST`, licence `CC_BY_NC` retirée.
  /// Les contraintes `CHECK` de `items` changent : la table est reconstruite
  /// (copie intégrale), clés étrangères suspendues comme en v4. Le contenu
  /// pédagogique est de toute façon réimporté au démarrage suivant.
  Future<void> _migrateToV5(Migrator m, {required bool addTrackColumn}) async {
    await customStatement('PRAGMA foreign_keys = OFF');
    await m.alterTable(TableMigration(items));
    if (addTrackColumn) {
      await m.addColumn(learnerProfiles, learnerProfiles.learningTrack);
    }
    await m.addColumn(concepts, concepts.exclusiveTrack);
    await m.createTable(trackConcepts);
    await m.createTable(practiceTestRuns);
    await m.addColumn(attemptEvents, attemptEvents.testRunId);
    await customStatement(
      'CREATE INDEX idx_attempts_test_run ON attempt_events (test_run_id)',
    );
    final broken = await customSelect('PRAGMA foreign_key_check').get();
    if (broken.isNotEmpty) {
      throw StateError('Migration v5 : clés étrangères invalides ($broken)');
    }
  }

  /// v6 (Sprint P, TP.1) : trois statuts de relecture. `signed` disparaît ;
  /// tout contenu signé revient en `draft` (décision du 13 déc. 2026 : seul
  /// Philippe le repasse en `founder_checked`). Le contenu est de toute
  /// façon réimporté depuis les assets au démarrage suivant.
  Future<void> _migrateToV6(Migrator m) async {
    await customStatement('PRAGMA foreign_keys = OFF');
    await m.alterTable(
      TableMigration(
        items,
        columnTransformer: {
          items.reviewStatus: const CustomExpression<String>(
            "CASE review_status WHEN 'signed' THEN 'draft' "
            'ELSE review_status END',
          ),
        },
      ),
    );
    await m.alterTable(
      TableMigration(
        concepts,
        columnTransformer: {
          concepts.lessonReviewStatus: const CustomExpression<String>(
            "CASE lesson_review_status WHEN 'signed' THEN 'draft' "
            'ELSE lesson_review_status END',
          ),
        },
      ),
    );
    final broken = await customSelect('PRAGMA foreign_key_check').get();
    if (broken.isNotEmpty) {
      throw StateError('Migration v6 : clés étrangères invalides ($broken)');
    }
  }
}
