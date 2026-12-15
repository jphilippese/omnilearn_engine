import 'dart:convert';

import 'package:drift/drift.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:uuid/uuid.dart';

import '../../../core/database/app_database.dart';
import '../../../core/providers.dart';
import '../domain/profile_draft.dart';

/// Persistance des profils apprenants (aucun e-mail, prénom/pseudo seul).
class ProfileRepository {
  ProfileRepository(this._db, this._now, {Uuid uuid = const Uuid()})
      : _uuid = uuid;

  final AppDatabase _db;
  final DateTime Function() _now;
  final Uuid _uuid;

  Stream<List<LearnerProfileRow>> watchAll() => (_db.select(_db.learnerProfiles)
        ..orderBy([(p) => OrderingTerm.asc(p.createdAt)]))
      .watch();

  Future<List<LearnerProfileRow>> getAll() => (_db.select(_db.learnerProfiles)
        ..orderBy([(p) => OrderingTerm.asc(p.createdAt)]))
      .get();

  Future<LearnerProfileRow?> findById(String profileId) =>
      (_db.select(_db.learnerProfiles)
            ..where((p) => p.profileId.equals(profileId)))
          .getSingleOrNull();

  /// Crée (si `profileId` est nul) ou met à jour un profil validé.
  Future<String> save(ProfileDraft draft) async {
    final errors = draft.validate();
    if (errors.isNotEmpty) throw ProfileValidationException(errors);

    final id = draft.profileId ?? _uuid.v4();
    final tutees = await _eligibleTutees(draft, id);
    final companion = LearnerProfilesCompanion(
      profileId: Value(id),
      displayName: Value(draft.displayName.trim()),
      avatarId: Value(draft.avatarId),
      ageBand: Value(draft.ageBand),
      role: Value(draft.role),
      learningLocale: Value(draft.learningLocale),
      decimalSeparator: Value(draft.decimalSeparator),
      interestsJson: Value(jsonEncode(draft.interests)),
      dailyLimitMinutes: Value(draft.dailyLimitMinutes),
      ttsEnabled: Value(draft.ttsEnabled),
      tutoredProfileIdsJson: Value(jsonEncode(tutees)),
      learningTrack: Value(draft.learningTrack),
    );

    await _db.transaction(() async {
      if (draft.profileId == null) {
        await _db.into(_db.learnerProfiles).insert(
              companion.copyWith(
                createdAt: Value(_now().millisecondsSinceEpoch),
              ),
            );
      } else {
        final updated = await (_db.update(_db.learnerProfiles)
              ..where((p) => p.profileId.equals(id)))
            .write(companion);
        if (updated == 0) {
          throw StateError('Profil introuvable : $id');
        }
      }
    });
    return id;
  }

  /// Liens de tutorat conservés : profils existants, plus jeunes que le
  /// tuteur et apprenants (jamais lui-même ni un profil Éveil).
  Future<List<String>> _eligibleTutees(ProfileDraft draft, String id) async {
    if (draft.role != LearnerRole.tutor || draft.tutoredProfileIds.isEmpty) {
      return const [];
    }
    final rows = await (_db.select(_db.learnerProfiles)
          ..where((p) => p.profileId.isIn(draft.tutoredProfileIds)))
        .get();
    final eligible = {
      for (final r in rows)
        if (r.profileId != id &&
            ProfileDraft.canBeTutoredBy(
              tuteeBand: r.ageBand,
              tuteeRole: r.role,
              tutorBand: draft.ageBand,
            ))
          r.profileId,
    };
    return [
      for (final t in draft.tutoredProfileIds)
        if (eligible.contains(t)) t,
    ];
  }

  /// Profils qu'un tuteur peut guider (liens valides uniquement).
  Future<List<LearnerProfileRow>> tutoredProfiles(String tutorId) async {
    final tutor = await findById(tutorId);
    if (tutor == null || tutor.role != LearnerRole.tutor) return const [];
    final ids = decodeIds(tutor.tutoredProfileIdsJson);
    if (ids.isEmpty) return const [];
    final rows = await (_db.select(_db.learnerProfiles)
          ..where((p) => p.profileId.isIn(ids))
          ..orderBy([(p) => OrderingTerm.asc(p.createdAt)]))
        .get();
    return [
      for (final r in rows)
        if (ProfileDraft.canBeTutoredBy(
          tuteeBand: r.ageBand,
          tuteeRole: r.role,
          tutorBand: tutor.ageBand,
        ))
          r,
    ];
  }

  /// Lie [tuteeId] au tuteur [tutorId] (Mode Classe, T6.2) si le lien est
  /// autorisé ; renvoie `false` sinon.
  Future<bool> linkTutee(String tutorId, String tuteeId) async {
    final tutor = await findById(tutorId);
    final tutee = await findById(tuteeId);
    if (tutor == null ||
        tutee == null ||
        tutor.role != LearnerRole.tutor ||
        tutorId == tuteeId ||
        !ProfileDraft.canBeTutoredBy(
          tuteeBand: tutee.ageBand,
          tuteeRole: tutee.role,
          tutorBand: tutor.ageBand,
        )) {
      return false;
    }
    final ids = decodeIds(tutor.tutoredProfileIdsJson);
    if (!ids.contains(tuteeId)) {
      ids.add(tuteeId);
      await (_db.update(_db.learnerProfiles)
            ..where((p) => p.profileId.equals(tutorId)))
          .write(
        LearnerProfilesCompanion(tutoredProfileIdsJson: Value(jsonEncode(ids))),
      );
    }
    return true;
  }

  /// Supprime un profil, sa progression (cascade) et les liens de tutorat
  /// qui le référencent.
  Future<void> delete(String profileId) => _db.transaction(() async {
        await (_db.delete(_db.learnerProfiles)
              ..where((p) => p.profileId.equals(profileId)))
            .go();
        final tutors = await (_db.select(_db.learnerProfiles)
              ..where((p) => p.role.equalsValue(LearnerRole.tutor)))
            .get();
        for (final tutor in tutors) {
          final ids = decodeIds(tutor.tutoredProfileIdsJson);
          if (ids.remove(profileId)) {
            await (_db.update(_db.learnerProfiles)
                  ..where((p) => p.profileId.equals(tutor.profileId)))
                .write(
              LearnerProfilesCompanion(
                tutoredProfileIdsJson: Value(jsonEncode(ids)),
              ),
            );
          }
        }
      });

  static List<String> decodeIds(String json) =>
      (jsonDecode(json) as List<Object?>).whereType<String>().toList();

  static ProfileDraft toDraft(LearnerProfileRow row) => ProfileDraft(
        profileId: row.profileId,
        displayName: row.displayName,
        avatarId: row.avatarId,
        ageBand: row.ageBand,
        role: row.role,
        learningLocale: row.learningLocale,
        decimalSeparator: row.decimalSeparator,
        interests: decodeIds(row.interestsJson),
        dailyLimitMinutes: row.dailyLimitMinutes,
        ttsEnabled: row.ttsEnabled,
        tutoredProfileIds: decodeIds(row.tutoredProfileIdsJson),
        learningTrack: row.learningTrack,
      );
}

final profileRepositoryProvider = Provider<ProfileRepository>(
  (ref) => ProfileRepository(
    ref.watch(appDatabaseProvider),
    ref.watch(clockProvider),
  ),
);

final profilesProvider = StreamProvider<List<LearnerProfileRow>>(
  (ref) => ref.watch(profileRepositoryProvider).watchAll(),
);
