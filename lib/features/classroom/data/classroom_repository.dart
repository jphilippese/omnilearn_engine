import 'dart:convert';

import 'package:drift/drift.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';

import '../../../core/database/app_database.dart';
import '../../../core/providers.dart';
import '../../family_club/data/family_club_repository.dart';
import '../../family_club/domain/family_club.dart';
import '../../profiles/data/profile_repository.dart';
import '../../progress/data/progress_repository.dart';
import '../../session/data/learning_repository.dart';
import '../domain/classroom.dart';

/// Opération refusée sur la classe (apprenti non lié, concept hors fil…).
class ClassroomRejected implements Exception {
  const ClassroomRejected(this.reason);
  final String reason;
  @override
  String toString() => 'ClassroomRejected: $reason';
}

/// « Ma Classe » (T6.2) : tout est calculé localement depuis la base, sauf
/// les devoirs (`assigned_concept_ids_json`) et l'objectif de classe
/// (`weekly_class_goal`), écrits sur les profils.
class ClassroomRepository {
  ClassroomRepository(
    this._db,
    this._profiles,
    this._learning,
    this._progress,
    this._club,
  );

  final AppDatabase _db;
  final ProfileRepository _profiles;
  final LearningRepository _learning;
  final ProgressRepository _progress;
  final FamilyClubRepository _club;

  Future<LearnerProfileRow> _tutor(String tutorId) async {
    final tutor = await _profiles.findById(tutorId);
    if (tutor == null || tutor.role != LearnerRole.tutor) {
      throw ClassroomRejected('tuteur inconnu : $tutorId');
    }
    return tutor;
  }

  /// Apprentis liés au tuteur (jamais de profil Éveil, cf. `canBeTutoredBy`).
  Future<List<LearnerProfileRow>> apprentices(String tutorId) =>
      _profiles.tutoredProfiles(tutorId);

  Future<LearnerProfileRow> _apprentice(String tutorId, String id) async {
    for (final a in await apprentices(tutorId)) {
      if (a.profileId == id) return a;
    }
    throw ClassroomRejected('apprenti non lié : $id');
  }

  Future<ClassroomBoard> board(String tutorId, AppLocale locale) async {
    final tutor = await _tutor(tutorId);
    final list = await apprentices(tutorId);
    final streaks = await _club.streaks(list);
    final summaries = [
      for (final a in list)
        await _summary(a, locale, streaks[a.profileId]?.current ?? 0),
    ];
    final challenge = await _club.challenge(
      members: list,
      goal: tutor.weeklyClassGoal ?? Classroom.defaultWeeklyGoal(list.length),
    );
    return ClassroomBoard(
      tutor: tutor,
      apprentices: summaries,
      challenge: challenge,
    );
  }

  Future<ApprenticeSummary> _summary(
    LearnerProfileRow p,
    AppLocale locale,
    int streak,
  ) async {
    final (path, last, errors) = await (
      _learning.conceptPath(p.profileId, p.ageBand),
      lastSessionAt(p.profileId),
      _progress.frequentMisconceptions(
        p.profileId,
        locale,
        limit: Classroom.topMisconceptions,
      ),
    ).wait;
    return ApprenticeSummary(
      profile: p,
      path: path,
      streakDays: streak,
      lastSessionAt: last,
      misconceptions: errors,
      assignments: assignmentsIn(p, path),
    );
  }

  /// Devoirs de [profile] présents dans son fil, dans l'ordre attribué.
  static List<AssignedConcept> assignmentsIn(
    LearnerProfileRow profile,
    List<ConceptProgress> path,
  ) {
    final byId = {for (final c in path) c.conceptId: c};
    return [
      for (final id in Classroom.decodeIds(profile.assignedConceptIdsJson))
        if (byId[id] case final c?) AssignedConcept(c),
    ];
  }

  Future<DateTime?> lastSessionAt(String profileId) async {
    final last = _db.attemptEvents.recordedAt.max();
    final row = await (_db.selectOnly(_db.attemptEvents)
          ..addColumns([last])
          ..where(_db.attemptEvents.profileId.equals(profileId)))
        .getSingle();
    final ms = row.read(last);
    return ms == null ? null : DateTime.fromMillisecondsSinceEpoch(ms);
  }

  /// Concepts qu'on peut attribuer à [apprentice] : son fil jouable.
  Future<List<ConceptProgress>> assignable(LearnerProfileRow apprentice) =>
      _learning.conceptPath(apprentice.profileId, apprentice.ageBand);

  /// Remplace les devoirs d'un apprenti (0 à 3 concepts de son fil).
  Future<void> setAssignments(
    String tutorId,
    String apprenticeId,
    List<String> conceptIds,
  ) async {
    final ids = conceptIds.toSet().toList();
    if (ids.length > Classroom.maxAssignments) {
      throw const ClassroomRejected('3 concepts au plus');
    }
    final apprentice = await _apprentice(tutorId, apprenticeId);
    final visible = {
      for (final c in await assignable(apprentice)) c.conceptId,
    };
    if (!ids.every(visible.contains)) {
      throw const ClassroomRejected('concept hors du fil de l\'apprenti');
    }
    await _write(apprenticeId, ids);
  }

  /// Attribue [conceptIds] à toute la classe : chacun reçoit les concepts
  /// de son propre fil (les autres sont ignorés pour lui). Renvoie le
  /// nombre d'apprentis concernés.
  Future<int> assignToClass(String tutorId, List<String> conceptIds) async {
    final ids = conceptIds.toSet().toList();
    if (ids.isEmpty || ids.length > Classroom.maxAssignments) {
      throw const ClassroomRejected('1 à 3 concepts');
    }
    await _tutor(tutorId);
    var updated = 0;
    await _db.transaction(() async {
      for (final a in await apprentices(tutorId)) {
        final visible = {for (final c in await assignable(a)) c.conceptId};
        final mine = [
          for (final id in ids)
            if (visible.contains(id)) id,
        ];
        if (mine.isEmpty) continue;
        await _write(a.profileId, mine);
        updated++;
      }
    });
    return updated;
  }

  Future<void> _write(String profileId, List<String> ids) =>
      (_db.update(_db.learnerProfiles)
            ..where((p) => p.profileId.equals(profileId)))
          .write(
        LearnerProfilesCompanion(
            assignedConceptIdsJson: Value(jsonEncode(ids))),
      );

  /// Objectif de classe (par pas, sans saisie) ; null = défaut.
  Future<void> setWeeklyClassGoal(String tutorId, int? goal) async {
    if (goal != null &&
        (goal < FamilyClub.minGoal || goal > FamilyClub.maxGoal)) {
      throw ArgumentError.value(goal, 'goal');
    }
    await _tutor(tutorId);
    await (_db.update(_db.learnerProfiles)
          ..where((p) => p.profileId.equals(tutorId)))
        .write(LearnerProfilesCompanion(weeklyClassGoal: Value(goal)));
  }

  /// Kudos du catalogue, du tuteur vers un de ses apprentis uniquement.
  Future<String> sendKudos(
    String tutorId,
    String apprenticeId,
    KudosMessage message,
  ) async {
    await _apprentice(tutorId, apprenticeId);
    return _club.sendKudos(
      fromProfileId: tutorId,
      toProfileId: apprenticeId,
      message: message,
    );
  }
}

final classroomRepositoryProvider = Provider<ClassroomRepository>(
  (ref) => ClassroomRepository(
    ref.watch(appDatabaseProvider),
    ref.watch(profileRepositoryProvider),
    ref.watch(learningRepositoryProvider),
    ref.watch(progressRepositoryProvider),
    ref.watch(familyClubRepositoryProvider),
  ),
);

final classroomBoardProvider = FutureProvider.autoDispose
    .family<ClassroomBoard, (String, AppLocale)>((ref, key) {
  // Relu quand les profils (devoirs, liens, objectif) changent.
  ref.watch(profilesProvider);
  return ref.watch(classroomRepositoryProvider).board(key.$1, key.$2);
});
