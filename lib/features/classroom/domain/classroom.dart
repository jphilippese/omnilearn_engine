import 'dart:convert';

import '../../../core/database/app_database.dart';
import '../../family_club/domain/family_club.dart';
import '../../progress/data/progress_repository.dart';
import '../../session/data/learning_repository.dart';

/// Règles de « Ma Classe » (T6.2), sans base ni Flutter.
abstract final class Classroom {
  /// Concepts « À travailler » par apprenti.
  static const maxAssignments = 3;

  /// Erreurs types affichées par apprenti.
  static const topMisconceptions = 2;

  /// Un devoir est terminé quand la maîtrise du concept atteint ce seuil.
  static const donePct = FamilyClub.passPct;

  /// Objectif de classe par défaut : 5 activités réussies par apprenti.
  static int defaultWeeklyGoal(int apprentices) =>
      FamilyClub.defaultWeeklyGoal(apprentices);

  static List<String> decodeIds(String json) {
    final decoded = jsonDecode(json);
    return decoded is List ? decoded.whereType<String>().toList() : const [];
  }

  /// Concept en cours : le premier du fil qui n'est pas encore maîtrisé.
  static ConceptProgress? currentConcept(List<ConceptProgress> path) {
    for (final c in path) {
      if (c.masteryPct < donePct) return c;
    }
    return null;
  }

  /// Maîtrise globale : moyenne des maîtrises sur le fil de l'apprenti.
  static double globalMastery(List<ConceptProgress> path) => path.isEmpty
      ? 0
      : path.fold(0.0, (sum, c) => sum + c.masteryPct) / path.length;
}

/// Concept attribué, avec son avancement chez l'apprenti.
class AssignedConcept {
  const AssignedConcept(this.concept);

  final ConceptProgress concept;

  String get conceptId => concept.conceptId;
  bool get done => concept.masteryPct >= Classroom.donePct;
}

/// Carte d'un apprenti dans « Ma Classe ».
class ApprenticeSummary {
  const ApprenticeSummary({
    required this.profile,
    required this.path,
    required this.streakDays,
    required this.lastSessionAt,
    required this.misconceptions,
    required this.assignments,
  });

  final LearnerProfileRow profile;

  /// Fil accessible à sa tranche d'âge, avec maîtrises.
  final List<ConceptProgress> path;

  /// Série en cours (jours consécutifs).
  final int streakDays;
  final DateTime? lastSessionAt;

  /// Les 2 erreurs types les plus fréquentes.
  final List<FrequentMisconception> misconceptions;
  final List<AssignedConcept> assignments;

  ConceptProgress? get currentConcept => Classroom.currentConcept(path);
  double get globalMasteryPct => Classroom.globalMastery(path);
}

/// Tableau « Ma Classe » d'un tuteur.
class ClassroomBoard {
  const ClassroomBoard({
    required this.tutor,
    required this.apprentices,
    required this.challenge,
  });

  final LearnerProfileRow tutor;
  final List<ApprenticeSummary> apprentices;

  /// Objectif de classe hebdomadaire (activités réussies par les apprentis).
  final FamilyChallenge challenge;
}
