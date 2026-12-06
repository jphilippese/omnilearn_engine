import 'package:drift/drift.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:uuid/uuid.dart';

import '../../../core/database/app_database.dart';
import '../../../core/providers.dart';
import '../../assessment/data/assessment_repository.dart';
import '../../parent/data/parent_settings_repository.dart';
import '../../profiles/data/profile_repository.dart';
import '../domain/family_club.dart';

/// Kudos invalide (expéditeur = destinataire, profil Éveil ou inconnu).
class KudosRejected implements Exception {
  const KudosRejected(this.reason);
  final String reason;
  @override
  String toString() => 'KudosRejected: $reason';
}

/// Tableau du Club Famille pour l'accueil partagé.
class FamilyClubBoard {
  const FamilyClubBoard({
    required this.members,
    required this.streaks,
    required this.challenge,
    required this.wall,
    this.conceptNamesJson = const {},
  });

  /// Profils qui participent (hors Éveil).
  final List<LearnerProfileRow> members;
  final Map<String, Streak> streaks;
  final FamilyChallenge challenge;

  /// Exploits, du plus récent au plus ancien.
  final List<Achievement> wall;

  /// Noms localisés (JSON i18n) des concepts cités sur le mur.
  final Map<String, String> conceptNamesJson;

  bool get isEmpty => members.isEmpty;
}

/// Club Famille (T4.7) : tout est dérivé des tentatives locales, sauf les
/// kudos (table chiffrée `kudos`) et l'objectif hebdomadaire.
class FamilyClubRepository {
  FamilyClubRepository(
    this._db,
    this._assessments,
    this._now, {
    Uuid uuid = const Uuid(),
  }) : _uuid = uuid;

  final AppDatabase _db;
  final AssessmentRepository _assessments;
  final DateTime Function() _now;
  final Uuid _uuid;

  /// Nombre maximal d'exploits affichés.
  static const wallSize = 12;

  /// Historique pris en compte pour les séries.
  static const historyDays = 400;

  Future<List<LearnerProfileRow>> _members() async => [
        for (final p in await (_db.select(_db.learnerProfiles)
              ..orderBy([(p) => OrderingTerm.asc(p.createdAt)]))
            .get())
          if (FamilyClub.takesPart(p.role)) p,
      ];

  Future<FamilyClubBoard> board() async {
    final members = await _members();
    final streaks = await this.streaks(members);
    final challenge = await this.challenge(members: members);

    final wall = <Achievement>[
      if (challenge.reachedAt case final at?)
        Achievement(kind: AchievementKind.familyChallenge, at: at),
      for (final m in members)
        for (final (n, day) in streaks[m.profileId]!.milestones())
          Achievement(
            kind: AchievementKind.streak,
            at: day,
            profileId: m.profileId,
            days: n,
          ),
    ];
    for (final m in members) {
      final mastered = await (_db.select(_db.reviewStates)
            ..where(
              (r) =>
                  r.profileId.equals(m.profileId) &
                  r.proceduralMasteryPct
                      .isBiggerOrEqualValue(FamilyClub.passPct) &
                  r.lastReviewedAt.isNotNull(),
            ))
          .get();
      for (final r in mastered) {
        wall.add(
          Achievement(
            kind: AchievementKind.conceptMastered,
            at: DateTime.fromMillisecondsSinceEpoch(r.lastReviewedAt!),
            profileId: m.profileId,
            conceptId: r.conceptId,
          ),
        );
      }
      for (final a in (await _assessments.assessments(m.profileId)).values) {
        final pct = a.postPct;
        final at = a.postLastAt;
        if (pct != null && at != null && pct >= FamilyClub.passPct) {
          wall.add(
            Achievement(
              kind: AchievementKind.postTestPassed,
              at: at,
              profileId: m.profileId,
              conceptId: a.conceptId,
            ),
          );
        }
      }
    }
    wall.sort((a, b) => b.at.compareTo(a.at));
    final shown = wall.take(wallSize).toList();
    final conceptIds = {
      for (final a in shown)
        if (a.conceptId != null) a.conceptId!,
    };
    final concepts = conceptIds.isEmpty
        ? const <ConceptRow>[]
        : await (_db.select(_db.concepts)
              ..where((c) => c.conceptId.isIn(conceptIds)))
            .get();
    return FamilyClubBoard(
      conceptNamesJson: {
        for (final c in concepts) c.conceptId: c.nameI18nJson,
      },
      members: members,
      streaks: streaks,
      challenge: challenge,
      wall: shown,
    );
  }

  /// Séries de régularité de [members] (jours civils locaux consécutifs).
  Future<Map<String, Streak>> streaks(List<LearnerProfileRow> members) async {
    final now = _now();
    final ids = {for (final m in members) m.profileId};
    // Jours d'activité par profil.
    final since = DateTime(now.year, now.month, now.day - historyDays);
    final rows = await _db.customSelect(
      'SELECT profile_id, recorded_at FROM attempt_events '
      'WHERE recorded_at >= ?1',
      variables: [Variable.withInt(since.millisecondsSinceEpoch)],
      readsFrom: {_db.attemptEvents},
    ).get();
    final days = <String, List<DateTime>>{};
    for (final r in rows) {
      final id = r.read<String>('profile_id');
      if (!ids.contains(id)) continue;
      (days[id] ??= []).add(
        DateTime.fromMillisecondsSinceEpoch(r.read<int>('recorded_at')),
      );
    }
    final streaks = {
      for (final m in members)
        m.profileId: Streak.from(days[m.profileId] ?? const [], now),
    };
    return streaks;
  }

  // --- Défi hebdomadaire ---------------------------------------------------

  Future<int> weeklyGoal({List<LearnerProfileRow>? members}) async {
    final settings = await _db.select(_db.parentSettings).getSingleOrNull();
    return settings?.weeklyFamilyGoal ??
        FamilyClub.defaultWeeklyGoal((members ?? await _members()).length);
  }

  /// Réglage parent (par pas, sans saisie libre) ; null = défaut.
  Future<void> setWeeklyGoal(int? goal) async {
    if (goal != null &&
        (goal < FamilyClub.minGoal || goal > FamilyClub.maxGoal)) {
      throw ArgumentError.value(goal, 'goal');
    }
    await (_db.update(_db.parentSettings)..where((s) => s.id.equals(1)))
        .write(ParentSettingsCompanion(weeklyFamilyGoal: Value(goal)));
  }

  /// Activités réussies cette semaine par toute la famille : items avec une
  /// réponse juste à leur dernière étape (une fois par profil et par item).
  /// Pour une équation (STEP_SOLVER), seule compte la validation du résultat
  /// final : une opération juste (`"phase":"operation"`) ne suffit pas.
  ///
  /// [goal] remplace l'objectif familial (objectif de classe, T6.2).
  Future<FamilyChallenge> challenge({
    List<LearnerProfileRow>? members,
    int? goal,
  }) async {
    final list = members ?? await _members();
    final week = FamilyWeek.of(_now());
    goal ??= await weeklyGoal(members: list);
    if (list.isEmpty) {
      return FamilyChallenge(week: week, goal: goal, progress: 0);
    }
    final ids = list.map((m) => m.profileId).toList();
    final rows = await _db.customSelect(
      'SELECT a.profile_id AS p, a.item_id AS i, MIN(a.recorded_at) AS at '
      'FROM attempt_events a '
      'WHERE a.is_correct = 1 AND a.recorded_at >= ?1 AND a.recorded_at < ?2 '
      'AND a.profile_id IN (${List.filled(ids.length, '?').join(', ')}) '
      // JSON compact produit par `jsonEncode` (aucun espace).
      'AND a.submitted_blocks_json NOT LIKE \'%"phase":"operation"%\' '
      'AND NOT EXISTS (SELECT 1 FROM item_steps s '
      '  WHERE s.item_id = a.item_id AND s.step_id = a.step_id '
      '  AND s.step_index < (SELECT MAX(step_index) FROM item_steps '
      '    WHERE item_id = a.item_id)) '
      'GROUP BY a.profile_id, a.item_id ORDER BY at',
      variables: [
        Variable.withInt(week.start.millisecondsSinceEpoch),
        Variable.withInt(week.end.millisecondsSinceEpoch),
        for (final id in ids) Variable.withString(id),
      ],
      readsFrom: {_db.attemptEvents, _db.itemSteps},
    ).get();
    final progress = rows.length;
    return FamilyChallenge(
      week: week,
      goal: goal,
      progress: progress,
      reachedAt: progress >= goal
          ? DateTime.fromMillisecondsSinceEpoch(rows[goal - 1].read<int>('at'))
          : null,
    );
  }

  // --- Kudos ---------------------------------------------------------------

  /// Envoie un encouragement du catalogue : aucun texte libre possible.
  Future<String> sendKudos({
    required String fromProfileId,
    required String toProfileId,
    required KudosMessage message,
  }) async {
    if (fromProfileId == toProfileId) {
      throw const KudosRejected('expéditeur = destinataire');
    }
    final members = {for (final m in await _members()) m.profileId};
    if (!members.contains(fromProfileId) || !members.contains(toProfileId)) {
      throw const KudosRejected('profil inconnu ou Éveil');
    }
    final id = _uuid.v4();
    await _db.into(_db.kudos).insert(
          KudosCompanion.insert(
            kudosId: id,
            fromProfileId: fromProfileId,
            toProfileId: toProfileId,
            message: message,
            sentAt: _now().millisecondsSinceEpoch,
          ),
        );
    return id;
  }

  /// Encouragements reçus non encore vus, du plus récent au plus ancien.
  Future<List<KudosRow>> unseenKudos(String profileId) => (_db.select(_db.kudos)
        ..where((k) => k.toProfileId.equals(profileId) & k.seenAt.isNull())
        ..orderBy([(k) => OrderingTerm.desc(k.sentAt)]))
      .get();

  Future<void> markKudosSeen(String profileId) => (_db.update(_db.kudos)
        ..where((k) => k.toProfileId.equals(profileId) & k.seenAt.isNull()))
      .write(KudosCompanion(seenAt: Value(_now().millisecondsSinceEpoch)));
}

final familyClubRepositoryProvider = Provider<FamilyClubRepository>(
  (ref) => FamilyClubRepository(
    ref.watch(appDatabaseProvider),
    ref.watch(assessmentRepositoryProvider),
    ref.watch(clockProvider),
  ),
);

final familyClubBoardProvider = FutureProvider.autoDispose<FamilyClubBoard>(
  (ref) {
    // Recalculé quand les profils ou l'objectif parent changent.
    ref
      ..watch(profilesProvider)
      ..watch(parentSettingsProvider);
    return ref.watch(familyClubRepositoryProvider).board();
  },
);

final unseenKudosProvider =
    FutureProvider.autoDispose.family<List<KudosRow>, String>(
  (ref, profileId) =>
      ref.watch(familyClubRepositoryProvider).unseenKudos(profileId),
);
