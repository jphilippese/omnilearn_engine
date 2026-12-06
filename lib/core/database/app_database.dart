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
    ConceptDependencies,
    Items,
    ItemSteps,
    Misconceptions,
    GlossaryTerms,
    ReviewStates,
    AttemptEvents,
    ActiveSessionSnapshots,
    Kudos,
  ],
  daos: [ConceptGraphDao],
)
class AppDatabase extends _$AppDatabase {
  AppDatabase(super.executor);

  @override
  int get schemaVersion => 3;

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
        },
        beforeOpen: (details) async {
          await customStatement('PRAGMA foreign_keys = ON');
        },
      );
}
