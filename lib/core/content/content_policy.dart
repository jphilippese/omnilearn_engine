import '../database/enums.dart';

/// Ce qu'un build release a le droit de servir (TP.1, TP.4).
abstract final class ContentPolicy {
  /// Chimie du lycée (TP.4) : masse molaire, concentration,
  /// stœchiométrie, réactif limitant, rendement, dilution, gaz parfaits,
  /// équilibrages. Désactivée en release tant qu'un enseignant de sciences
  /// ne l'a pas relue (`expert_reviewed`) : la relecture du fondateur ne
  /// suffit pas. `formula_rearrange` en fait partie : ses formules sont
  /// celles de la chimie (n = m / M, C = n / V) et son prérequis est
  /// `mole_mass`.
  static const scienceConceptIds = {
    'mole_mass',
    'molar_mass_other',
    'formula_rearrange',
    'molarity',
    'equation_balancing',
    'stoichiometry',
    'limiting_reagent',
    'percent_yield',
    'dilution',
    'ideal_gas',
    'balancing_more',
  };

  /// Statuts servis pour un contenu de [conceptId]. En développement
  /// ([allowDraft]), tout est servi.
  static List<ReviewStatus> servableStatuses(
    String conceptId, {
    required bool allowDraft,
  }) {
    if (allowDraft) return ReviewStatus.values;
    if (scienceConceptIds.contains(conceptId)) {
      return const [ReviewStatus.expertReviewed];
    }
    return ReviewStatus.servable;
  }

  static bool isServable(
    String conceptId,
    ReviewStatus status, {
    required bool allowDraft,
  }) =>
      servableStatuses(conceptId, allowDraft: allowDraft).contains(status);
}
