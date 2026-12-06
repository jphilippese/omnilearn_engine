import '../../../core/database/enums.dart';

/// Club Famille (T4.7) : règles pures, sans base ni Flutter.
///
/// Tout est coopératif : aucune comparaison ni classement entre enfants.
abstract final class FamilyClub {
  /// Paliers de série (jours consécutifs) affichés sur le mur.
  static const streakMilestones = [3, 7, 14, 30, 60, 100];

  /// Objectif hebdomadaire par défaut : 5 activités réussies par profil
  /// qui apprend, au moins 5.
  static int defaultWeeklyGoal(int learnerCount) =>
      learnerCount < 1 ? 5 : 5 * learnerCount;

  /// Bornes et pas de l'objectif réglable par le parent (sans saisie libre).
  static const minGoal = 5;
  static const maxGoal = 200;
  static const goalStep = 5;

  /// Seuil de réussite d'un post-test et de maîtrise d'un concept (%).
  static const passPct = 80.0;

  /// Les profils Éveil n'enregistrent rien : ni série, ni kudos, ni mur.
  static bool takesPart(LearnerRole role) => role != LearnerRole.early;
}

/// Jour civil local (minuit), base des séries de régularité.
DateTime dayOf(DateTime t) => DateTime(t.year, t.month, t.day);

/// Semaine du défi : du lundi 00:00 (local) au lundi suivant.
class FamilyWeek {
  FamilyWeek._(this.start);

  factory FamilyWeek.of(DateTime now) {
    final today = dayOf(now);
    return FamilyWeek._(
      DateTime(today.year, today.month, today.day - (today.weekday - 1)),
    );
  }

  final DateTime start;

  /// Calendaire (pas `add(Duration(days: 7))`, faux aux changements d'heure).
  DateTime get end => DateTime(start.year, start.month, start.day + 7);

  bool contains(DateTime t) => !t.isBefore(start) && t.isBefore(end);
}

/// Série de régularité : jours consécutifs avec au moins une activité.
class Streak {
  const Streak(
      {required this.current, required this.best, this.runs = const []});

  /// [days] : jours (n'importe quelle heure) où le profil a eu une activité.
  /// La série courante reste vivante tant que le dernier jour actif est
  /// aujourd'hui ou hier.
  factory Streak.from(Iterable<DateTime> days, DateTime now) {
    final sorted = {for (final d in days) dayOf(d)}.toList()..sort();
    final runs = <StreakRun>[];
    for (final d in sorted) {
      if (runs.isNotEmpty && _next(runs.last.end) == d) {
        runs.last = StreakRun(runs.last.start, d);
      } else {
        runs.add(StreakRun(d, d));
      }
    }
    final today = dayOf(now);
    final yesterday = DateTime(today.year, today.month, today.day - 1);
    final current = runs.isNotEmpty &&
            (runs.last.end == today || runs.last.end == yesterday)
        ? runs.last.length
        : 0;
    final best = runs.fold(0, (m, r) => r.length > m ? r.length : m);
    return Streak(current: current, best: best, runs: runs);
  }

  static DateTime _next(DateTime d) => DateTime(d.year, d.month, d.day + 1);

  final int current;
  final int best;
  final List<StreakRun> runs;

  /// Paliers atteints, avec le jour où chacun l'a été.
  List<(int, DateTime)> milestones() => [
        for (final run in runs)
          for (final m in FamilyClub.streakMilestones)
            if (run.length >= m)
              (
                m,
                DateTime(
                    run.start.year, run.start.month, run.start.day + m - 1),
              ),
      ];
}

class StreakRun {
  StreakRun(this.start, this.end);

  final DateTime start;
  final DateTime end;

  /// Jours calendaires (indépendant des changements d'heure).
  int get length =>
      DateTime.utc(end.year, end.month, end.day)
          .difference(DateTime.utc(start.year, start.month, start.day))
          .inDays +
      1;
}

/// Défi coopératif de la semaine : une seule progression partagée.
class FamilyChallenge {
  const FamilyChallenge({
    required this.week,
    required this.goal,
    required this.progress,
    this.reachedAt,
  });

  final FamilyWeek week;
  final int goal;
  final int progress;
  final DateTime? reachedAt;

  bool get reached => progress >= goal;
  double get fraction => goal == 0 ? 1 : (progress / goal).clamp(0, 1);
}

enum AchievementKind {
  conceptMastered,
  postTestPassed,
  streak,
  familyChallenge
}

/// Exploit affiché sur le mur (ordre chronologique, sans score).
class Achievement {
  const Achievement({
    required this.kind,
    required this.at,
    this.profileId,
    this.conceptId,
    this.days,
  });

  final AchievementKind kind;
  final DateTime at;

  /// Null pour un exploit familial.
  final String? profileId;
  final String? conceptId;

  /// Palier de série (jours).
  final int? days;

  String get id => [kind.name, profileId, conceptId, days].join(':');
}
