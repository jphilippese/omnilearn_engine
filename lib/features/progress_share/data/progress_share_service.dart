import 'dart:convert';
import 'dart:io';

import 'package:drift/drift.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:path/path.dart' as p;
import 'package:uuid/uuid.dart';

import '../../../core/database/app_database.dart';
import '../../../core/providers.dart';
import '../../backup/data/backup_service.dart';
import '../../backup/data/omni_backup_codec.dart';
import '../../classroom/data/classroom_repository.dart';
import '../../classroom/domain/classroom.dart';
import '../../family_club/data/family_club_repository.dart';
import '../../profiles/data/profile_repository.dart';
import '../../progress/data/progress_repository.dart';
import '../../session/data/learning_repository.dart';
import '../domain/progress_summary.dart';

/// Issue d'un import `.omniprogress`.
enum ProgressImportOutcome {
  /// Premier résumé de cet élève pour ce tuteur.
  added,

  /// Résumé plus récent : il remplace le précédent.
  updated,

  /// Résumé plus ancien que celui déjà importé : ignoré.
  outdated,
}

/// Résumé importé, tel qu'affiché dans « Ma Classe ».
class RemoteLearner {
  const RemoteLearner({
    required this.summary,
    required this.importedAt,
    this.currentConceptName,
    this.misconceptions = const [],
  });
  final ProgressSummary summary;
  final DateTime importedAt;

  /// Nom localisé du concept en cours (contenu local de l'app).
  final String? currentConceptName;

  /// Erreurs fréquentes décrites localement : (description, nombre).
  final List<(String, int)> misconceptions;
}

/// Export par l'élève / import par le tuteur d'un résumé de progression
/// chiffré (T6.3), pour suivre un élève à distance sans serveur.
///
/// Conteneur : celui des sauvegardes `.omni` (AES-256-GCM, clé PBKDF2 du
/// code), avec le code de partage à 4 chiffres choisi par l'élève et donné
/// de vive voix au tuteur.
class ProgressShareService {
  ProgressShareService(
    this._db,
    this._codec,
    this._profiles,
    this._learning,
    this._progress,
    this._club,
    this._classroom,
    this._now, {
    Uuid uuid = const Uuid(),
  }) : _uuid = uuid;

  static const directoryName = 'progress';

  final AppDatabase _db;
  final OmniBackupCodec _codec;
  final ProfileRepository _profiles;
  final LearningRepository _learning;
  final ProgressRepository _progress;
  final FamilyClubRepository _club;
  final ClassroomRepository _classroom;
  final DateTime Function() _now;
  final Uuid _uuid;

  /// Résumé du profil [profileId] (apprenant uniquement : ni Éveil, qui
  /// n'enregistre rien, ni tuteur).
  Future<ProgressSummary> buildSummary(String profileId) async {
    final profile = await _profiles.findById(profileId);
    if (profile == null || profile.role != LearnerRole.learner) {
      throw ArgumentError.value(profileId, 'profileId', 'apprenant attendu');
    }
    final (path, streaks, last, errors) = await (
      _learning.conceptPath(profileId, profile.ageBand),
      _club.streaks([profile]),
      _classroom.lastSessionAt(profileId),
      _progress.frequentMisconceptions(
        profileId,
        AppLocale.en,
        limit: ProgressSummary.maxMisconceptions,
      ),
    ).wait;
    return ProgressSummary(
      learnerKey: profile.profileId,
      displayName: profile.displayName,
      avatarId: profile.avatarId,
      ageBand: profile.ageBand,
      exportedAt: _now(),
      globalMasteryPct: Classroom.globalMastery(path),
      streakDays: streaks[profileId]?.current ?? 0,
      lastSessionAt: last,
      currentConceptId: Classroom.currentConcept(path)?.conceptId,
      concepts: [
        for (final c in path)
          if (c.masteryPct > 0) ConceptMastery(c.conceptId, c.masteryPct),
      ],
      assignments: [
        for (final a in ClassroomRepository.assignmentsIn(profile, path))
          ConceptMastery(a.conceptId, a.concept.masteryPct),
      ],
      misconceptions: [
        for (final m in errors) MisconceptionCount(m.misconceptionId, m.count),
      ],
    );
  }

  Future<Uint8List> exportBytes(String profileId, String code) async =>
      _codec.encrypt((await buildSummary(profileId)).toJson(), code);

  Future<File> exportToDirectory(
    Directory dir,
    String profileId,
    String code,
  ) async {
    final summary = await buildSummary(profileId);
    final bytes = await _codec.encrypt(summary.toJson(), code);
    final name = summary.displayName
        .replaceAll(RegExp(r'[^A-Za-z0-9_-]+'), '_')
        .replaceAll(RegExp('^_+|_+\$'), '');
    final stamp = _now().toIso8601String().replaceAll(RegExp(r'[:.]'), '-');
    final file = File(
      p.join(
        dir.path,
        'progres-${name.isEmpty ? 'eleve' : name}-$stamp'
        '${ProgressSummary.fileExtension}',
      ),
    );
    await file.writeAsBytes(bytes, flush: true);
    return file;
  }

  /// Déchiffre et valide un résumé. Lève [OmniBackupAuthException] (code
  /// faux ou fichier altéré), [OmniBackupFormatException] ou
  /// [ProgressSummaryFormatException].
  Future<ProgressSummary> decode(Uint8List bytes, String code) async {
    final json = await _codec.decrypt(bytes, code);
    return ProgressSummary.fromJson(json);
  }

  /// Importe un résumé dans « Ma Classe » du tuteur [tutorId] : un seul
  /// résumé (le plus récent) par élève.
  Future<(ProgressImportOutcome, ProgressSummary)> importBytes(
    String tutorId,
    Uint8List bytes,
    String code,
  ) async {
    final tutor = await _profiles.findById(tutorId);
    if (tutor == null || tutor.role != LearnerRole.tutor) {
      throw ArgumentError.value(tutorId, 'tutorId', 'tuteur attendu');
    }
    final summary = await decode(bytes, code);
    final existing = await (_db.select(_db.classProgressImports)
          ..where(
            (r) =>
                r.tutorProfileId.equals(tutorId) &
                r.learnerKey.equals(summary.learnerKey),
          ))
        .getSingleOrNull();
    final exportedAt = summary.exportedAt.millisecondsSinceEpoch;
    if (existing != null && existing.exportedAt > exportedAt) {
      return (ProgressImportOutcome.outdated, summary);
    }
    final row = ClassProgressImportsCompanion.insert(
      importId: existing?.importId ?? _uuid.v4(),
      tutorProfileId: tutorId,
      learnerKey: summary.learnerKey,
      displayName: summary.displayName,
      avatarId: summary.avatarId,
      ageBand: summary.ageBand,
      // Ré-encodé après validation : seul le contenu reconnu est conservé.
      summaryJson: jsonEncode(summary.toJson()),
      exportedAt: exportedAt,
      importedAt: _now().millisecondsSinceEpoch,
    );
    await _db.into(_db.classProgressImports).insertOnConflictUpdate(row);
    return (
      existing == null
          ? ProgressImportOutcome.added
          : ProgressImportOutcome.updated,
      summary,
    );
  }

  Future<(ProgressImportOutcome, ProgressSummary)> importFromFile(
    String tutorId,
    File file,
    String code,
  ) async =>
      importBytes(tutorId, await file.readAsBytes(), code);

  /// Élèves suivis à distance par [tutorId], par prénom ; noms de concepts
  /// et erreurs types décrits dans [locale] depuis le contenu local.
  Future<List<RemoteLearner>> remoteLearners(
    String tutorId,
    AppLocale locale,
  ) async {
    final rows = await (_db.select(_db.classProgressImports)
          ..where((r) => r.tutorProfileId.equals(tutorId))
          ..orderBy([(r) => OrderingTerm.asc(r.displayName)]))
        .get();
    String? text(String? json) {
      if (json == null) return null;
      final decoded = jsonDecode(json);
      if (decoded is! Map) return null;
      final value = decoded[locale.code] ?? decoded[AppLocale.en.code];
      return value is String ? value : null;
    }

    final result = <RemoteLearner>[];
    for (final r in rows) {
      final summary = ProgressSummary.fromJson(
        (jsonDecode(r.summaryJson) as Map).cast<String, Object?>(),
      );
      final current = summary.currentConceptId;
      final concept = current == null
          ? null
          : await (_db.select(_db.concepts)
                ..where((c) => c.conceptId.equals(current)))
              .getSingleOrNull();
      final errors = <(String, int)>[];
      for (final m in summary.misconceptions) {
        final row = await (_db.select(_db.misconceptions)
              ..where((x) => x.misconceptionId.equals(m.misconceptionId)))
            .getSingleOrNull();
        errors.add(
          (text(row?.descriptionI18nJson) ?? m.misconceptionId, m.count),
        );
      }
      result.add(
        RemoteLearner(
          summary: summary,
          importedAt: DateTime.fromMillisecondsSinceEpoch(r.importedAt),
          currentConceptName:
              current == null ? null : text(concept?.nameI18nJson) ?? current,
          misconceptions: errors,
        ),
      );
    }
    return result;
  }

  Future<void> removeRemote(String tutorId, String learnerKey) =>
      (_db.delete(_db.classProgressImports)
            ..where(
              (r) =>
                  r.tutorProfileId.equals(tutorId) &
                  r.learnerKey.equals(learnerKey),
            ))
          .go();

  static Future<List<File>> listFiles(Directory dir) async {
    if (!dir.existsSync()) return const [];
    final files = await dir
        .list()
        .where(
          (e) => e is File && e.path.endsWith(ProgressSummary.fileExtension),
        )
        .cast<File>()
        .toList();
    files.sort((a, b) => b.path.compareTo(a.path));
    return files;
  }
}

final progressShareServiceProvider = Provider<ProgressShareService>(
  (ref) => ProgressShareService(
    ref.watch(appDatabaseProvider),
    ref.watch(omniBackupCodecProvider),
    ref.watch(profileRepositoryProvider),
    ref.watch(learningRepositoryProvider),
    ref.watch(progressRepositoryProvider),
    ref.watch(familyClubRepositoryProvider),
    ref.watch(classroomRepositoryProvider),
    ref.watch(clockProvider),
  ),
);

final progressDirectoryProvider = FutureProvider<Directory>(
  (ref) => BackupService.exchangeDirectory(ProgressShareService.directoryName),
);

final remoteLearnersProvider =
    FutureProvider.autoDispose.family<List<RemoteLearner>, (String, AppLocale)>(
  (ref, key) =>
      ref.watch(progressShareServiceProvider).remoteLearners(key.$1, key.$2),
);
