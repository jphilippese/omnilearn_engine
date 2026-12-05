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
  ],
  daos: [ConceptGraphDao],
)
class AppDatabase extends _$AppDatabase {
  AppDatabase(super.executor);

  @override
  int get schemaVersion => 1;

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
        },
        beforeOpen: (details) async {
          await customStatement('PRAGMA foreign_keys = ON');
        },
      );
}
