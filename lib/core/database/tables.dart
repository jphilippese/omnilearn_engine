// Les contraintes `check()` de Drift référencent la colonne en cours de
// définition (idiome documenté) : le lint `recursive_getters` est un faux positif.
// ignore_for_file: recursive_getters

import 'package:drift/drift.dart';

import 'enums.dart';

// Schéma SQLite chiffré d'OmniLearn V0 — voir docs/ARCHITECTURE_DB.md.
// Conventions : identifiants TEXT, horodatages INTEGER (epoch ms),
// structures JSON en TEXT.

/// 1. Réglages parent (ligne unique, id = 1).
@DataClassName('ParentSettingsRow')
class ParentSettings extends Table {
  @override
  String get tableName => 'parent_settings';

  IntColumn get id => integer().check(id.equals(1))();

  /// `pbkdf2-sha256$<itérations>$<sel b64>$<hash b64>`.
  TextColumn get pinHash => text()();
  TextColumn get parentLocale => text()
      .map(AppLocale.converter)
      .check(parentLocale.isIn(AppLocale.converter.codes))();
  IntColumn get createdAt => integer()();

  /// Objectif du défi familial hebdomadaire (activités réussies ensemble) ;
  /// null = objectif par défaut selon le nombre de profils (T4.7).
  IntColumn get weeklyFamilyGoal =>
      integer().nullable().check(weeklyFamilyGoal.isBetweenValues(1, 500))();

  @override
  Set<Column<Object>> get primaryKey => {id};
}

/// 2. Profils apprenants (prénom ou pseudo uniquement, aucun e-mail).
@DataClassName('LearnerProfileRow')
class LearnerProfiles extends Table {
  @override
  String get tableName => 'learner_profiles';

  TextColumn get profileId => text()();
  TextColumn get displayName => text()
      .withLength(min: 1, max: 30)
      .check(displayName.trim().length.isBiggerThanValue(0))();
  TextColumn get avatarId => text()();
  TextColumn get ageBand => text()
      .map(AgeBand.converter)
      .check(ageBand.isIn(AgeBand.converter.codes))();
  TextColumn get role => text()
      .map(LearnerRole.converter)
      .check(role.isIn(LearnerRole.converter.codes))();
  TextColumn get learningLocale => text()
      .map(AppLocale.converter)
      .check(learningLocale.isIn(AppLocale.converter.codes))();
  TextColumn get decimalSeparator => text()
      .map(DecimalSeparator.converter)
      .check(decimalSeparator.isIn(DecimalSeparator.converter.codes))();
  TextColumn get interestsJson => text().withDefault(const Constant('[]'))();
  TextColumn get goalsText => text().nullable()();
  IntColumn get dailyLimitMinutes => integer()
      .withDefault(const Constant(15))
      .check(dailyLimitMinutes.isBetweenValues(1, 120))();
  BoolColumn get ttsEnabled => boolean().withDefault(const Constant(true))();
  TextColumn get tutoredProfileIdsJson =>
      text().withDefault(const Constant('[]'))();
  IntColumn get createdAt => integer()();

  /// Concepts « À travailler » attribués par un tuteur (0 à 3, schéma 4),
  /// épinglés en tête de « Mon parcours ».
  TextColumn get assignedConceptIdsJson =>
      text().withDefault(const Constant('[]'))();

  /// Objectif de classe hebdomadaire d'un profil tuteur (activités réussies
  /// par ses apprentis) ; null = objectif par défaut (schéma 4).
  IntColumn get weeklyClassGoal =>
      integer().nullable().check(weeklyClassGoal.isBetweenValues(1, 500))();

  /// Parcours suivi (schéma 5) : `CORE` = fil du pilote. Les sauvegardes
  /// `.omni` v1–v4 n'ont pas cette colonne et restaurent `CORE`.
  TextColumn get learningTrack => text()
      .map(LearningTrack.converter)
      .withDefault(const Constant('CORE'))
      .check(learningTrack.isIn(LearningTrack.converter.codes))();

  @override
  Set<Column<Object>> get primaryKey => {profileId};

  @override
  List<String> get customConstraints => [
        // Éveil : arrêt automatique à 10 min maximum.
        "CHECK (role <> 'EARLY' OR daily_limit_minutes <= 10)",
      ];
}

/// 3. Concepts du fil proportionnel unique (~45).
@DataClassName('ConceptRow')
class Concepts extends Table {
  @override
  String get tableName => 'concepts';

  TextColumn get conceptId => text()();
  IntColumn get sequenceOrder => integer().unique()();
  TextColumn get gradeBand => text()();
  TextColumn get nameI18nJson => text()();

  // Micro-leçon « Comprendre le concept » (T5.1, schéma 3) : null tant que
  // le concept n'a pas de leçon.

  /// `{"text": {en, fr, es?}, "analogy": {en, fr, es?}}`.
  TextColumn get keyIdeaI18nJson => text().nullable()();

  /// `{"problem": {…}, "steps": [{"text": {…}, "tex"?: "…"}]}` (3–4 étapes).
  TextColumn get workedExampleI18nJson => text().nullable()();

  /// `{"mistake": {…}, "fix": {…}, "wrongTex"?, "rightTex"?}`.
  TextColumn get commonPitfallI18nJson => text().nullable()();

  /// Relecture de la leçon, indépendante de celle des items : en release,
  /// seule une leçon `signed` est montrée.
  TextColumn get lessonReviewStatus => text()
      .map(ReviewStatus.converter)
      .withDefault(const Constant('draft'))
      .check(lessonReviewStatus.isIn(ReviewStatus.converter.codes))();

  /// Parcours auquel le concept est réservé (schéma 5) ; null = concept du
  /// fil principal. Un concept réservé n'apparaît jamais dans le parcours,
  /// le positionnement ni les tests du fil principal.
  TextColumn get exclusiveTrack => text()
      .map(const NullAwareTypeConverter.wrap(LearningTrack.converter))
      .nullable()
      .check(exclusiveTrack.isIn(LearningTrack.dedicatedCodes))();

  @override
  Set<Column<Object>> get primaryKey => {conceptId};
}

/// 3 bis. Concepts d'un parcours dédié, dans l'ordre du parcours (schéma 5).
/// Un parcours réutilise des concepts du fil et ajoute ses concepts réservés.
@DataClassName('TrackConceptRow')
class TrackConcepts extends Table {
  @override
  String get tableName => 'track_concepts';

  TextColumn get trackId => text()
      .map(LearningTrack.converter)
      .check(trackId.isIn(LearningTrack.dedicatedCodes))();
  TextColumn get conceptId =>
      text().references(Concepts, #conceptId, onDelete: KeyAction.cascade)();
  IntColumn get sequenceOrder =>
      integer().check(sequenceOrder.isBiggerOrEqualValue(0))();

  @override
  Set<Column<Object>> get primaryKey => {trackId, conceptId};

  @override
  List<Set<Column<Object>>> get uniqueKeys => [
        {trackId, sequenceOrder},
      ];
}

/// 4. Graphe de prérequis entre concepts.
@DataClassName('ConceptDependencyRow')
class ConceptDependencies extends Table {
  @override
  String get tableName => 'concept_dependencies';

  @ReferenceName('dependentLinks')
  TextColumn get conceptId =>
      text().references(Concepts, #conceptId, onDelete: KeyAction.cascade)();
  @ReferenceName('prerequisiteLinks')
  TextColumn get prerequisiteConceptId =>
      text().references(Concepts, #conceptId, onDelete: KeyAction.cascade)();

  @override
  Set<Column<Object>> get primaryKey => {conceptId, prerequisiteConceptId};

  @override
  List<String> get customConstraints => [
        'CHECK (concept_id <> prerequisite_concept_id)',
      ];
}

/// 5. Items d'exercice.
@DataClassName('ItemRow')
class Items extends Table {
  @override
  String get tableName => 'items';

  TextColumn get itemId => text()();
  TextColumn get conceptId =>
      text().references(Concepts, #conceptId, onDelete: KeyAction.cascade)();
  TextColumn get template => text()
      .map(ItemTemplate.converter)
      .check(template.isIn(ItemTemplate.converter.codes))();
  TextColumn get itemPurpose => text()
      .map(ItemPurpose.converter)
      .check(itemPurpose.isIn(ItemPurpose.converter.codes))();
  TextColumn get promptI18nJson => text()();
  TextColumn get glossaryIdsJson => text().withDefault(const Constant('[]'))();
  TextColumn get paramsJson => text().withDefault(const Constant('{}'))();
  TextColumn get answerJson => text()();

  /// Seules les licences compatibles sont acceptées : `CC_BY_SA`,
  /// `CC_BY_NC_SA` et `CC_BY_NC` sont rejetées par cette contrainte.
  TextColumn get licenseType => text()
      .map(LicenseType.converter)
      .check(licenseType.isIn(LicenseType.converter.codes))();
  TextColumn get sourceReference => text()();
  TextColumn get reviewStatus => text()
      .map(ReviewStatus.converter)
      .withDefault(const Constant('draft'))
      .check(reviewStatus.isIn(ReviewStatus.converter.codes))();

  @override
  Set<Column<Object>> get primaryKey => {itemId};
}

/// 5 bis. Étapes normalisées d'un item (STEP_SOLVER, analyse dimensionnelle…).
@DataClassName('ItemStepRow')
class ItemSteps extends Table {
  @override
  String get tableName => 'item_steps';

  TextColumn get itemId =>
      text().references(Items, #itemId, onDelete: KeyAction.cascade)();
  IntColumn get stepIndex =>
      integer().check(stepIndex.isBiggerOrEqualValue(0))();
  TextColumn get stepId => text()();
  TextColumn get expectedBlocksJson => text()();
  TextColumn get hintsI18nJson => text().withDefault(const Constant('[]'))();
  TextColumn get misconceptionIdsJson =>
      text().withDefault(const Constant('[]'))();

  @override
  Set<Column<Object>> get primaryKey => {itemId, stepIndex};

  @override
  List<Set<Column<Object>>> get uniqueKeys => [
        {itemId, stepId},
      ];
}

/// 6. Erreurs types (misconceptions) et remédiations.
@DataClassName('MisconceptionRow')
class Misconceptions extends Table {
  @override
  String get tableName => 'misconceptions';

  TextColumn get misconceptionId => text()();
  TextColumn get descriptionI18nJson => text()();

  /// 3 niveaux d'indices gradués par langue.
  TextColumn get learnerHintI18nJson => text()();
  TextColumn get tutorQuestionI18nJson => text()();
  TextColumn get remediationConceptId => text()
      .nullable()
      .references(Concepts, #conceptId, onDelete: KeyAction.setNull)();

  @override
  Set<Column<Object>> get primaryKey => {misconceptionId};
}

/// 7. Glossaire multilingue (EN, FR, ES).
@DataClassName('GlossaryTermRow')
class GlossaryTerms extends Table {
  @override
  String get tableName => 'glossary_terms';

  TextColumn get termId => text()();
  TextColumn get category => text()();

  /// `{"en": {"title", "def", "reviewer"}, "fr": {...}, "es": {...}}`.
  TextColumn get translationsJson => text()();

  @override
  Set<Column<Object>> get primaryKey => {termId};
}

/// 8. États de révision FSRS par profil et concept.
@DataClassName('ReviewStateRow')
class ReviewStates extends Table {
  @override
  String get tableName => 'review_states';

  TextColumn get profileId => text()
      .references(LearnerProfiles, #profileId, onDelete: KeyAction.cascade)();
  TextColumn get conceptId =>
      text().references(Concepts, #conceptId, onDelete: KeyAction.cascade)();
  RealColumn get proceduralMasteryPct => real()
      .withDefault(const Constant(0.0))
      .check(proceduralMasteryPct.isBetweenValues(0, 100))();
  RealColumn get conceptualMasteryPct => real()
      .withDefault(const Constant(0.0))
      .check(conceptualMasteryPct.isBetweenValues(0, 100))();
  RealColumn get fsrsStability => real().withDefault(const Constant(0.0))();
  RealColumn get fsrsDifficulty => real().withDefault(const Constant(0.0))();
  IntColumn get fsrsReps => integer().withDefault(const Constant(0))();
  IntColumn get fsrsLapses => integer().withDefault(const Constant(0))();
  IntColumn get nextReviewAt => integer().nullable()();
  IntColumn get lastReviewedAt => integer().nullable()();

  @override
  Set<Column<Object>> get primaryKey => {profileId, conceptId};
}

/// 9. Journal des tentatives.
@DataClassName('AttemptEventRow')
class AttemptEvents extends Table {
  @override
  String get tableName => 'attempt_events';

  TextColumn get eventId => text()();
  TextColumn get profileId => text()
      .references(LearnerProfiles, #profileId, onDelete: KeyAction.cascade)();
  TextColumn get itemId =>
      text().references(Items, #itemId, onDelete: KeyAction.cascade)();
  TextColumn get stepId => text()();
  TextColumn get submittedBlocksJson => text()();
  BoolColumn get isCorrect => boolean()();
  TextColumn get detectedMisconceptionId => text().nullable()();
  IntColumn get durationMs =>
      integer().check(durationMs.isBiggerOrEqualValue(0))();
  BoolColumn get isTutoredSession =>
      boolean().withDefault(const Constant(false))();
  IntColumn get recordedAt => integer()();

  /// Test blanc auquel appartient la tentative (schéma 5) ; null hors test.
  TextColumn get testRunId => text().nullable().references(
        PracticeTestRuns,
        #runId,
        onDelete: KeyAction.setNull,
      )();

  @override
  Set<Column<Object>> get primaryKey => {eventId};
}

/// 9 bis. Tests blancs (schéma 5, Sprint A). Le résultat n'est jamais
/// stocké : il est recalculé à partir des `attempt_events` du test.
@DataClassName('PracticeTestRunRow')
class PracticeTestRuns extends Table {
  @override
  String get tableName => 'practice_test_runs';

  TextColumn get runId => text()();
  TextColumn get profileId => text()
      .references(LearnerProfiles, #profileId, onDelete: KeyAction.cascade)();
  TextColumn get subtest => text()
      .map(PracticeSubtest.converter)
      .check(subtest.isIn(PracticeSubtest.converter.codes))();

  /// Limite de temps du test chronométré ; null = mode sans chronomètre.
  IntColumn get timeLimitMs =>
      integer().nullable().check(timeLimitMs.isBiggerThanValue(0))();

  /// Ordre des questions tirées : `["item_id", …]`.
  TextColumn get itemIdsJson => text()();
  IntColumn get startedAt => integer()();
  IntColumn get finishedAt => integer().nullable()();

  @override
  Set<Column<Object>> get primaryKey => {runId};
}

/// Longueur maximale du commentaire d'un retour (adultes et tuteurs).
const feedbackCommentMaxLength = 280;

/// 9 ter. Retours du pilote (TP.3, schéma 7) : un retour par profil et par
/// contenu (le dernier choix remplace le précédent). Exactement un de
/// `item_id` (item) ou `concept_id` (micro-leçon). Le commentaire, facultatif,
/// n'est proposé qu'aux profils adultes et tuteurs.
@DataClassName('ContentFeedbackRow')
class ContentFeedback extends Table {
  @override
  String get tableName => 'content_feedback';

  TextColumn get feedbackId => text()();
  TextColumn get profileId => text()
      .references(LearnerProfiles, #profileId, onDelete: KeyAction.cascade)();

  /// `item:<item_id>` ou `lesson:<concept_id>` (unicité par profil).
  TextColumn get targetKey => text()();
  TextColumn get itemId => text()
      .nullable()
      .references(Items, #itemId, onDelete: KeyAction.cascade)();
  TextColumn get conceptId => text()
      .nullable()
      .references(Concepts, #conceptId, onDelete: KeyAction.cascade)();
  TextColumn get kind => text()
      .map(FeedbackKind.converter)
      .check(kind.isIn(FeedbackKind.converter.codes))();
  TextColumn get comment => text()
      .nullable()
      .check(comment.length.isSmallerOrEqualValue(feedbackCommentMaxLength))();
  IntColumn get recordedAt => integer()();

  @override
  Set<Column<Object>> get primaryKey => {feedbackId};

  @override
  List<Set<Column<Object>>> get uniqueKeys => [
        {profileId, targetKey},
      ];

  @override
  List<String> get customConstraints => [
        'CHECK ((item_id IS NULL) <> (concept_id IS NULL))',
      ];
}

/// 10. Instantané de session active pour reprise instantanée (< 2 s).
@DataClassName('ActiveSessionSnapshotRow')
class ActiveSessionSnapshots extends Table {
  @override
  String get tableName => 'active_session_snapshots';

  TextColumn get profileId => text()
      .references(LearnerProfiles, #profileId, onDelete: KeyAction.cascade)();
  TextColumn get itemId =>
      text().references(Items, #itemId, onDelete: KeyAction.cascade)();
  IntColumn get currentStepIndex => integer().withDefault(const Constant(0))();
  TextColumn get serializedStateJson => text()();
  IntColumn get updatedAt => integer()();

  @override
  Set<Column<Object>> get primaryKey => {profileId};
}

/// 12. Club Famille (T4.7) : encouragements prédéfinis entre profils.
/// Aucun texte libre : seul le code du catalogue est stocké.
@DataClassName('KudosRow')
class Kudos extends Table {
  @override
  String get tableName => 'kudos';

  TextColumn get kudosId => text()();
  TextColumn get fromProfileId => text()
      .references(LearnerProfiles, #profileId, onDelete: KeyAction.cascade)();
  TextColumn get toProfileId => text()
      .references(LearnerProfiles, #profileId, onDelete: KeyAction.cascade)();
  TextColumn get message => text()
      .map(KudosMessage.converter)
      .check(message.isIn(KudosMessage.converter.codes))();
  IntColumn get sentAt => integer()();
  IntColumn get seenAt => integer().nullable()();

  @override
  Set<Column<Object>> get primaryKey => {kudosId};

  @override
  List<String> get customConstraints => [
        'CHECK (from_profile_id <> to_profile_id)',
      ];
}

/// 13. Réglages de l'application (ligne unique, id = 1 ; schéma 4) : mode
/// d'utilisation choisi au premier lancement. Indépendants du PIN parent,
/// qui reste facultatif hors Mode Famille.
@DataClassName('AppSettingsRow')
class AppSettings extends Table {
  @override
  String get tableName => 'app_settings';

  IntColumn get id => integer().check(id.equals(1))();
  TextColumn get usageMode => text()
      .map(UsageMode.converter)
      .check(usageMode.isIn(UsageMode.converter.codes))();
  IntColumn get createdAt => integer()();

  @override
  Set<Column<Object>> get primaryKey => {id};
}

/// 14. Résumés de progression `.omniprogress` importés par un tuteur pour
/// suivre un élève à distance (schéma 4). Un seul résumé, le plus récent,
/// par élève et par tuteur.
@DataClassName('ClassProgressImportRow')
class ClassProgressImports extends Table {
  @override
  String get tableName => 'class_progress_imports';

  TextColumn get importId => text()();
  TextColumn get tutorProfileId => text()
      .references(LearnerProfiles, #profileId, onDelete: KeyAction.cascade)();

  /// Identifiant du profil sur l'appareil de l'élève (aucune autre donnée
  /// d'identification).
  TextColumn get learnerKey => text()();
  TextColumn get displayName => text()
      .withLength(min: 1, max: 30)
      .check(displayName.trim().length.isBiggerThanValue(0))();
  TextColumn get avatarId => text()();
  TextColumn get ageBand => text()
      .map(AgeBand.converter)
      .check(ageBand.isIn(AgeBand.converter.codes))();

  /// Résumé validé : maîtrises, devoirs, série, erreurs fréquentes.
  TextColumn get summaryJson => text()();
  IntColumn get exportedAt => integer()();
  IntColumn get importedAt => integer()();

  @override
  Set<Column<Object>> get primaryKey => {importId};

  @override
  List<Set<Column<Object>>> get uniqueKeys => [
        {tutorProfileId, learnerKey},
      ];
}
