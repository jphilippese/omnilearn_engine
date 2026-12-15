import 'dart:convert';

import 'package:drift/drift.dart';
import 'package:flutter/foundation.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:uuid/uuid.dart';

import '../../../core/config/feature_flags.dart';
import '../../../core/content/content_policy.dart';
import '../../../core/database/app_database.dart';
import '../../../core/providers.dart';
import '../domain/fsrs.dart';
import '../domain/learning_item.dart';
import '../domain/session_plan.dart';

/// Instantané de la séance en cours (`active_session_snapshots`).
class SessionSnapshot {
  const SessionSnapshot({
    required this.profileId,
    required this.plan,
    required this.stepIndex,
    required this.templateState,
    this.itemElapsedMs = 0,
    this.updatedAt,
  });

  factory SessionSnapshot.fromRow(ActiveSessionSnapshotRow row) {
    final json = jsonDecode(row.serializedStateJson);
    final rawPlan = json is Map ? json['plan'] : null;
    final elapsed = json is Map ? json['itemElapsedMs'] ?? 0 : null;
    if (json is! Map || rawPlan is! Map || elapsed is! int) {
      throw FormatException('Instantané invalide : ${row.serializedStateJson}');
    }
    final SessionPlan plan;
    try {
      plan = SessionPlan.fromJson(rawPlan.cast<String, Object?>());
    } on ArgumentError catch (e) {
      throw FormatException('Plan invalide : $e');
    }
    if (plan.currentItemId != row.itemId) {
      throw const FormatException('Instantané incohérent (item)');
    }
    final state = json['state'];
    return SessionSnapshot(
      profileId: row.profileId,
      plan: plan,
      stepIndex: row.currentStepIndex,
      templateState: state is Map ? state.cast<String, Object?>() : null,
      itemElapsedMs: elapsed,
      updatedAt: DateTime.fromMillisecondsSinceEpoch(row.updatedAt),
    );
  }

  final String profileId;
  final SessionPlan plan;
  final int stepIndex;

  /// État sérialisé du gabarit (null = item pas encore commencé).
  final Map<String, Object?>? templateState;

  /// Temps déjà passé sur l'item (chronomètre des révisions de 60 s).
  final int itemElapsedMs;
  final DateTime? updatedAt;

  String get itemId => plan.currentItemId;

  String encodeState() => jsonEncode({
        'plan': plan.toJson(),
        'state': templateState,
        'itemElapsedMs': itemElapsedMs,
      });
}

/// Étape du fil proportionnel telle que vue par un apprenant.
class ConceptProgress {
  const ConceptProgress({
    required this.concept,
    required this.name,
    required this.itemCount,
    required this.proceduralMasteryPct,
    required this.conceptualMasteryPct,
    required this.missingPrerequisites,
  });

  final ConceptRow concept;

  /// Nom par code de langue.
  final Map<String, String> name;
  final int itemCount;
  final double proceduralMasteryPct;
  final double conceptualMasteryPct;

  /// Prérequis directs non encore maîtrisés (conseil, non bloquant : aucun
  /// test de positionnement n'existe encore en V0).
  final List<ConceptRow> missingPrerequisites;

  String get conceptId => concept.conceptId;

  /// Maîtrise globale : la plus faible des deux dimensions.
  double get masteryPct => proceduralMasteryPct < conceptualMasteryPct
      ? proceduralMasteryPct
      : conceptualMasteryPct;

  String nameFor(AppLocale locale) =>
      name[locale.code] ?? name[AppLocale.en.code] ?? concept.conceptId;
}

/// Persistance de l'apprentissage : tentatives, instantanés de reprise,
/// états FSRS, planification des révisions et temps d'écran du jour.
class LearningRepository {
  LearningRepository(
    this._db,
    this._now, {
    this.scheduler = const FsrsScheduler(),
    Uuid uuid = const Uuid(),
    this.allowDraftContent = !kReleaseMode,
  }) : _uuid = uuid;

  final AppDatabase _db;
  final DateTime Function() _now;
  final FsrsScheduler scheduler;
  final Uuid _uuid;

  /// En production, seuls les items `signed` sont jouables
  /// (`docs/ARCHITECTURE_DB.md`) ; en développement, les brouillons aussi.
  final bool allowDraftContent;

  /// Poids de la moyenne mobile des maîtrises (0–100).
  static const masteryLearningRate = 0.4;

  static const supportedTemplates = [
    ItemTemplate.fractionModel,
    ItemTemplate.stepSolver,
    ItemTemplate.dimensionalAnalysisBuilder,
    ItemTemplate.formulaRebuilder,
    ItemTemplate.dynamicBalancer,
    ItemTemplate.numericResponse,
  ];

  // --- Items -------------------------------------------------------------

  Future<LearningItem?> loadItem(String itemId) async {
    final row = await (_db.select(_db.items)
          ..where((i) => i.itemId.equals(itemId)))
        .getSingleOrNull();
    if (row == null) return null;
    final steps = await (_db.select(_db.itemSteps)
          ..where((s) => s.itemId.equals(itemId))
          ..orderBy([(s) => OrderingTerm.asc(s.stepIndex)]))
        .get();
    return LearningItem.fromRows(row, steps);
  }

  /// Items jouables d'un concept pour les usages [purposes] (pratique par
  /// défaut), dans un ordre stable.
  Future<List<ItemRow>> playableItems(
    String conceptId, {
    List<ItemPurpose> purposes = const [ItemPurpose.practice],
  }) =>
      (_db.select(_db.items)
            ..where(
              (i) =>
                  i.conceptId.equals(conceptId) &
                  i.itemPurpose.isInValues(purposes) &
                  i.template.isInValues(supportedTemplates) &
                  // Release : relu seulement ; chimie relue par un
                  // enseignant de sciences (TP.4).
                  i.reviewStatus.isInValues(
                    ContentPolicy.servableStatuses(
                      conceptId,
                      allowDraft: allowDraftContent,
                    ),
                  ),
            )
            ..orderBy([(i) => OrderingTerm.asc(i.itemId)]))
          .get();

  // --- Tentatives --------------------------------------------------------

  Future<void> recordAttempt({
    required String profileId,
    required String itemId,
    required String stepId,
    required Map<String, Object?> submitted,
    required bool isCorrect,
    String? misconceptionId,
    required int durationMs,
    bool isTutoredSession = false,
    String? testRunId,
  }) =>
      _db.into(_db.attemptEvents).insert(
            AttemptEventsCompanion.insert(
              eventId: _uuid.v4(),
              profileId: profileId,
              itemId: itemId,
              stepId: stepId,
              submittedBlocksJson: jsonEncode(submitted),
              isCorrect: isCorrect,
              detectedMisconceptionId: Value(misconceptionId),
              durationMs: durationMs < 0 ? 0 : durationMs,
              isTutoredSession: Value(isTutoredSession),
              recordedAt: _now().millisecondsSinceEpoch,
              testRunId: Value(testRunId),
            ),
          );

  // --- Reprise instantanée ----------------------------------------------

  Future<void> saveSnapshot(SessionSnapshot snapshot) =>
      _db.into(_db.activeSessionSnapshots).insertOnConflictUpdate(
            ActiveSessionSnapshotsCompanion.insert(
              profileId: snapshot.profileId,
              itemId: snapshot.itemId,
              currentStepIndex: Value(snapshot.stepIndex),
              serializedStateJson: snapshot.encodeState(),
              updatedAt: _now().millisecondsSinceEpoch,
            ),
          );

  /// Instantané du profil ; un instantané illisible (contenu mis à jour,
  /// item retiré) est supprimé plutôt que de bloquer l'accueil.
  Future<SessionSnapshot?> loadSnapshot(String profileId) async {
    final row = await (_db.select(_db.activeSessionSnapshots)
          ..where((s) => s.profileId.equals(profileId)))
        .getSingleOrNull();
    if (row == null) return null;
    try {
      return SessionSnapshot.fromRow(row);
    } on FormatException {
      await clearSnapshot(profileId);
      return null;
    }
  }

  Future<void> clearSnapshot(String profileId) =>
      (_db.delete(_db.activeSessionSnapshots)
            ..where((s) => s.profileId.equals(profileId)))
          .go();

  // --- FSRS & maîtrise ---------------------------------------------------

  Future<ReviewStateRow?> reviewState(String profileId, String conceptId) =>
      (_db.select(_db.reviewStates)
            ..where(
              (r) =>
                  r.profileId.equals(profileId) & r.conceptId.equals(conceptId),
            ))
          .getSingleOrNull();

  /// Met à jour l'état FSRS et les maîtrises du concept après un item.
  Future<ReviewStateRow> applyOutcome({
    required String profileId,
    required String conceptId,
    required ItemOutcome outcome,
  }) =>
      _db.transaction(() async {
        final now = _now();
        final current = await reviewState(profileId, conceptId);
        final schedule = scheduler.review(
          memory: current == null
              ? FsrsMemory.unseen
              : FsrsMemory(
                  stability: current.fsrsStability,
                  difficulty: current.fsrsDifficulty,
                  reps: current.fsrsReps,
                  lapses: current.fsrsLapses,
                ),
          rating: outcome.rating,
          now: now,
          lastReviewedAt: current?.lastReviewedAt == null
              ? null
              : DateTime.fromMillisecondsSinceEpoch(current!.lastReviewedAt!),
        );
        double blend(double? old, double score) {
          const a = masteryLearningRate;
          return ((old ?? 0) * (1 - a) + score * a).clamp(0, 100).toDouble();
        }

        final memory = schedule.memory;
        await _db.into(_db.reviewStates).insertOnConflictUpdate(
              ReviewStatesCompanion.insert(
                profileId: profileId,
                conceptId: conceptId,
                proceduralMasteryPct: Value(
                  blend(current?.proceduralMasteryPct, outcome.proceduralScore),
                ),
                conceptualMasteryPct: Value(
                  blend(
                    current?.conceptualMasteryPct,
                    outcome.conceptualScore,
                  ),
                ),
                fsrsStability: Value(memory.stability),
                fsrsDifficulty: Value(memory.difficulty),
                fsrsReps: Value(memory.reps),
                fsrsLapses: Value(memory.lapses),
                nextReviewAt: Value(
                  schedule.nextReviewAt.millisecondsSinceEpoch,
                ),
                lastReviewedAt: Value(now.millisecondsSinceEpoch),
              ),
            );
        return (await reviewState(profileId, conceptId))!;
      });

  /// Maîtrise initiale posée par un item de positionnement réussi.
  static const placementMasteryPct = 80.0;

  /// Concept réussi au positionnement : maîtrise initiale à
  /// [placementMasteryPct] et premier passage FSRS « good », sans écraser
  /// un état existant (le positionnement ne fait jamais régresser).
  Future<void> applyPlacementSuccess({
    required String profileId,
    required String conceptId,
  }) =>
      _db.transaction(() async {
        if (await reviewState(profileId, conceptId) != null) return;
        final now = _now();
        final schedule = scheduler.review(
          memory: FsrsMemory.unseen,
          rating: FsrsRating.good,
          now: now,
        );
        final memory = schedule.memory;
        await _db.into(_db.reviewStates).insert(
              ReviewStatesCompanion.insert(
                profileId: profileId,
                conceptId: conceptId,
                proceduralMasteryPct: const Value(placementMasteryPct),
                conceptualMasteryPct: const Value(placementMasteryPct),
                fsrsStability: Value(memory.stability),
                fsrsDifficulty: Value(memory.difficulty),
                fsrsReps: Value(memory.reps),
                fsrsLapses: Value(memory.lapses),
                nextReviewAt: Value(
                  schedule.nextReviewAt.millisecondsSinceEpoch,
                ),
                lastReviewedAt: Value(now.millisecondsSinceEpoch),
              ),
            );
      });

  /// Révisions dues à l'ouverture : 1 à [max] items (un par concept échu,
  /// le plus en retard d'abord), en privilégiant l'item le moins récemment
  /// tenté du concept.
  Future<List<String>> warmUpItemIds(
    String profileId, {
    int max = SessionPlan.maxWarmUpItems,
  }) async {
    final now = _now().millisecondsSinceEpoch;
    final due = await (_db.select(_db.reviewStates)
          ..where(
            (r) =>
                r.profileId.equals(profileId) &
                r.nextReviewAt.isSmallerOrEqualValue(now),
          )
          ..orderBy([(r) => OrderingTerm.asc(r.nextReviewAt)]))
        .get();
    final ids = <String>[];
    for (final state in due) {
      if (ids.length >= max) break;
      final queue = await practiceItemIds(profileId, state.conceptId, max: 1);
      ids.addAll(queue);
    }
    return ids;
  }

  /// File de pratique d'un concept : jusqu'à [max] items jouables, jamais
  /// tentés d'abord puis les moins récents.
  Future<List<String>> practiceItemIds(
    String profileId,
    String conceptId, {
    int max = 3,
  }) async {
    final candidates = await playableItems(conceptId);
    final last = await _lastAttemptByItem(profileId);
    candidates.sort((a, b) {
      final la = last[a.itemId] ?? -1;
      final lb = last[b.itemId] ?? -1;
      return la != lb ? la.compareTo(lb) : a.itemId.compareTo(b.itemId);
    });
    return [for (final i in candidates.take(max)) i.itemId];
  }

  /// Parcours réellement suivi par un profil : le fil principal si
  /// l'interrupteur du parcours dédié est absent du build.
  Future<LearningTrack> learningTrackOf(String profileId) async {
    final row = await (_db.select(_db.learnerProfiles)
          ..where((p) => p.profileId.equals(profileId)))
        .getSingleOrNull();
    return FeatureFlags.effectiveTrack(
        row?.learningTrack ?? LearningTrack.core);
  }

  /// Parcours dédiés disponibles dans ce build : ceux qui ont des concepts
  /// dans le seed, quand l'interrupteur est présent.
  Future<List<LearningTrack>> availableDedicatedTracks() async {
    if (!FeatureFlags.asvabEnabled) return const [];
    final ids = {
      for (final r in await _db.select(_db.trackConcepts).get()) r.trackId,
    };
    return [
      for (final t in LearningTrack.dedicated)
        if (ids.contains(t)) t
    ];
  }

  /// Concepts du fil jusqu'à la tranche d'âge du profil (incluse), dans
  /// l'ordre du fil (ou du parcours dédié, Sprint A), avec maîtrise et prérequis manquants. Seuls les
  /// concepts ayant au moins un item jouable sont listés.
  Future<List<ConceptProgress>> conceptPath(
    String profileId,
    AgeBand ageBand, {
    double masteryThresholdPct = 80,
  }) async {
    final track = await learningTrackOf(profileId);
    final List<ConceptRow> concepts;
    if (track.isDedicated) {
      // Parcours dédié (Sprint A) : concepts de `track_concepts`, dans
      // l'ordre du parcours, quelle que soit leur tranche.
      final query = _db.select(_db.concepts).join([
        innerJoin(
          _db.trackConcepts,
          _db.trackConcepts.conceptId.equalsExp(_db.concepts.conceptId),
        ),
      ])
        ..where(_db.trackConcepts.trackId.equalsValue(track))
        ..orderBy([OrderingTerm.asc(_db.trackConcepts.sequenceOrder)]);
      concepts = [
        for (final row in await query.get()) row.readTable(_db.concepts),
      ];
    } else {
      final visibleBands = AgeBand.values
          .take(AgeBand.values.indexOf(ageBand) + 1)
          .map((b) => b.code)
          .toList();
      concepts = await (_db.select(_db.concepts)
            // Fil principal uniquement (concepts réservés à un parcours
            // dédié exclus : le parcours du pilote ne change pas, Sprint A).
            ..where(
              (c) => c.gradeBand.isIn(visibleBands) & c.exclusiveTrack.isNull(),
            )
            ..orderBy([(c) => OrderingTerm.asc(c.sequenceOrder)]))
          .get();
    }
    final states = {
      for (final r in await (_db.select(_db.reviewStates)
            ..where((r) => r.profileId.equals(profileId)))
          .get())
        r.conceptId: r,
    };
    final path = <ConceptProgress>[];
    for (final concept in concepts) {
      final count = (await playableItems(concept.conceptId)).length;
      if (count == 0) continue;
      final state = states[concept.conceptId];
      path.add(
        ConceptProgress(
          concept: concept,
          name: LearningItem.decodeI18n(concept.nameI18nJson),
          itemCount: count,
          proceduralMasteryPct: state?.proceduralMasteryPct ?? 0,
          conceptualMasteryPct: state?.conceptualMasteryPct ?? 0,
          missingPrerequisites: await _db.conceptGraphDao.missingPrerequisites(
            profileId: profileId,
            conceptId: concept.conceptId,
            masteryThresholdPct: masteryThresholdPct,
          ),
        ),
      );
    }
    return path;
  }

  /// Termes du glossaire demandés, dans l'ordre donné (absents ignorés).
  Future<List<GlossaryTermRow>> glossaryTerms(List<String> ids) async {
    if (ids.isEmpty) return const [];
    final rows = await (_db.select(_db.glossaryTerms)
          ..where((g) => g.termId.isIn(ids)))
        .get();
    final byId = {for (final r in rows) r.termId: r};
    return [
      for (final id in ids)
        if (byId[id] case final row?) row,
    ];
  }

  Future<Map<String, int>> _lastAttemptByItem(String profileId) async {
    final rows = await _db.customSelect(
      'SELECT item_id, MAX(recorded_at) AS last FROM attempt_events '
      'WHERE profile_id = ?1 GROUP BY item_id',
      variables: [Variable.withString(profileId)],
      readsFrom: {_db.attemptEvents},
    ).get();
    return {
      for (final r in rows) r.read<String>('item_id'): r.read<int>('last'),
    };
  }

  // --- Temps d'écran -----------------------------------------------------

  /// Temps d'activité du jour (somme des durées des tentatives depuis
  /// minuit, heure locale).
  Future<Duration> screenTimeToday(String profileId) async {
    final now = _now();
    final midnight = DateTime(now.year, now.month, now.day);
    final total = _db.attemptEvents.durationMs.sum();
    final row = await (_db.selectOnly(_db.attemptEvents)
          ..addColumns([total])
          ..where(
            _db.attemptEvents.profileId.equals(profileId) &
                _db.attemptEvents.recordedAt.isBiggerOrEqualValue(
                  midnight.millisecondsSinceEpoch,
                ),
          ))
        .getSingle();
    return Duration(milliseconds: row.read(total) ?? 0);
  }
}

final learningRepositoryProvider = Provider<LearningRepository>(
  (ref) => LearningRepository(
    ref.watch(appDatabaseProvider),
    ref.watch(clockProvider),
  ),
);
