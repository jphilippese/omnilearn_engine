import 'package:drift/drift.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';

import '../../../core/database/app_database.dart';
import '../../../core/providers.dart';
import '../../session/data/learning_repository.dart';
import '../../session/domain/session_plan.dart';
import '../domain/concept_assessment.dart';

/// Positionnement, pré-/post-tests et rappels J+7 (`items.item_purpose`).
/// Aucune table dédiée : tout est dérivé de `attempt_events`.
class AssessmentRepository {
  AssessmentRepository(this._db, this._learning, this._now);

  final AppDatabase _db;
  final LearningRepository _learning;
  final DateTime Function() _now;

  /// Nombre maximal d'items du test de positionnement.
  static const maxPlacementItems = 8;

  /// Échecs consécutifs qui arrêtent le positionnement (adaptatif).
  static const placementStopAfterFailures = 2;

  static const maxTestItems = 2;

  // --- Résultats -----------------------------------------------------------

  /// Résultats par concept (concepts sans tentative absents).
  ///
  /// Un post-test repassé après de la pratique est évalué sur sa dernière
  /// passation seulement (tentatives postérieures à la dernière pratique).
  Future<Map<String, ConceptAssessment>> assessments(String profileId) async {
    final rows = await _db.customSelect(
      'SELECT i.concept_id AS concept_id, i.item_purpose AS purpose, '
      'a.item_id AS item_id, a.is_correct AS ok, a.recorded_at AS at '
      'FROM attempt_events a JOIN items i ON i.item_id = a.item_id '
      'WHERE a.profile_id = ?1 AND a.is_tutored_session = 0 '
      'ORDER BY a.recorded_at',
      variables: [Variable.withString(profileId)],
      readsFrom: {_db.attemptEvents, _db.items},
    ).get();

    final byConcept = <String, List<_Attempt>>{};
    for (final r in rows) {
      byConcept.putIfAbsent(r.read<String>('concept_id'), () => []).add(
            _Attempt(
              itemId: r.read<String>('item_id'),
              purpose: ItemPurpose.converter.fromSql(r.read<String>('purpose')),
              ok: r.read<bool>('ok'),
              at: r.read<int>('at'),
            ),
          );
    }
    return {
      for (final e in byConcept.entries) e.key: _summarize(e.key, e.value),
    };
  }

  static ConceptAssessment _summarize(String conceptId, List<_Attempt> all) {
    int? lastOf(ItemPurpose p, {int? before}) {
      int? last;
      for (final a in all) {
        if (a.purpose != p || (before != null && a.at >= before)) continue;
        if (last == null || a.at > last) last = a.at;
      }
      return last;
    }

    /// (items tentés, items réussis) pour [p], tentatives après [after].
    (int, int) score(ItemPurpose p, {int after = -1}) {
      final okByItem = <String, bool>{};
      for (final a in all) {
        if (a.purpose != p || a.at <= after) continue;
        okByItem[a.itemId] = (okByItem[a.itemId] ?? true) && a.ok;
      }
      return (okByItem.length, okByItem.values.where((ok) => ok).length);
    }

    final postLast = lastOf(ItemPurpose.postTest);
    final sittingStart = postLast == null
        ? -1
        : lastOf(ItemPurpose.practice, before: postLast) ?? -1;
    final (preTotal, prePassed) = score(ItemPurpose.preTest);
    final (postTotal, postPassed) =
        score(ItemPurpose.postTest, after: sittingStart);
    final (placementTotal, placementPassed) = score(ItemPurpose.placement);
    DateTime? date(int? ms) =>
        ms == null ? null : DateTime.fromMillisecondsSinceEpoch(ms);
    return ConceptAssessment(
      conceptId: conceptId,
      preTotal: preTotal,
      prePassed: prePassed,
      postTotal: postTotal,
      postPassed: postPassed,
      postLastAt: date(postLast),
      practiceLastAt: date(lastOf(ItemPurpose.practice)),
      jPlus7LastAt: date(lastOf(ItemPurpose.jPlus7)),
      placementTotal: placementTotal,
      placementPassed: placementPassed,
    );
  }

  Future<ConceptAssessment> assessment(
          String profileId, String conceptId) async =>
      (await assessments(profileId))[conceptId] ??
      ConceptAssessment(conceptId: conceptId);

  // --- Positionnement ------------------------------------------------------

  /// Le positionnement est proposé tant que le profil n'a ni tentative de
  /// positionnement ni état de révision, et qu'un item existe.
  Future<bool> needsPlacement(String profileId, AgeBand ageBand) async {
    final states = await (_db.select(_db.reviewStates)
          ..where((r) => r.profileId.equals(profileId))
          ..limit(1))
        .get();
    if (states.isNotEmpty) return false;
    final done =
        (await assessments(profileId)).values.any((a) => a.placementTotal > 0);
    if (done) return false;
    return (await placementItemIds(ageBand)).isNotEmpty;
  }

  /// Un item de positionnement par concept, dans l'ordre du fil, jusqu'à
  /// la tranche d'âge du profil.
  Future<List<String>> placementItemIds(AgeBand ageBand) async {
    final bands = AgeBand.values
        .take(AgeBand.values.indexOf(ageBand) + 1)
        .map((b) => b.code)
        .toList();
    final concepts = await (_db.select(_db.concepts)
          // Fil principal uniquement : les concepts réservés à un parcours
          // dédié (ASVAB…) n'entrent jamais dans le positionnement.
          ..where((c) => c.gradeBand.isIn(bands) & c.exclusiveTrack.isNull())
          ..orderBy([(c) => OrderingTerm.asc(c.sequenceOrder)]))
        .get();
    final ids = <String>[];
    for (final c in concepts) {
      if (ids.length >= maxPlacementItems) break;
      final items = await _learning.playableItems(
        c.conceptId,
        purposes: const [ItemPurpose.placement],
      );
      if (items.isNotEmpty) ids.add(items.first.itemId);
    }
    return ids;
  }

  // --- Séance d'un concept -------------------------------------------------

  /// Séance d'un concept : pré-test (une fois) puis pratique ; une fois la
  /// maîtrise atteinte, post-test seul ; sinon pratique. Null si aucun
  /// item n'est jouable.
  Future<SessionPlan?> conceptPlan(
    String profileId,
    String conceptId, {
    required double masteryPct,
  }) async {
    final a = await assessment(profileId, conceptId);
    final practice = await _learning.practiceItemIds(profileId, conceptId);
    Future<List<String>> tests(ItemPurpose p) async => [
          for (final i in (await _learning.playableItems(
            conceptId,
            purposes: [p],
          ))
              .take(maxTestItems))
            i.itemId,
        ];

    final List<String> ids;
    final pre = a.preDone ? const <String>[] : await tests(ItemPurpose.preTest);
    if (pre.isNotEmpty) {
      ids = [...pre, ...practice];
    } else if (a.postTestWanted(masteryPct: masteryPct)) {
      final post = await tests(ItemPurpose.postTest);
      ids = post.isNotEmpty ? post : practice;
    } else {
      ids = practice;
    }
    return ids.isEmpty
        ? null
        : SessionPlan(mode: SessionMode.practice, itemIds: ids);
  }

  // --- Rappels J+7 ---------------------------------------------------------

  /// Rappels J+7 dus : un item `J_PLUS_7` par concept maîtrisé depuis au
  /// moins 7 jours et pas encore rappelé depuis.
  Future<List<String>> dueJPlus7ItemIds(String profileId) async {
    final now = _now();
    final ids = <String>[];
    for (final a in (await assessments(profileId)).values) {
      if (!a.jPlus7DueAt(now)) continue;
      final items = await _learning.playableItems(
        a.conceptId,
        purposes: const [ItemPurpose.jPlus7],
      );
      if (items.isNotEmpty) ids.add(items.first.itemId);
    }
    return ids;
  }

  /// Échauffement : rappels J+7 dus d'abord, puis révisions FSRS, au plus
  /// [max] items distincts.
  Future<List<String>> warmUpItemIds(
    String profileId, {
    int max = SessionPlan.maxWarmUpItems,
  }) async {
    final ids = <String>{
      ...await dueJPlus7ItemIds(profileId),
      ...await _learning.warmUpItemIds(profileId, max: max),
    };
    return ids.take(max).toList();
  }
}

class _Attempt {
  const _Attempt({
    required this.itemId,
    required this.purpose,
    required this.ok,
    required this.at,
  });

  final String itemId;
  final ItemPurpose purpose;
  final bool ok;
  final int at;
}

final assessmentRepositoryProvider = Provider<AssessmentRepository>(
  (ref) => AssessmentRepository(
    ref.watch(appDatabaseProvider),
    ref.watch(learningRepositoryProvider),
    ref.watch(clockProvider),
  ),
);
