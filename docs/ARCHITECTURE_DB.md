# Architecture de Base de Données Locale Chiffrée (Drift + SQLCipher) — OmniLearn V0 v3.1

## Principes Architecturaux
- **100 % Local & Chiffré (NFR-2, NFR-7) :** Aucune base distante, aucune table `sync_outbox`. Persistance assurée par SQLite chiffré via `sqlcipher_flutter_libs` (AES-256).
- **Conventions de Types SQLite :**
  - Identifiants : `TEXT` (UUIDv4 ou clés sémantiques ex. `chem_mol_to_g_001`).
  - Horodatages : `INTEGER` (Unix Epoch millisecondes).
  - Structures JSON (`prompt`, `params`, `steps`, `translations`) : `TEXT` parsé via `dart:convert`.

## Schéma des Tables Drift
1. `parent_settings` : `id` (PK fixe = 1), `pin_hash` (TEXT PBKDF2/SHA-256 + salt), `parent_locale` (`en` | `fr` | `es`), `created_at` (INT).
2. `learner_profiles` : `profile_id` (PK), `display_name` (TEXT — prénom ou pseudo uniquement), `avatar_id` (TEXT), `age_band` (`EARLY_3_5` | `PRIMARY_6_10` | `MIDDLE_11_14` | `HIGH_15_18` | `ADULT` (schéma 4)), `role` (`LEARNER` | `TUTOR` | `EARLY`), `learning_locale` (`en` | `fr` | `es`), `decimal_separator` (`.` | `,`), `interests_json` (TEXT — max 3), `goals_text` (TEXT nullable), `daily_limit_minutes` (INT, défaut 15, max 10 en `EARLY`), `tts_enabled` (BOOL), `tutored_profile_ids_json` (TEXT), `created_at` (INT), `assigned_concept_ids_json` (TEXT, défaut `[]`, 0 à 3 concepts — schéma 4), `weekly_class_goal` (INT nullable 1–500, profils `TUTOR` — schéma 4), `learning_track` (`CORE` | `ASVAB` | `AFCT`, défaut `CORE` — schéma 5).
3. `concepts` : `concept_id` (PK), `sequence_order` (INT — ordre sur le fil unique des ~45 concepts), `grade_band` (TEXT), `name_i18n_json` (TEXT), micro-leçon (schéma 3) : `key_idea_i18n_json`, `worked_example_i18n_json`, `common_pitfall_i18n_json` (TEXT nullables), `lesson_review_status` (`draft` | `founder_checked` | `expert_reviewed` depuis le schéma 6, défaut `draft`), `exclusive_track` (`ASVAB` | `AFCT` nullable — schéma 5 ; null = concept du fil principal).
3 bis. `track_concepts` (schéma 5) : `track_id` (`ASVAB` | `AFCT`), `concept_id` (FK), `sequence_order` (INT ≥ 0). PK `(track_id, concept_id)`, unique `(track_id, sequence_order)`.
4. `concept_dependencies` : `concept_id` (FK), `prerequisite_concept_id` (FK). PK composite `(concept_id, prerequisite_concept_id)`.
5. `items` : `item_id` (PK), `concept_id` (FK), `template` (`FRACTION_MODEL` | `STEP_SOLVER` | `DIMENSIONAL_ANALYSIS_BUILDER` | `FORMULA_REBUILDER` | `DYNAMIC_BALANCER` | `NUMERIC_RESPONSE` (schéma 5)), `item_purpose` (`PLACEMENT` | `PRE_TEST` | `PRACTICE` | `POST_TEST` | `J_PLUS_7` | `MOCK_TEST` (schéma 5)), `prompt_i18n_json` (TEXT), `glossary_ids_json` (TEXT), `params_json` (TEXT), `answer_json` (TEXT), `license_type` (CHECK IN `'INTERNAL_ORIGINAL'`, `'PUBLIC_DOMAIN'`, `'CC_BY_4_0'` — **interdire `'CC_BY_SA'`, `'CC_BY_NC_SA'` et `'CC_BY_NC'`** ; `CC_BY_NC` est refusée depuis le 13 déc. 2026, à l'import par `LicensePolicy` et, depuis la migration v5, par la contrainte), `source_reference` (TEXT), `review_status` (`draft` | `founder_checked` | `expert_reviewed` depuis le schéma 6 ; en production, seuls `founder_checked` et `expert_reviewed` sont servis).
   - **5 bis. `item_steps`** (normalisation des étapes, remplace l'ancien `items.steps_json`) : `item_id` (FK → `items`, CASCADE), `step_index` (INT ≥ 0), `step_id` (TEXT, unique par item), `expected_blocks_json` (TEXT), `hints_i18n_json` (TEXT — indices gradués), `misconception_ids_json` (TEXT). PK `(item_id, step_index)`.
6. `misconceptions` : `misconception_id` (PK), `description_i18n_json` (TEXT), `learner_hint_i18n_json` (TEXT — 3 niveaux gradués), `tutor_question_i18n_json` (TEXT), `remediation_concept_id` (FK nullable).
7. `glossary_terms` : `term_id` (PK), `category` (TEXT), `translations_json` (TEXT contenant `en`, `fr`, `es` avec `title`, `def` et `reviewer`).
8. `review_states` : `profile_id` (FK), `concept_id` (FK), `procedural_mastery_pct` (REAL), `conceptual_mastery_pct` (REAL), `fsrs_stability` (REAL), `fsrs_difficulty` (REAL), `fsrs_reps` (INT), `fsrs_lapses` (INT), `next_review_at` (INT), `last_reviewed_at` (INT). PK `(profile_id, concept_id)`.
9. `attempt_events` : `event_id` (PK), `profile_id` (FK), `item_id` (FK), `step_id` (TEXT), `submitted_blocks_json` (TEXT), `is_correct` (BOOL), `detected_misconception_id` (TEXT nullable), `duration_ms` (INT), `is_tutored_session` (BOOL), `recorded_at` (INT), `test_run_id` (FK nullable vers `practice_test_runs`, `ON DELETE SET NULL` — schéma 5).
9 bis. `practice_test_runs` (schéma 5) : `run_id` (PK), `profile_id` (FK), `subtest` (`AR` | `MK`), `time_limit_ms` (INT nullable > 0 ; null = sans chronomètre), `item_ids_json` (TEXT), `started_at` (INT), `finished_at` (INT nullable). Aucun score stocké : il est recalculé à partir des `attempt_events` du test.
10. `active_session_snapshots` : `profile_id` (PK, FK), `item_id` (FK), `current_step_index` (INT), `serialized_state_json` (TEXT), `updated_at` (INT).

## Contraintes d'intégrité implémentées (Drift — `lib/core/database/tables.dart`)
- Énumérations stockées sous forme de codes texte stables (`CodedEnumConverter`) + `CHECK (... IN (...))` sur chaque colonne d'énumération.
- `parent_settings.id = 1` (ligne unique) ; `learner_profiles` : `CHECK (role <> 'EARLY' OR daily_limit_minutes <= 10)`.
- `concept_dependencies` : pas d'auto-dépendance ; les cycles sont refusés par `ConceptGraphDao.wouldCreateCycle`.
- `PRAGMA foreign_keys = ON` ; suppression d'un profil en cascade vers `review_states`, `attempt_events`, `active_session_snapshots`.
- Ouverture refusée (`SqlCipherUnavailableException`) si la bibliothèque chargée n'est pas SQLCipher : la base n'est jamais écrite en clair.
- Clé de base : 256 bits aléatoires (`Random.secure`) conservés dans le Keystore/Keychain via `flutter_secure_storage` — indépendante du PIN, afin que l'écran de sélection de profils reste accessible sans PIN.

## Sauvegarde locale `.omni` (T1.5)
- Contenu : `learner_profiles`, `review_states`, `attempt_events`, `active_session_snapshots` + `parent_settings` (hash du PIN, langue parent). Le contenu pédagogique (concepts, items, glossaire) n'est pas exporté : il provient des assets de l'app.
- Conteneur : `"OMNI"` · version (1 o) · itérations PBKDF2 (uint32) · sel (16 o) · nonce (12 o) · AES-256-GCM(gzip(JSON)), tag 128 bits, en-tête authentifié (AAD).
- Clé : PBKDF2-HMAC-SHA256(PIN parent, sel, 200 000 itérations). ⚠️ Un PIN à 4 chiffres n'offre que 10 000 combinaisons : le coût de dérivation ralentit une attaque hors-ligne sans l'empêcher. Le fichier doit rester sous le contrôle de la famille.
- Restauration : transaction unique qui remplace les données utilisateur ; noms de colonnes validés contre le schéma, valeurs liées ; les lignes référant à un concept/item absent sont ignorées et comptées.

## Contenu initial embarqué (T2.5)
- Fichiers : `assets/seed/curriculum_v1.json` (concepts + prérequis, erreurs types, items + étapes) et `assets/seed/glossary_v1.json` (termes EN/FR/ES).
- Validation stricte avant toute écriture (`SeedBundle.parse`) : licences (`LicensePolicy`), textes `en` + `fr` obligatoires, termes de glossaire et erreurs types référencés existants, prérequis placés avant le concept sur le fil (graphe acyclique), consignes décodées par les moteurs des gabarits et réponse déclarée vérifiée par ces moteurs (tolérance et chiffres significatifs compris).
- Import idempotent à chaque démarrage (`SeedImporter`, une transaction, upsert ; étapes d'un item remplacées en bloc) : les profils, tentatives et états FSRS ne sont jamais modifiés.
- Version 2 (T3.5) : 22 concepts, 123 items (pratique, pré-/post-tests, J+7, positionnement), 7 erreurs types, 26 termes de glossaire.
- Version 3 (T4.1) : + concept `formula_rearrange` (6 items `FORMULA_REBUILDER`) et erreur type `MC_INVERTED_FORMULA` — 23 concepts, 8 erreurs types.
- Version 3 (T4.2) : + concept `equation_balancing` (6 items `DYNAMIC_BALANCER`, prérequis de `stoichiometry`) et erreurs types `MC_CHANGE_SUBSCRIPT`, `MC_NOT_LOWEST_TERMS` — 24 concepts, 10 erreurs types.
- Version 4 (T4.4) : fil complet — 45 concepts (primaire 10, collège 19, lycée 16), 240 items (chaque concept : pré-test, ≥ 2 pratiques, post-test, J+7 ; positionnement dans les 3 tranches), 10 erreurs types, 38 termes de glossaire. Tout en `draft` jusqu'à la relecture (`docs/review/RAPPORT_RELECTURE.md`).
- Version 5 (T5.4) : + une micro-leçon par concept (45 leçons EN/FR/ES en `draft`) ; items, erreurs types et glossaire inchangés.
- `review_status` : le seed est livré en `draft`. Les builds release ne servent que les items `signed` ; les traductions du glossaire ont `reviewer = null` (l'espagnol non relu se replie sur l'anglais).

## Séances, reprise et FSRS (T2.4)
- `attempt_events.step_id` : identifiant d'étape `item_steps.step_id` (STEP_SOLVER), `chain` / `value` (DIMENSIONAL_ANALYSIS_BUILDER) ou `model` (FRACTION_MODEL) ; `duration_ms` = temps depuis l'action précédente. Le temps d'écran du jour est la somme de ces durées depuis minuit (heure locale).
- `active_session_snapshots.serialized_state_json` : `{"plan": {"mode", "itemIds", "index"}, "state": <état du gabarit>, "itemElapsedMs"}` ; réécrit après chaque action validée, supprimé en fin de séance.
- `review_states` : FSRS-4.5 (poids par défaut, rétention 0,9) ; maîtrises procédurale/conceptuelle en moyenne mobile (poids 0,4).
- Profils `EARLY` : aucune ligne écrite dans ces trois tables.

## Évaluations, Mode Tuteur et Éveil (Sprint 3)
- Aucune table ni colonne ajoutée : positionnement, pré-/post-tests et rappels J+7 sont dérivés de `attempt_events` joint à `items.item_purpose` (`AssessmentRepository`), en excluant `is_tutored_session = 1`. Un item de test est réussi si toutes ses tentatives sont justes ; un post-test repassé n'est évalué que sur les tentatives postérieures à la dernière pratique du concept.
- Positionnement réussi : `review_states` initialisé à 80 % de maîtrise et un premier passage FSRS « good », sans jamais écraser un état existant. Les tests (`PLACEMENT`, `PRE_TEST`, `POST_TEST`) ne modifient pas FSRS ; `PRACTICE` et `J_PLUS_7` oui.
- Mode Tuteur : les tentatives sont écrites sur le profil de l'enfant guidé avec `is_tutored_session = 1` (comptées dans son temps d'écran) ; aucun `active_session_snapshots` n'est écrit pour une séance accompagnée. `tutored_profile_ids_json` ne retient que des profils `LEARNER` d'une tranche d'âge inférieure à celle du tuteur.
- Éveil : activités générées à la volée, aucune lecture ni écriture de contenu ou de progression.

## Gabarit `FORMULA_REBUILDER` (T4.1)
- `params_json` : `{"task": "rebuild" | "isolate", "target": "m", "variables": [{"symbol", "tex"?, "name": {en, fr, es?}, "unit"?}], "given"?: {"target", "num", "den"}, "expected": {"num": ["n", "M"], "den": []}, "maxPower"?: 1–3}`. Un terme s'écrit `symbole` ou `symbole^p`.
- `answer_json` : `{"target", "num", "den"}` ; le validateur du seed exige qu'elle soit équivalente à `expected`, et pour `isolate` que `expected` soit bien `given` résolue pour la cible (sinon l'import échoue).
- Équivalence par monômes (`{symbole: exposant}`) : l'ordre et la répartition haut/bas réécrite sont indifférents ; formule à l'envers → `MC_INVERTED_FORMULA`.
- `attempt_events` : `step_id = "formula"`, `submitted_blocks_json = {"num", "den"}`. État de reprise : `{"num", "den", "hintLevel", "feedback", "done"}`.

## Gabarit `DYNAMIC_BALANCER` (T4.2)
- `params_json` : `{"reactants": ["CH4", "O2"], "products": ["CO2", "H2O"], "maxCoefficient"?: 2–20}`. Formules avec parenthèses (`Ca(OH)2`, `Fe2(SO4)3`).
- Les plus petits coefficients entiers sont calculés par élimination exacte (rationnels) ; le contenu est rejeté si l'équation n'a pas exactement un équilibrage (noyau de dimension 1), si un élément manque d'un côté ou si un coefficient dépasse `maxCoefficient`. `answer_json` = `{"coefficients": [1, 2, 1, 2]}` doit être cette solution.
- `attempt_events` : `step_id = "balance"`, `submitted_blocks_json = {"coefficients": […]}` (+ `"subscript": [espèce, partie]` quand l'élève touche un indice → `MC_CHANGE_SUBSCRIPT`). Coefficients équilibrés mais divisibles → `MC_NOT_LOWEST_TERMS`. État de reprise : `{"coefficients", "hintLevel", "feedback", "done"}`.

## Relecture et signature du contenu (T4.3)
- En release (`LearningRepository.allowDraftContent = false`), seuls les items `signed` sont servis ; un concept sans item signé disparaît du parcours. L'espagnol du glossaire n'est servi que si sa traduction porte un `reviewer` ; sinon repli anglais.
- Outil en ligne de commande (Dart pur, hors APK) :
  - `dart run tool/review_content.dart validate` — valide le seed comme à l'import.
  - `dart run tool/review_content.dart report [--concept ID] [--out docs/review/RAPPORT_RELECTURE.md]` — rapport Markdown par concept : consignes EN/FR/ES, réponse et étapes **calculées par les moteurs**, erreurs types, licence, source, case « Approuvé ».
  - `dart run tool/review_content.dart sign --reviewer "Nom" (--items ID,ID | --concept ID,ID) [--date AAAA-MM-JJ]` — `reviewStatus = signed` et `source` complétée par « · relu par Nom le AAAA-MM-JJ ».
  - `dart run tool/review_content.dart sign-glossary --reviewer "Nom" --lang en|fr|es (--terms ID,ID | --all)` — `reviewer = "Nom (AAAA-MM-JJ)"` sur la traduction.
- Le seed est revalidé avant et après chaque signature ; rien n'est écrit en cas d'échec, et le JSON est réécrit à l'identique hors champs modifiés. La signature reste un acte humain : l'outil n'approuve jamais rien seul.
- Aperçu relecteur (debug uniquement, `reviewPreviewEnabledProvider = !kReleaseMode`, espace parent derrière le PIN) : chaque item, signé ou non, jouable dans la langue de contenu choisie avec la réponse attendue affichée ; aucune tentative enregistrée.

## Accessibilité et espagnol (T4.5)
- Audits automatiques : `test/accessibility/template_a11y_test.dart` (gabarits) et `screen_a11y_test.dart` (écrans principaux, texte ×1 et ×2) vérifient `androidTapTargetGuideline`, `iOSTapTargetGuideline`, `labeledTapTargetGuideline` et `textContrastGuideline`.
- Les formules (`fittedMath`), les lignes d'unités et les formules chimiques se réduisent à la largeur disponible au lieu de déborder ; `seed_render_test` rend les 240 items en texte ×2.
- Espagnol activé à la compilation par `--dart-define=OMNI_ENABLE_ES=true` (`FeatureFlags.spanishEnabled`) ; `test/l10n/spanish_coverage_test.dart` échoue si une clé d'interface, une consigne, un indice, une erreur type, un nom de concept ou un terme du glossaire manque en `es`. Le glossaire ES n'est servi qu'une fois relu (repli sur l'anglais).

## Club Famille et schéma v2 (T4.7)
- `schemaVersion = 2`. La migration `onUpgrade` (depuis 1) crée la table `kudos`, ajoute `parent_settings.weekly_family_goal` et crée l'index `idx_kudos_to`. Elle est testée sur une base au schéma 1.
- Table **12. `kudos`** : `kudos_id`, `from_profile_id` → `learner_profiles` (cascade), `to_profile_id` → `learner_profiles` (cascade), `message` (code du catalogue `KudosMessage`, `CHECK IN (...)`), `sent_at`, `seen_at`. Contrainte `CHECK (from_profile_id <> to_profile_id)`. **Aucun texte libre** : le libellé vient des ARB EN/FR/ES.
- `parent_settings.weekly_family_goal` : entier de 1 à 500, ou NULL pour l'objectif par défaut (5 × profils qui apprennent). Le parent le règle par pas de 5, sans saisie.
- Dérivé sans stockage, à partir de `attempt_events`, `review_states` et des post-tests :
  - séries de régularité (jours civils locaux consécutifs, vivantes jusqu'à hier) ;
  - défi de la semaine (lundi → lundi) : items avec une réponse juste à leur dernière étape (pour une équation `STEP_SOLVER`, le **résultat final** validé : une tentative `"phase":"operation"` ne compte pas), une fois par profil et par item, cumulés pour toute la famille, sans détail par enfant ;
  - mur des exploits (concept maîtrisé ≥ 80 %, post-test réussi ≥ 80 %, paliers de série 3/7/14/30/60/100 jours, défi atteint), en ordre chronologique, sans classement.
- Les profils Éveil sont exclus de tout : ni série, ni kudos, ni mur.
- Sauvegarde `.omni` : `kudos` est ajoutée aux tables utilisateur et `weekly_family_goal` aux réglages parent. Les sauvegardes au schéma 1 restent restaurables.

## Micro-leçons et schéma v3 (T5.1)
- `schemaVersion = 3`. La migration `onUpgrade` (depuis 1 ou 2) ajoute à `concepts` les colonnes `key_idea_i18n_json`, `worked_example_i18n_json`, `common_pitfall_i18n_json` (nullables) et `lesson_review_status` (`CHECK IN ('draft','signed')`, défaut `draft`) ; le contenu est réimporté depuis les assets au démarrage. Testée sur des bases aux schémas 1 et 2.
- Les sauvegardes `.omni` ne contiennent pas de contenu pédagogique : celles des schémas 1 et 2 se restaurent sans changement.
- Seed : bloc `lesson` facultatif par concept, décodé par `ConceptLesson` (`lib/features/lesson/domain/`) :
  - `keyIdea` : `{"text": {en, fr, es?}, "analogy": {en, fr, es?}}` ;
  - `workedExample` : `{"problem": {…}, "steps": [{"text": {…}, "tex"?: "…"}]}`, 3 à 4 étapes ; le texte de chaque étape est lu à voix haute, la formule TeX est commune aux langues, écrite avec `.` et localisée à l'affichage (`localizeTex` : `2.5` → `2{,}5`) ;
  - `commonPitfall` : `{"mistake": {…}, "fix": {…}, "wrongTex"?, "rightTex"?}` ;
  - `reviewStatus` (`draft` | `signed`) et `reviewer` (« Nom (AAAA-MM-JJ) », obligatoire si signée).
- Validation : `en` + `fr` obligatoires, langues connues uniquement, 3–4 étapes, TeX non vide à accolades équilibrées (l'analyse complète par `flutter_math_fork` est faite par les tests de rendu).
- Relecture : `dart run tool/review_content.dart sign-lesson --reviewer "Nom" (--concept ID,ID | --all) [--date AAAA-MM-JJ]` ; le rapport comporte une section « Micro-leçon » par concept. La relecture d'une leçon est indépendante de celle des items.

## Micro-leçons : lecture, parcours et séance (T5.2 – T5.4)
- Lecture : `LessonRepository` (`lib/features/lesson/data/`) relit les colonnes de `concepts`. En release (`allowDraftContent = false`, comme pour les items), une leçon `draft` n'est jamais montrée : ni icône, ni ouverture automatique, ni bouton en séance.
- Ouverture automatique (`shouldAutoOpen`) : leçon affichable, `MIN(procedural_mastery_pct, conceptual_mastery_pct) < 20` (0 sans ligne `review_states`) et aucune ligne `attempt_events` sur un item `PRACTICE` du concept. Les tentatives de `PRE_TEST` ne comptent pas : dans la séance d'un concept, la leçon s'ouvre juste avant le premier item de pratique, après le pré-test, pour ne pas fausser le gain pré → post.
- Séance : bouton « Revoir la leçon » sur les items `PRACTICE` d'une séance `practice` uniquement (jamais pendant positionnement, pré-/post-tests ni échauffement J+7). La leçon s'ouvre par-dessus la séance : l'état du gabarit et `active_session_snapshots` restent inchangés, les chronomètres de l'item (`duration_ms`, temps d'écran) sont suspendus pendant la lecture. Consulter une leçon n'écrit aucune ligne.
- Contenu (T5.4) : 45 leçons (une par concept) en EN/FR/ES, toutes en `draft` ; exemples résolus différents des items de pratique. Contrôles : `test/features/lesson/lesson_content_test.dart` (rendu des 45 leçons à 360 dp en FR ×2 et EN ×1, formules analysées par `flutter_math_fork`, lecture vocale de chaque carte et étape) et `test/l10n/spanish_coverage_test.dart` (tout texte de leçon en `es`).
- Taille (6 déc. 2026, après Sprint 5) : arm64-v8a 24,63 Mo · armeabi-v7a 20,98 Mo · x86_64 26,24 Mo (+0,2 Mo environ), aucune permission réseau. `check_release_size.sh` avertit tant qu'aucune leçon n'est signée.

## Modes d'utilisation, « Ma Classe » et schéma v4 (Sprint 6)
- `schemaVersion = 4`. La migration `onUpgrade` (depuis 1, 2 ou 3) :
  - reconstruit `learner_profiles` (`Migrator.alterTable`) pour élargir le `CHECK` de `age_band` à `ADULT` et ajouter `assigned_concept_ids_json` et `weekly_class_goal`. Les clés étrangères sont désactivées (`PRAGMA foreign_keys = OFF`) le temps de la copie : sans cela, la suppression de l'ancienne table effacerait en cascade `review_states`, `attempt_events`, `active_session_snapshots` et `kudos`. `PRAGMA foreign_key_check` est contrôlé en fin de migration, puis `beforeOpen` réactive les clés ;
  - crée `app_settings` et `class_progress_imports` ;
  - insère `usage_mode = 'FAMILY'` si la base contient déjà un PIN ou un profil (installation existante) ; une base vide reste sans mode et ouvre l'écran de choix.
  - Testée depuis une vraie base v3 (`downgradeToV3`), ainsi que depuis les schémas 1 et 2.
- Table **13. `app_settings`** : `id` (PK fixe = 1), `usage_mode` (`FAMILY` | `SOLO` | `CLASSROOM`), `created_at`. Séparée de `parent_settings`, dont le `pin_hash` reste obligatoire : hors Mode Famille, aucune ligne `parent_settings` n'existe tant que le PIN facultatif n'est pas créé (l'interface suit alors la langue du premier profil).
- Table **14. `class_progress_imports`** : `import_id` (PK), `tutor_profile_id` → `learner_profiles` (cascade), `learner_key` (identifiant du profil sur l'appareil de l'élève), `display_name`, `avatar_id`, `age_band`, `summary_json` (résumé validé puis ré-encodé), `exported_at`, `imported_at`. `UNIQUE (tutor_profile_id, learner_key)` : un seul résumé (le plus récent) par élève et par tuteur.
- Règles « Ma Classe » (`lib/features/classroom/`), dérivées sans stockage : apprentis = `tutored_profile_ids_json` filtré par `ProfileDraft.canBeTutoredBy` (jamais `EARLY`) ; concept en cours = premier du fil < 80 % ; maîtrise globale = moyenne des maîtrises du fil ; 2 erreurs types les plus fréquentes ; objectif de classe = défi hebdomadaire du Club Famille restreint aux apprentis (défaut 5 × apprentis). Un devoir doit appartenir au fil jouable de l'apprenti ; il est « terminé » à 80 % de maîtrise.
- Fichier **`.omniprogress`** (T6.3) : même conteneur que `.omni` (`"OMNI"`, AES-256-GCM, PBKDF2-HMAC-SHA256 200 000 itérations) avec un code de partage à 4 chiffres. Charge utile `{"format": "omnilearn-progress", "version": 1, "learner": {key, displayName, avatarId, ageBand}, "exportedAt", "globalMasteryPct", "streakDays", "lastSessionAt", "currentConceptId", "concepts": [{id, pct}], "assignments": [{id, pct}], "misconceptions": [{id, count}]}`. Ni tentatives, ni réponses, ni centres d'intérêt, ni objectifs, ni langue, ni PIN. Validation stricte à l'import (`ProgressSummary.fromJson` : types, bornes 0–100, identifiants ≤ 64 caractères, prénom 1–30 caractères, au plus 200 concepts, 3 devoirs et 5 erreurs types). Noms de concepts et d'erreurs types résolus localement.
- Sauvegarde `.omni` : `class_progress_imports` ajoutée aux tables utilisateur (après `kudos`) et `appSettings.usage_mode` à la charge utile. Les sauvegardes des schémas 1, 2 et 3 se restaurent sans changement (colonnes par défaut, mode inchangé).
- Taille (6 déc. 2026, après Sprint 6) : arm64-v8a 24,82 Mo · armeabi-v7a 21,23 Mo · x86_64 26,43 Mo (+0,2 Mo environ), aucune permission réseau, aucune dépendance ajoutée.

## Socle du module ASVAB et schéma v5 (Sprint A, TA.1a)
- `schemaVersion = 5`. La migration `onUpgrade` (depuis 4) reconstruit `items` (nouvelles contraintes `CHECK` : `NUMERIC_RESPONSE`, `MOCK_TEST`, licence `CC_BY_NC` retirée), clés étrangères suspendues pendant la copie comme en v4. Elle ajoute `learner_profiles.learning_track` (défaut `CORE`), `concepts.exclusive_track`, `attempt_events.test_run_id` et l'index `idx_attempts_test_run`, puis crée `track_concepts` et `practice_test_runs`. Depuis un schéma 3 ou plus ancien, la reconstruction v4 de `learner_profiles` crée directement `learning_track`.
  - Testée depuis une vraie base v4 (`downgradeToV4`, DDL du schéma 4 figé dans `test/helpers/schema_v4.dart`) et, par enchaînement, depuis les schémas 1 à 3.
- Sauvegarde `.omni` : `practice_test_runs` ajoutée aux tables utilisateur (avant `attempt_events`). Les sauvegardes des schémas 1 à 4 se restaurent sans changement : colonnes absentes = défaut (`CORE`, pas de test blanc).
- Interrupteur `OMNI_ENABLE_ASVAB` (`FeatureFlags`, même mécanisme que `OMNI_ENABLE_ES`), désactivé par défaut. Sans lui : seul `CORE` est proposé et un profil `ASVAB` restauré suit le fil principal (`FeatureFlags.effectiveTrack`).
- Fil principal protégé : `conceptPath` et le positionnement ignorent tout concept dont `exclusive_track` n'est pas nul ; les items `MOCK_TEST` ne sont jamais proposés en pratique (filtre par but).
- Seed : section facultative `"tracks": [{"id": "ASVAB", "concepts": [...]}]` et champ de concept `"exclusiveTrack"`. Un concept réservé doit figurer dans son parcours ; ses items, sa leçon et les erreurs types qui y renvoient peuvent être en anglais seul ; son nom reste exigé en EN et FR.
- Gabarit `NUMERIC_RESPONSE` (`lib/features/numeric_response/`) : valeur exacte `q`, `q·π` ou `q·√n` (`ExactValue`). `params_json` : `compute` (expression écrite à partir des nombres de l'énoncé, évaluée exactement par `ExactExpression` : `+ − × ÷ ^`, parenthèses, `pi`, `sqrt`), `display` (`fraction` | `decimal`), `prefix` / `suffix` TeX facultatifs, `distractors` (0 à 3, `{"value", "misconception"?}`), `hints`, `figure` (`rectangle`, `right_triangle`, `triangle`, `circle`, `box`, `cylinder`, `line_angles`, avec étiquettes courtes et texte alternatif `en` requis, dessinée par `CustomPainter`), `choices`. Lignes `item_steps` facultatives : sous-étapes guidées (`compute`, `prompt`). `SeedBundle` recalcule `answer.value` ; un item `MOCK_TEST` doit être un `NUMERIC_RESPONSE` à une question et 3 distracteurs. 4 choix A–D rangés par valeur croissante ; un distracteur relié à une erreur type la journalise.
- `STEP_SOLVER` : `params_json.relation` (`=`, `<`, `<=`, `>`, `>=`). Multiplier ou diviser par un négatif inverse le sens ; en phase résultat, l'apprenant choisit le sens (pré-rempli avec le sens actuel). Oubli d'inversion → `MC_INEQUALITY_NO_FLIP`. La réponse déclarée porte `relation`, vérifiée par `SeedBundle`.

## Trois statuts de relecture et schéma v6 (Sprint P, TP.1)
- Statuts : `draft` (non relu) → `founder_checked` (relu par Philippe) → `expert_reviewed` (relu par un enseignant, nom affiché avec son accord). `signed` disparaît. En release, seuls `founder_checked` et `expert_reviewed` sont servis (items, micro-leçons, glossaire) ; en développement, tout est servi. L'espagnol du glossaire n'est jamais servi non relu (repli anglais) ; en release, un terme dont aucune traduction n'est relue n'est pas affiché.
- `schemaVersion = 6`. La migration `onUpgrade` (depuis 5) reconstruit `items` et `concepts` (nouvelles contraintes `CHECK`) ; `signed` y devient `draft`. Le contenu est réimporté depuis les assets au démarrage. Testée depuis une vraie base v5 (`downgradeToV5`, DDL figé dans `test/helpers/schema_v5.dart`). Les sauvegardes `.omni` ne contiennent pas de contenu : aucun changement.
- Seed : `items[].reviewer`, `concepts[].lesson.reviewer` et `glossary.terms[].translations.<lang>.{status, reviewer}` ; un statut relu exige un relecteur, et inversement (`SeedBundle`). La source d'un item ne porte plus de trace de relecture.
- Décision du 13 déc. 2026 : tout le contenu signé le 6 déc. est revenu en `draft`. Philippe le repasse lui-même en `founder_checked` (`tool/review_content.dart sign|sign-lesson|sign-glossary --level founder --reviewer … --date … (--all | …)`). `--level expert` exige `--consent`. Claude Code ne lance jamais ces commandes (`CLAUDE.md`).

## Retours du pilote et schéma v7 (Sprint P, TP.3)
- `content_feedback` : `feedback_id` (PK), `profile_id` (FK cascade), `target_key` (`item:<id>` ou `lesson:<concept_id>`, unique par profil : le dernier choix remplace le précédent), `item_id` / `concept_id` (FK cascade, exactement un des deux, `CHECK`), `kind` (`UNDERSTOOD` | `NOT_UNDERSTOOD` | `ERROR_SUSPECTED`), `comment` (≤ 280 caractères, adultes et tuteurs seulement, contrôlé par `FeedbackRepository`), `recorded_at`.
- Jamais pour un profil Éveil (rôle `EARLY` ou tranche 3–5 ans).
- `schemaVersion = 7` : `onUpgrade` crée la table (depuis 6). Testée depuis une base v6 (`downgradeToV6`).
- Sauvegardes `.omni` : `content_feedback` fait partie des tables utilisateur ; une sauvegarde antérieure (sans la table) se restaure sans retours.
- Export : résumé Markdown anonyme (tranche d'âge seulement, ni prénom ni identifiant de profil), non chiffré, écrit dans le dossier des sauvegardes depuis l'espace parent.

## Chimie du lycée gelée en release (Sprint P, TP.4)
- `ContentPolicy` (`lib/core/content/content_policy.dart`) décide des statuts servis par concept. En release, c'est `founder_checked` ou `expert_reviewed`, sauf pour la chimie (`scienceConceptIds`), qui exige `expert_reviewed` par un enseignant de sciences. En développement, tout est servi.
- La règle est appliquée à `LearningRepository.playableItems`, ce qui couvre le parcours, les séances, le positionnement et les révisions, ainsi qu'à `LessonRepository`. Aucun changement de schéma.
