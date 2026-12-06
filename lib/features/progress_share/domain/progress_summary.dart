import '../../../core/database/app_database.dart';

/// Fichier `.omniprogress` illisible ou non conforme.
class ProgressSummaryFormatException implements Exception {
  const ProgressSummaryFormatException(this.message);
  final String message;
  @override
  String toString() => 'ProgressSummaryFormatException: $message';
}

/// Maîtrise d'un concept dans le résumé.
class ConceptMastery {
  const ConceptMastery(this.conceptId, this.masteryPct);
  final String conceptId;
  final double masteryPct;
}

/// Erreur type fréquente dans le résumé (identifiant + nombre).
class MisconceptionCount {
  const MisconceptionCount(this.misconceptionId, this.count);
  final String misconceptionId;
  final int count;
}

/// Résumé de progression `.omniprogress` (T6.3) : léger et sans donnée
/// sensible. Ni tentatives, ni réponses, ni centres d'intérêt, ni PIN,
/// ni langue : prénom/pseudo, avatar, tranche d'âge et indicateurs.
class ProgressSummary {
  const ProgressSummary({
    required this.learnerKey,
    required this.displayName,
    required this.avatarId,
    required this.ageBand,
    required this.exportedAt,
    required this.globalMasteryPct,
    required this.streakDays,
    required this.lastSessionAt,
    required this.currentConceptId,
    required this.concepts,
    required this.assignments,
    required this.misconceptions,
  });

  static const format = 'omnilearn-progress';
  static const version = 1;
  static const fileExtension = '.omniprogress';

  /// Bornes de validation (fichier venu d'un autre appareil).
  static const maxConcepts = 200;
  static const maxAssignments = 3;
  static const maxMisconceptions = 5;
  static const maxIdLength = 64;

  /// Identifiant du profil sur l'appareil de l'élève.
  final String learnerKey;
  final String displayName;
  final String avatarId;
  final AgeBand ageBand;
  final DateTime exportedAt;
  final double globalMasteryPct;
  final int streakDays;
  final DateTime? lastSessionAt;
  final String? currentConceptId;

  /// Concepts travaillés (maîtrise > 0), dans l'ordre du fil.
  final List<ConceptMastery> concepts;

  /// Devoirs du tuteur et leur maîtrise.
  final List<ConceptMastery> assignments;
  final List<MisconceptionCount> misconceptions;

  int get assignmentsDone =>
      assignments.where((a) => a.masteryPct >= 80).length;

  Map<String, Object?> toJson() => {
        'format': format,
        'version': version,
        'learner': {
          'key': learnerKey,
          'displayName': displayName,
          'avatarId': avatarId,
          'ageBand': ageBand.code,
        },
        'exportedAt': exportedAt.millisecondsSinceEpoch,
        'globalMasteryPct': globalMasteryPct,
        'streakDays': streakDays,
        'lastSessionAt': lastSessionAt?.millisecondsSinceEpoch,
        'currentConceptId': currentConceptId,
        'concepts': [
          for (final c in concepts) {'id': c.conceptId, 'pct': c.masteryPct},
        ],
        'assignments': [
          for (final c in assignments) {'id': c.conceptId, 'pct': c.masteryPct},
        ],
        'misconceptions': [
          for (final m in misconceptions)
            {'id': m.misconceptionId, 'count': m.count},
        ],
      };

  /// Décode et valide strictement un résumé (types, bornes, tailles).
  factory ProgressSummary.fromJson(Map<String, Object?> json) {
    Never fail(String message) => throw ProgressSummaryFormatException(message);
    if (json['format'] != format) fail('type de contenu inconnu');
    final v = json['version'];
    if (v is! int || v > version) fail('version $v non supportée');
    final learner = json['learner'];
    if (learner is! Map<String, Object?>) fail('apprenant absent');

    String id(Object? value, String what) {
      if (value is! String ||
          value.isEmpty ||
          value.length > maxIdLength ||
          value.trim() != value) {
        fail('$what invalide');
      }
      return value;
    }

    double pct(Object? value) {
      if (value is! num || value.isNaN || value < 0 || value > 100) {
        fail('pourcentage invalide');
      }
      return value.toDouble();
    }

    DateTime? time(Object? value, {bool optional = false}) {
      if (value == null && optional) return null;
      if (value is! int || value < 0) fail('date invalide');
      return DateTime.fromMillisecondsSinceEpoch(value);
    }

    List<Map<String, Object?>> list(String key, int max) {
      final value = json[key];
      if (value is! List || value.length > max) fail('$key invalide');
      return [
        for (final e in value)
          if (e is Map<String, Object?>) e else fail('$key invalide'),
      ];
    }

    List<ConceptMastery> masteries(String key, int max) => [
          for (final e in list(key, max))
            ConceptMastery(id(e['id'], 'concept'), pct(e['pct'])),
        ];

    final name = learner['displayName'];
    if (name is! String ||
        name.trim().isEmpty ||
        name.length > 30 ||
        name.contains(RegExp(r'[\u0000-\u001F]'))) {
      fail('prénom invalide');
    }
    final band = learner['ageBand'];
    if (band is! String || !AgeBand.converter.codes.contains(band)) {
      fail('tranche d\'âge invalide');
    }
    final streak = json['streakDays'];
    if (streak is! int || streak < 0 || streak > 100000) fail('série invalide');
    final current = json['currentConceptId'];

    return ProgressSummary(
      learnerKey: id(learner['key'], 'identifiant'),
      displayName: name.trim(),
      avatarId: id(learner['avatarId'], 'avatar'),
      ageBand: AgeBand.converter.fromSql(band),
      exportedAt: time(json['exportedAt'])!,
      globalMasteryPct: pct(json['globalMasteryPct']),
      streakDays: streak,
      lastSessionAt: time(json['lastSessionAt'], optional: true),
      currentConceptId: current == null ? null : id(current, 'concept'),
      concepts: masteries('concepts', maxConcepts),
      assignments: masteries('assignments', maxAssignments),
      misconceptions: [
        for (final e in list('misconceptions', maxMisconceptions))
          MisconceptionCount(
            id(e['id'], 'erreur type'),
            switch (e['count']) {
              final int n when n > 0 => n,
              _ => fail('nombre invalide'),
            },
          ),
      ],
    );
  }
}
