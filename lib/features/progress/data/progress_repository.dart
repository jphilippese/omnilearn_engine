import 'dart:convert';

import 'package:drift/drift.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';

import '../../../core/database/app_database.dart';
import '../../../core/providers.dart';
import '../../assessment/data/assessment_repository.dart';
import '../../assessment/domain/concept_assessment.dart';
import '../../session/data/learning_repository.dart';

/// Temps d'activité d'une journée (heure locale).
class DailyScreenTime {
  const DailyScreenTime(this.day, this.duration);

  /// Minuit local du jour.
  final DateTime day;
  final Duration duration;
}

/// Erreur type fréquente, avec sa remédiation conseillée.
class FrequentMisconception {
  const FrequentMisconception({
    required this.misconceptionId,
    required this.count,
    required this.description,
    this.remediationConceptName,
  });

  final String misconceptionId;
  final int count;
  final String description;
  final String? remediationConceptName;
}

/// Bilan d'un profil pour le parent, calculé localement depuis la base.
class ProgressReport {
  const ProgressReport({
    required this.days,
    required this.concepts,
    required this.misconceptions,
    required this.assessments,
    required this.tutoredReceived,
    required this.tutoredReceivedTime,
  });

  /// Les 7 derniers jours, du plus ancien à aujourd'hui.
  final List<DailyScreenTime> days;

  /// Concepts du fil accessibles au profil, avec maîtrises.
  final List<ConceptProgress> concepts;

  /// Erreurs types les plus fréquentes (3 max), de la plus fréquente.
  final List<FrequentMisconception> misconceptions;

  /// Résultats de tests par concept (seulement ceux qui en ont).
  final Map<String, ConceptAssessment> assessments;

  /// Tentatives faites en séance accompagnée par un tuteur.
  final int tutoredReceived;
  final Duration tutoredReceivedTime;

  Duration get weekTotal =>
      days.fold(Duration.zero, (sum, d) => sum + d.duration);

  bool get isEmpty =>
      weekTotal == Duration.zero &&
      concepts.every((c) => c.masteryPct == 0) &&
      assessments.isEmpty;
}

/// Calcul du tableau de bord parent de progression (T3.6).
class ProgressRepository {
  ProgressRepository(this._db, this._learning, this._assessments, this._now);

  final AppDatabase _db;
  final LearningRepository _learning;
  final AssessmentRepository _assessments;
  final DateTime Function() _now;

  static const days = 7;
  static const topMisconceptions = 3;

  Future<ProgressReport> report(
    LearnerProfileRow profile,
    AppLocale parentLocale,
  ) async {
    final id = profile.profileId;
    final (daily, concepts, misconceptions, assessments, tutored) = await (
      _dailyScreenTime(id),
      _learning.conceptPath(id, profile.ageBand),
      frequentMisconceptions(id, parentLocale),
      _assessments.assessments(id),
      _tutored(id),
    ).wait;
    return ProgressReport(
      days: daily,
      concepts: concepts,
      misconceptions: misconceptions,
      assessments: {
        for (final e in assessments.entries)
          if (e.value.preDone || e.value.postDone) e.key: e.value,
      },
      tutoredReceived: tutored.$1,
      tutoredReceivedTime: tutored.$2,
    );
  }

  Future<List<DailyScreenTime>> _dailyScreenTime(String profileId) async {
    final now = _now();
    final today = DateTime(now.year, now.month, now.day);
    final start = DateTime(today.year, today.month, today.day - (days - 1));
    final rows = await (_db.selectOnly(_db.attemptEvents)
          ..addColumns([
            _db.attemptEvents.recordedAt,
            _db.attemptEvents.durationMs,
          ])
          ..where(
            _db.attemptEvents.profileId.equals(profileId) &
                _db.attemptEvents.recordedAt.isBiggerOrEqualValue(
                  start.millisecondsSinceEpoch,
                ),
          ))
        .get();
    final totals = List.filled(days, 0);
    for (final r in rows) {
      final at = DateTime.fromMillisecondsSinceEpoch(
        r.read(_db.attemptEvents.recordedAt)!,
      );
      final day = DateTime(at.year, at.month, at.day);
      // Jours calendaires (changements d'heure compris).
      final index = _dayIndex(start, day);
      if (index >= 0 && index < days) {
        totals[index] += r.read(_db.attemptEvents.durationMs)!;
      }
    }
    return [
      for (var i = 0; i < days; i++)
        DailyScreenTime(
          DateTime(start.year, start.month, start.day + i),
          Duration(milliseconds: totals[i]),
        ),
    ];
  }

  static int _dayIndex(DateTime start, DateTime day) {
    for (var i = 0; i < days; i++) {
      final d = DateTime(start.year, start.month, start.day + i);
      if (d == day) return i;
    }
    return -1;
  }

  /// Erreurs types les plus fréquentes de [profileId] (décrites dans
  /// [locale]), de la plus fréquente ; [limit] au plus.
  Future<List<FrequentMisconception>> frequentMisconceptions(
    String profileId,
    AppLocale locale, {
    int limit = topMisconceptions,
  }) async {
    final rows = await _db.customSelect(
      'SELECT a.detected_misconception_id AS id, COUNT(*) AS n, '
      'm.description_i18n_json AS description, c.name_i18n_json AS remedy '
      'FROM attempt_events a '
      'LEFT JOIN misconceptions m ON m.misconception_id = '
      'a.detected_misconception_id '
      'LEFT JOIN concepts c ON c.concept_id = m.remediation_concept_id '
      'WHERE a.profile_id = ?1 AND a.detected_misconception_id IS NOT NULL '
      'GROUP BY a.detected_misconception_id '
      'ORDER BY n DESC, id ASC LIMIT ?2',
      variables: [
        Variable.withString(profileId),
        Variable.withInt(limit),
      ],
      readsFrom: {_db.attemptEvents, _db.misconceptions, _db.concepts},
    ).get();
    String? localized(String? json) {
      if (json == null) return null;
      final decoded = jsonDecode(json);
      if (decoded is! Map) return null;
      final value = decoded[locale.code] ?? decoded[AppLocale.en.code];
      return value is String ? value : null;
    }

    return [
      for (final r in rows)
        FrequentMisconception(
          misconceptionId: r.read<String>('id'),
          count: r.read<int>('n'),
          description: localized(r.readNullable<String>('description')) ??
              r.read<String>('id'),
          remediationConceptName: localized(r.readNullable<String>('remedy')),
        ),
    ];
  }

  Future<(int, Duration)> _tutored(String profileId) async {
    final count = _db.attemptEvents.eventId.count();
    final total = _db.attemptEvents.durationMs.sum();
    final row = await (_db.selectOnly(_db.attemptEvents)
          ..addColumns([count, total])
          ..where(
            _db.attemptEvents.profileId.equals(profileId) &
                _db.attemptEvents.isTutoredSession.equals(true),
          ))
        .getSingle();
    return (
      row.read(count) ?? 0,
      Duration(milliseconds: row.read(total) ?? 0),
    );
  }
}

final progressRepositoryProvider = Provider<ProgressRepository>(
  (ref) => ProgressRepository(
    ref.watch(appDatabaseProvider),
    ref.watch(learningRepositoryProvider),
    ref.watch(assessmentRepositoryProvider),
    ref.watch(clockProvider),
  ),
);
