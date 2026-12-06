import 'package:drift/drift.dart';
import 'package:flutter/foundation.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';

import '../../../core/database/app_database.dart';
import '../../../core/providers.dart';

/// Aperçu relecteur (T4.3) : disponible en debug uniquement. Les tests
/// surchargent ce drapeau pour vérifier qu'il disparaît en release.
final reviewPreviewEnabledProvider = Provider<bool>((ref) => !kReleaseMode);

/// Concept et ses items, quel que soit leur statut de relecture.
class ReviewConcept {
  const ReviewConcept(this.concept, this.items);

  final ConceptRow concept;
  final List<ItemRow> items;
}

class ReviewRepository {
  const ReviewRepository(this._db);

  final AppDatabase _db;

  Future<List<ReviewConcept>> concepts() async {
    final concepts = await (_db.select(_db.concepts)
          ..orderBy([(c) => OrderingTerm.asc(c.sequenceOrder)]))
        .get();
    final items = await (_db.select(_db.items)
          ..orderBy([
            (i) => OrderingTerm.asc(i.itemPurpose),
            (i) => OrderingTerm.asc(i.itemId),
          ]))
        .get();
    return [
      for (final c in concepts)
        ReviewConcept(c, [
          for (final i in items)
            if (i.conceptId == c.conceptId) i,
        ]),
    ];
  }
}

final reviewRepositoryProvider = Provider<ReviewRepository>(
  (ref) => ReviewRepository(ref.watch(appDatabaseProvider)),
);
