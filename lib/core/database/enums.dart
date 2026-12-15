import 'package:drift/drift.dart';

/// Énumération dont la valeur persistée en SQLite est un code texte stable
/// (ex. `PRIMARY_6_10`), indépendant du nom Dart de la constante.
abstract interface class CodedEnum {
  String get code;
}

/// Convertisseur Drift générique `enum <-> TEXT` basé sur [CodedEnum.code].
class CodedEnumConverter<T extends CodedEnum> extends TypeConverter<T, String> {
  const CodedEnumConverter(this.values);

  final List<T> values;

  @override
  T fromSql(String fromDb) => values.firstWhere(
        (value) => value.code == fromDb,
        orElse: () => throw ArgumentError.value(
          fromDb,
          'fromDb',
          'Code inconnu pour $T',
        ),
      );

  @override
  String toSql(T value) => value.code;

  /// Codes autorisés, pour les contraintes `CHECK (... IN (...))`.
  List<String> get codes => [for (final v in values) v.code];
}

/// Langues supportées (FR-12). `es` est structurellement prêt (Should).
enum AppLocale implements CodedEnum {
  en('en'),
  fr('fr'),
  es('es');

  const AppLocale(this.code);

  @override
  final String code;

  static const converter = CodedEnumConverter(AppLocale.values);

  /// Séparateur décimal par défaut de la langue (`3.14` vs `3,14`).
  DecimalSeparator get defaultDecimalSeparator =>
      this == AppLocale.en ? DecimalSeparator.dot : DecimalSeparator.comma;
}

enum DecimalSeparator implements CodedEnum {
  dot('.'),
  comma(',');

  const DecimalSeparator(this.code);

  @override
  final String code;

  static const converter = CodedEnumConverter(DecimalSeparator.values);
}

/// Tranches d'âge de la cohorte pilote.
enum AgeBand implements CodedEnum {
  early3to5('EARLY_3_5'),
  primary6to10('PRIMARY_6_10'),
  middle11to14('MIDDLE_11_14'),
  high15to18('HIGH_15_18'),

  /// Université / adulte (Apprenant autonome ou Tuteur de classe, schéma 4) :
  /// voit tout le fil.
  adult('ADULT');

  const AgeBand(this.code);

  @override
  final String code;

  static const converter = CodedEnumConverter(AgeBand.values);
}

/// Mode d'utilisation choisi au premier lancement (T6.1, schéma 4).
enum UsageMode implements CodedEnum {
  /// Parent derrière un code PIN + profils enfants (comportement historique).
  family('FAMILY'),

  /// Apprenant autonome (13+ / université) : un profil, PIN facultatif.
  solo('SOLO'),

  /// Tuteur / salle de classe : un profil tuteur gère ses apprentis.
  classroom('CLASSROOM');

  const UsageMode(this.code);

  @override
  final String code;

  static const converter = CodedEnumConverter(UsageMode.values);
}

enum LearnerRole implements CodedEnum {
  learner('LEARNER'),
  tutor('TUTOR'),
  early('EARLY');

  const LearnerRole(this.code);

  @override
  final String code;

  static const converter = CodedEnumConverter(LearnerRole.values);
}

enum ItemTemplate implements CodedEnum {
  fractionModel('FRACTION_MODEL'),
  stepSolver('STEP_SOLVER'),
  dimensionalAnalysisBuilder('DIMENSIONAL_ANALYSIS_BUILDER'),
  formulaRebuilder('FORMULA_REBUILDER'),
  dynamicBalancer('DYNAMIC_BALANCER'),

  /// Réponse numérique exacte (clavier structuré ou 4 choix A–D en test
  /// blanc), figure dessinée par le code (schéma 5, Sprint A).
  numericResponse('NUMERIC_RESPONSE');

  const ItemTemplate(this.code);

  @override
  final String code;

  static const converter = CodedEnumConverter(ItemTemplate.values);
}

enum ItemPurpose implements CodedEnum {
  placement('PLACEMENT'),
  preTest('PRE_TEST'),
  practice('PRACTICE'),
  postTest('POST_TEST'),
  jPlus7('J_PLUS_7'),

  /// Question de test blanc (schéma 5, Sprint A) : jamais proposée en
  /// pratique, sans indice, sans effet sur les maîtrises.
  mockTest('MOCK_TEST');

  const ItemPurpose(this.code);

  @override
  final String code;

  static const converter = CodedEnumConverter(ItemPurpose.values);

  /// Items d'évaluation : aucun indice, score au premier essai.
  bool get isAssessment => this != practice;

  /// Items qui mettent à jour l'état FSRS et les maîtrises du concept
  /// (pratique et rappel J+7 ; les tests mesurent sans entraîner).
  bool get updatesMemory => this == practice || this == jPlus7;
}

/// Parcours d'apprentissage d'un profil (schéma 5, Sprint A). `CORE` est le
/// fil proportionnel du pilote ; les autres parcours n'existent que dans un
/// build compilé avec `OMNI_ENABLE_ASVAB`.
enum LearningTrack implements CodedEnum {
  core('CORE'),

  /// ASVAB Maths : Arithmetic Reasoning + Mathematics Knowledge (anglais).
  asvab('ASVAB'),

  /// AFCT, score GT : Arithmetic Reasoning ciblé (TA.3).
  afct('AFCT');

  const LearningTrack(this.code);

  @override
  final String code;

  static const converter = CodedEnumConverter(LearningTrack.values);

  /// Parcours définis par `track_concepts` (tous sauf le fil principal).
  static List<LearningTrack> get dedicated => [
        for (final t in values)
          if (t != core) t
      ];

  /// Codes des parcours dédiés, pour les contraintes `CHECK`.
  static List<String> get dedicatedCodes => [for (final t in dedicated) t.code];

  bool get isDedicated => this != core;
}

/// Sous-test d'un test blanc (schéma 5, Sprint A).
enum PracticeSubtest implements CodedEnum {
  arithmeticReasoning('AR'),
  mathematicsKnowledge('MK');

  const PracticeSubtest(this.code);

  @override
  final String code;

  static const converter = CodedEnumConverter(PracticeSubtest.values);
}

/// Licences autorisées (Section 8). `CC_BY_SA`, `CC_BY_NC_SA` et, depuis le
/// schéma 5, `CC_BY_NC` sont volontairement absentes : elles sont rejetées à
/// l'ingestion et par la contrainte `CHECK` de la table `items`.
enum LicenseType implements CodedEnum {
  internalOriginal('INTERNAL_ORIGINAL'),
  publicDomain('PUBLIC_DOMAIN'),
  ccBy40('CC_BY_4_0');

  const LicenseType(this.code);

  @override
  final String code;

  static const converter = CodedEnumConverter(LicenseType.values);
}

/// Statut de relecture d'un contenu (items, micro-leçons, glossaire ;
/// schéma 6, TP.1). Seul un humain fait passer un contenu de `draft` à un
/// statut relu, avec son nom et la date (`tool/review_content.dart`).
enum ReviewStatus implements CodedEnum {
  /// Non relu : servi uniquement en développement.
  draft('draft'),

  /// Relu par le fondateur (Philippe).
  founderChecked('founder_checked'),

  /// Relu par un enseignant, avec son nom et son accord.
  expertReviewed('expert_reviewed');

  const ReviewStatus(this.code);

  @override
  final String code;

  static const converter = CodedEnumConverter(ReviewStatus.values);

  /// Statuts servis en release.
  static const servable = [founderChecked, expertReviewed];

  /// Contenu relu par un humain (fondateur ou enseignant).
  bool get isChecked => this != draft;
}

/// Retour d'un apprenant sur un item ou une micro-leçon (TP.3, schéma 7) :
/// trois boutons, aucun texte libre pour les enfants.
enum FeedbackKind implements CodedEnum {
  understood('UNDERSTOOD'),
  notUnderstood('NOT_UNDERSTOOD'),
  errorSuspected('ERROR_SUSPECTED');

  const FeedbackKind(this.code);

  @override
  final String code;

  static const converter = CodedEnumConverter(FeedbackKind.values);
}

/// Encouragement prédéfini du Club Famille (T4.7) : jamais de texte libre,
/// le libellé vient du catalogue localisé (EN/FR/ES).
enum KudosMessage implements CodedEnum {
  wellDone('WELL_DONE', '👏'),
  keepGoing('KEEP_GOING', '💪'),
  proudOfYou('PROUD_OF_YOU', '🌟'),
  greatTeamwork('GREAT_TEAMWORK', '🤝'),
  niceStreak('NICE_STREAK', '🌱'),
  youCanDoIt('YOU_CAN_DO_IT', '🚀');

  const KudosMessage(this.code, this.emoji);

  @override
  final String code;
  final String emoji;

  static const converter = CodedEnumConverter(KudosMessage.values);
}
