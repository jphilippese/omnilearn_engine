import '../database/enums.dart';

/// Ambiance visuelle (T7.1), choisie d'après la tranche d'âge du profil
/// actif. Les écrans sans profil (Réglages, espace parent, choix du mode) et
/// le tableau « Ma Classe » d'un tuteur utilisent [mature].
enum AgeStyle {
  /// 3–5 ans : sans lecture, grandes cibles, couleurs chaudes.
  eveil,

  /// 6–10 ans : Junior chaleureux (rayons généreux, ombres douces).
  primary,

  /// 11–14 ans : palette Junior, rayons et élévation sobres comme [mature].
  middle,

  /// 15–18 ans et adultes : épuré, analytique, sans décor enfantin.
  mature;

  static AgeStyle fromBand(AgeBand band) => switch (band) {
        AgeBand.early3to5 => eveil,
        AgeBand.primary6to10 => primary,
        AgeBand.middle11to14 => middle,
        AgeBand.high15to18 || AgeBand.adult => mature,
      };

  /// Le tableau de bord d'un tuteur est toujours sobre ; « Guider » bascule
  /// ensuite vers l'ambiance de l'élève guidé.
  static AgeStyle forProfile(LearnerRole role, AgeBand band) =>
      role == LearnerRole.tutor ? mature : fromBand(band);
}
