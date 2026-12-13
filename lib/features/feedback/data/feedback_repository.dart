import 'dart:io';

import 'package:drift/drift.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:path/path.dart' as p;
import 'package:uuid/uuid.dart';

import '../../../core/database/app_database.dart';
import '../../../core/providers.dart';

/// Contenu sur lequel porte un retour : un item ou une micro-leçon.
sealed class FeedbackTarget {
  const FeedbackTarget();

  String get key;
}

final class ItemFeedbackTarget extends FeedbackTarget {
  const ItemFeedbackTarget(this.itemId);

  final String itemId;

  @override
  String get key => 'item:$itemId';
}

final class LessonFeedbackTarget extends FeedbackTarget {
  const LessonFeedbackTarget(this.conceptId);

  final String conceptId;

  @override
  String get key => 'lesson:$conceptId';
}

/// Retours du pilote (TP.3) : « J'ai compris », « Je n'ai pas compris »,
/// « Je crois qu'il y a une erreur ». Stockés localement uniquement.
class FeedbackRepository {
  FeedbackRepository(
    this._db,
    this._now, {
    Uuid uuid = const Uuid(),
  }) : _uuid = uuid;

  final AppDatabase _db;
  final DateTime Function() _now;
  final Uuid _uuid;

  /// Un retour n'est proposé ni aux profils Éveil (aucune donnée
  /// enregistrée), ni hors profil.
  static bool acceptsFeedback(LearnerProfileRow profile) =>
      profile.role != LearnerRole.early && profile.ageBand != AgeBand.early3to5;

  /// Le commentaire facultatif est réservé aux profils adultes et tuteurs :
  /// jamais de texte libre pour un enfant.
  static bool mayComment(LearnerProfileRow profile) =>
      profile.role == LearnerRole.tutor || profile.ageBand == AgeBand.adult;

  /// Enregistre (ou remplace) le retour du profil sur ce contenu.
  Future<void> record({
    required LearnerProfileRow profile,
    required FeedbackTarget target,
    required FeedbackKind kind,
    String? comment,
  }) async {
    if (!acceptsFeedback(profile)) {
      throw StateError('retours désactivés pour ce profil');
    }
    final text = comment?.trim();
    if (text != null && text.isNotEmpty && !mayComment(profile)) {
      throw StateError('commentaire réservé aux adultes et tuteurs');
    }
    final kept = text == null || text.isEmpty
        ? null
        : text.length > feedbackCommentMaxLength
            ? text.substring(0, feedbackCommentMaxLength)
            : text;
    await _db.into(_db.contentFeedback).insert(
          ContentFeedbackCompanion.insert(
            feedbackId: _uuid.v4(),
            profileId: profile.profileId,
            targetKey: target.key,
            itemId: Value(switch (target) {
              ItemFeedbackTarget(:final itemId) => itemId,
              LessonFeedbackTarget() => null,
            }),
            conceptId: Value(switch (target) {
              LessonFeedbackTarget(:final conceptId) => conceptId,
              ItemFeedbackTarget() => null,
            }),
            kind: kind,
            comment: Value(kept),
            recordedAt: _now().millisecondsSinceEpoch,
          ),
          onConflict: DoUpdate(
            (_) => ContentFeedbackCompanion(
              kind: Value(kind),
              comment: Value(kept),
              recordedAt: Value(_now().millisecondsSinceEpoch),
            ),
            target: [
              _db.contentFeedback.profileId,
              _db.contentFeedback.targetKey,
            ],
          ),
        );
  }

  Future<ContentFeedbackRow?> find(String profileId, FeedbackTarget target) =>
      (_db.select(_db.contentFeedback)
            ..where(
              (f) =>
                  f.profileId.equals(profileId) &
                  f.targetKey.equals(target.key),
            ))
          .getSingleOrNull();

  /// Résumé anonyme du pilote (Markdown) : par contenu, le nombre de
  /// retours de chaque type, les tranches d'âge et les commentaires
  /// d'adultes. Aucun prénom, aucun identifiant de profil.
  Future<String> pilotSummary() async {
    final rows = await (_db.select(_db.contentFeedback).join([
      innerJoin(
        _db.learnerProfiles,
        _db.learnerProfiles.profileId.equalsExp(_db.contentFeedback.profileId),
      ),
    ])
          ..orderBy([OrderingTerm.asc(_db.contentFeedback.targetKey)]))
        .get();
    final byTarget = <String, List<(ContentFeedbackRow, AgeBand)>>{};
    for (final row in rows) {
      final feedback = row.readTable(_db.contentFeedback);
      byTarget.putIfAbsent(feedback.targetKey, () => []).add(
        (feedback, row.readTable(_db.learnerProfiles).ageBand),
      );
    }
    int count(Iterable<(ContentFeedbackRow, AgeBand)> list, FeedbackKind k) =>
        list.where((e) => e.$1.kind == k).length;

    final all = byTarget.values.expand((l) => l).toList();
    final out = StringBuffer()
      ..writeln('# Retours du pilote OmniLearn')
      ..writeln()
      ..writeln('- Exporté le ${_day(_now())} · contenus : '
          '${byTarget.length} · retours : ${all.length}')
      ..writeln('- Compris : ${count(all, FeedbackKind.understood)} · '
          'pas compris : ${count(all, FeedbackKind.notUnderstood)} · '
          'erreur signalée : ${count(all, FeedbackKind.errorSuspected)}')
      ..writeln('- Anonyme : ni prénom ni identifiant de profil, seulement '
          'la tranche d\'âge.')
      ..writeln();
    // Les erreurs signalées d'abord : ce sont elles qu'il faut relire.
    final targets = byTarget.keys.toList()
      ..sort((a, b) {
        final errors = count(byTarget[b]!, FeedbackKind.errorSuspected)
            .compareTo(count(byTarget[a]!, FeedbackKind.errorSuspected));
        return errors != 0 ? errors : a.compareTo(b);
      });
    for (final key in targets) {
      final list = byTarget[key]!;
      final bands = {for (final e in list) e.$2.code}.toList()..sort();
      out
        ..writeln('## `$key`')
        ..writeln()
        ..writeln('- Compris : ${count(list, FeedbackKind.understood)} · '
            'pas compris : ${count(list, FeedbackKind.notUnderstood)} · '
            'erreur signalée : ${count(list, FeedbackKind.errorSuspected)}')
        ..writeln('- Tranches d\'âge : ${bands.join(', ')}');
      for (final (feedback, _) in list) {
        final comment = feedback.comment;
        if (comment != null) {
          out.writeln('- Commentaire (${feedback.kind.code}) : '
              '${comment.replaceAll('\n', ' ')}');
        }
      }
      out.writeln();
    }
    return out.toString();
  }

  /// Écrit le résumé dans [dir] (dossier des sauvegardes).
  Future<File> exportSummary(Directory dir) async {
    final stamp = _now().toIso8601String().replaceAll(RegExp(r'[:.]'), '-');
    await dir.create(recursive: true);
    final file = File(p.join(dir.path, 'omnilearn-retours-$stamp.md'));
    await file.writeAsString(await pilotSummary(), flush: true);
    return file;
  }

  static String _day(DateTime d) => '${d.year.toString().padLeft(4, '0')}-'
      '${d.month.toString().padLeft(2, '0')}-'
      '${d.day.toString().padLeft(2, '0')}';
}

final feedbackRepositoryProvider = Provider<FeedbackRepository>(
  (ref) => FeedbackRepository(
    ref.watch(appDatabaseProvider),
    ref.watch(clockProvider),
  ),
);
