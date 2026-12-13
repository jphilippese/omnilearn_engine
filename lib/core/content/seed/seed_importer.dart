import 'package:drift/drift.dart';
import 'package:flutter/services.dart';

import '../../database/app_database.dart';
import 'seed_bundle.dart';

/// Chemins des fichiers de contenu embarqués (aucun téléchargement).
abstract final class SeedAssets {
  static const curriculum = 'assets/seed/curriculum_v1.json';
  static const glossary = 'assets/seed/glossary_v1.json';

  static Future<SeedBundle> load(AssetBundle bundle) async => SeedBundle.parse(
        curriculumJson: await bundle.loadString(curriculum),
        glossaryJson: await bundle.loadString(glossary),
      );
}

/// Importe le contenu dans la base locale, en une transaction idempotente
/// (upsert) : relancé à chaque démarrage, il applique les corrections de
/// contenu sans toucher aux profils, tentatives ni états de révision.
class SeedImporter {
  const SeedImporter(this._db);

  final AppDatabase _db;

  Future<void> import(SeedBundle seed) => _db.transaction(() async {
        await _db.batch((b) {
          b
            ..insertAllOnConflictUpdate(_db.concepts, seed.concepts)
            ..insertAllOnConflictUpdate(_db.glossaryTerms, seed.glossary)
            ..insertAllOnConflictUpdate(_db.misconceptions, seed.misconceptions)
            ..insertAllOnConflictUpdate(_db.items, seed.items);
          for (final dep in seed.dependencies) {
            b.insert(
              _db.conceptDependencies,
              dep,
              mode: InsertMode.insertOrIgnore,
            );
          }
        });
        // Parcours dédiés : remplacés en bloc à chaque import.
        await _db.delete(_db.trackConcepts).go();
        await _db
            .batch((b) => b.insertAll(_db.trackConcepts, seed.trackConcepts));
        // Les étapes d'un item sont remplacées en bloc (leur nombre peut
        // changer d'une version du contenu à l'autre).
        final ids = {for (final i in seed.items) i.itemId};
        await (_db.delete(_db.itemSteps)..where((s) => s.itemId.isIn(ids)))
            .go();
        await _db.batch((b) => b.insertAll(_db.itemSteps, seed.steps));
      });

  Future<void> importFromAssets(AssetBundle bundle) async =>
      import(await SeedAssets.load(bundle));
}
