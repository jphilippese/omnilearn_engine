import 'dart:convert';

import 'package:drift/drift.dart';
import 'package:flutter/foundation.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:uuid/uuid.dart';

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
  ];

  List<ReviewStatus> get _playableStatuses => allowDraftContent
      ? const [ReviewStatus.signed, ReviewStatus.draft]
      : const [ReviewStatus.signed];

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

  /// Items jouables d'un concept (pratique et J+7), dans un ordre stable.
  Future<List<ItemRow>> playableItems(String conceptId) =>
      (_db.select(_db.items)
            ..where(
              (i) =>
                  i.conceptId.equals(conceptId) &
                  i.itemPurpose.isInValues(
                    const [ItemPurpose.practice, ItemPurpose.jPlus7],
                  ) &
                  i.template.isInValues(supportedTemplates) &
                  i.reviewStatus.isInValues(_playableStatuses),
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
      final itemId = await _leastRecentItem(profileId, state.conceptId);
      if (itemId != null) ids.add(itemId);
    }
    return ids;
  }

  Future<String?> _leastRecentItem(String profileId, String conceptId) async {
    final candidates = await playableItems(conceptId);
    if (candidates.isEmpty) return null;
    final rows = await _db.customSelect(
      'SELECT item_id, MAX(recorded_at) AS last FROM attempt_events '
      'WHERE profile_id = ?1 GROUP BY item_id',
      variables: [Variable.withString(profileId)],
      readsFrom: {_db.attemptEvents},
    ).get();
    final last = {
      for (final r in rows) r.read<String>('item_id'): r.read<int>('last'),
    };
    candidates.sort((a, b) {
      final la = last[a.itemId] ?? -1;
      final lb = last[b.itemId] ?? -1;
      return la != lb ? la.compareTo(lb) : a.itemId.compareTo(b.itemId);
    });
    return candidates.first.itemId;
  }

  /// Prochain item de pratique d'un concept : jamais tenté d'abord, sinon le
  /// moins récent.
  Future<String?> nextPracticeItem(String profileId, String conceptId) =>
      _leastRecentItem(profileId, conceptId);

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
