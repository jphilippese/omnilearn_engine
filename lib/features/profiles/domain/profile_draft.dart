import '../../../core/database/enums.dart';

/// Centres d'intérêt proposés (codes stables, libellés localisés en UI).
const interestCodes = [
  'space',
  'animals',
  'sport',
  'music',
  'cooking',
  'building',
];

/// Erreurs de validation d'un profil.
enum ProfileValidationError {
  displayNameInvalid,
  tooManyInterests,
  dailyLimitOutOfRange,
  roleIncompatibleWithAge,
  tutoringNotAllowed,

  /// Parcours dédié (ASVAB…) réservé aux 15–18 ans et aux adultes.
  trackIncompatibleWithAge,
}

/// Brouillon de profil saisi par le parent, avant persistance.
class ProfileDraft {
  const ProfileDraft({
    this.profileId,
    required this.displayName,
    required this.avatarId,
    required this.ageBand,
    required this.role,
    required this.learningLocale,
    required this.decimalSeparator,
    this.interests = const [],
    this.dailyLimitMinutes = defaultDailyLimit,
    this.ttsEnabled = true,
    this.tutoredProfileIds = const [],
    this.learningTrack = LearningTrack.core,
  });

  /// Valeurs initiales cohérentes pour une tranche d'âge et une langue.
  factory ProfileDraft.initial({
    AgeBand ageBand = AgeBand.primary6to10,
    AppLocale locale = AppLocale.fr,
  }) =>
      ProfileDraft(
        displayName: '',
        avatarId: 'fox',
        ageBand: ageBand,
        role: defaultRoleFor(ageBand),
        learningLocale: locale,
        decimalSeparator: locale.defaultDecimalSeparator,
        dailyLimitMinutes: maxDailyLimitFor(ageBand) < defaultDailyLimit
            ? maxDailyLimitFor(ageBand)
            : defaultDailyLimit,
      );

  static const defaultDailyLimit = 15;
  static const maxDisplayNameLength = 30;
  static const maxInterests = 3;

  final String? profileId;
  final String displayName;
  final String avatarId;
  final AgeBand ageBand;
  final LearnerRole role;
  final AppLocale learningLocale;
  final DecimalSeparator decimalSeparator;
  final List<String> interests;
  final int dailyLimitMinutes;
  final bool ttsEnabled;
  final List<String> tutoredProfileIds;

  /// Parcours suivi (Sprint A) : le fil principal par défaut.
  final LearningTrack learningTrack;

  /// Un parcours dédié (ASVAB, AFCT) n'est proposé qu'aux 15–18 ans et aux
  /// adultes.
  static bool allowsDedicatedTrack(AgeBand band) =>
      band == AgeBand.high15to18 || band == AgeBand.adult;

  static LearnerRole defaultRoleFor(AgeBand band) =>
      band == AgeBand.early3to5 ? LearnerRole.early : LearnerRole.learner;

  static List<LearnerRole> allowedRolesFor(AgeBand band) => switch (band) {
        AgeBand.early3to5 => const [LearnerRole.early],
        AgeBand.high15to18 || AgeBand.adult => const [
            LearnerRole.learner,
            LearnerRole.tutor
          ],
        _ => const [LearnerRole.learner],
      };

  /// Mode Tuteur : un tuteur (15–18 ans) ne guide que des apprenants plus
  /// jeunes que lui (les profils Éveil restent accompagnés par un adulte).
  static bool canBeTutoredBy({
    required AgeBand tuteeBand,
    required LearnerRole tuteeRole,
    required AgeBand tutorBand,
  }) =>
      tuteeRole == LearnerRole.learner && tuteeBand.index < tutorBand.index;

  static int maxDailyLimitFor(AgeBand band) =>
      band == AgeBand.early3to5 ? 10 : 120;

  /// Change la tranche d'âge en gardant rôle et limite cohérents.
  ProfileDraft withAgeBand(AgeBand band) {
    final roles = allowedRolesFor(band);
    final max = maxDailyLimitFor(band);
    final role = roles.contains(this.role) ? this.role : defaultRoleFor(band);
    return copyWith(
      ageBand: band,
      role: role,
      learningTrack:
          allowsDedicatedTrack(band) ? learningTrack : LearningTrack.core,
      dailyLimitMinutes: dailyLimitMinutes > max ? max : dailyLimitMinutes,
      tutoredProfileIds: role == LearnerRole.tutor ? tutoredProfileIds : [],
    );
  }

  /// Change la langue d'apprentissage et le séparateur décimal par défaut.
  ProfileDraft withLearningLocale(AppLocale locale) => copyWith(
        learningLocale: locale,
        decimalSeparator: locale.defaultDecimalSeparator,
      );

  /// Change de parcours ; un parcours dédié est en anglais (Sprint A) :
  /// langue d'apprentissage et séparateur décimal suivent.
  ProfileDraft withLearningTrack(LearningTrack track) => track.isDedicated
      ? copyWith(learningTrack: track).withLearningLocale(AppLocale.en)
      : copyWith(learningTrack: track);

  List<ProfileValidationError> validate() {
    final name = displayName.trim();
    return [
      if (name.isEmpty || name.length > maxDisplayNameLength)
        ProfileValidationError.displayNameInvalid,
      if (interests.length > maxInterests)
        ProfileValidationError.tooManyInterests,
      if (dailyLimitMinutes < 1 ||
          dailyLimitMinutes > maxDailyLimitFor(ageBand))
        ProfileValidationError.dailyLimitOutOfRange,
      if (!allowedRolesFor(ageBand).contains(role))
        ProfileValidationError.roleIncompatibleWithAge,
      if (role != LearnerRole.tutor && tutoredProfileIds.isNotEmpty)
        ProfileValidationError.tutoringNotAllowed,
      if (learningTrack.isDedicated && !allowsDedicatedTrack(ageBand))
        ProfileValidationError.trackIncompatibleWithAge,
    ];
  }

  ProfileDraft copyWith({
    String? displayName,
    String? avatarId,
    AgeBand? ageBand,
    LearnerRole? role,
    AppLocale? learningLocale,
    DecimalSeparator? decimalSeparator,
    List<String>? interests,
    int? dailyLimitMinutes,
    bool? ttsEnabled,
    List<String>? tutoredProfileIds,
    LearningTrack? learningTrack,
  }) =>
      ProfileDraft(
        profileId: profileId,
        displayName: displayName ?? this.displayName,
        avatarId: avatarId ?? this.avatarId,
        ageBand: ageBand ?? this.ageBand,
        role: role ?? this.role,
        learningLocale: learningLocale ?? this.learningLocale,
        decimalSeparator: decimalSeparator ?? this.decimalSeparator,
        interests: interests ?? this.interests,
        dailyLimitMinutes: dailyLimitMinutes ?? this.dailyLimitMinutes,
        ttsEnabled: ttsEnabled ?? this.ttsEnabled,
        tutoredProfileIds: tutoredProfileIds ?? this.tutoredProfileIds,
        learningTrack: learningTrack ?? this.learningTrack,
      );
}

class ProfileValidationException implements Exception {
  const ProfileValidationException(this.errors);

  final List<ProfileValidationError> errors;

  @override
  String toString() => 'ProfileValidationException($errors)';
}
