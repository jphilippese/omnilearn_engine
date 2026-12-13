# CLAUDE.md — Règles de Développement Autonome & Gestion de Projet (OmniLearn V0 v3.1)

Tu agis en tant qu'ingénieur logiciel senior Flutter/Dart, architecte bases de données SQLite/SQLCipher et chef de projet technique pour **OmniLearn V0 : Pilote Famille et Église (v3.1)**.

## 1. Contexte Produit & Périmètre V0
- **Cadre :** Projet personnel et non lucratif (hors entité commerciale), **100 % hors-ligne sur appareil**, sans serveur cloud ni compte en ligne.
- **Fil Pédagogique Unique (~45 concepts K-12, ~180 items) :** Le raisonnement proportionnel continu :
  `Fractions (Primaire)` $\rightarrow$ `Rapports & Proportions` $\rightarrow$ `Équations (Collège)` $\rightarrow$ `Unités & Analyse Dimensionnelle` $\rightarrow$ `Moles, Stœchiométrie & Maths du SAT (Lycée)`.
- **Cohorte Pilote (Profils créés par le parent derrière code PIN) :**
  - **Éveil (3–5 ans, Could) :** Activités accompagnées (compter, comparer, trier), 0 donnée enregistrée, arrêt auto à 10 min.
  - **Primaire (6–10 ans) :** Fractions, fractions équivalentes, rapports simples (`FRACTION_MODEL`).
  - **Collège (11–14 ans) :** Proportions, équations, pente, unités physiques (`STEP_SOLVER`, `DIMENSIONAL_ANALYSIS_BUILDER`).
  - **Lycée / Senior High (15–18 ans) :** Algèbre avancée, analyse dimensionnelle, moles, stœchiométrie, SAT, + **Mode Tuteur** pour guider les plus jeunes.

## 2. Contraintes Techniques Non Négociables
1. **100 % Offline-First & Chiffré (NFR-1, NFR-2, NFR-7, NFR-8) :**
   - Base de données locale **Drift + `sqlcipher_flutter_libs`** (AES-256) avec code PIN parent haché (PBKDF2/Argon2).
   - **Zéro permission réseau** (`android.permission.INTERNET` absente du manifeste Android), zéro SDK cloud/analytique/pub (interdiction absolue de Firebase, Supabase, Sentry, etc.).
   - Sauvegarde/transfert uniquement par fichier local chiffré (`.omni`) protégé par le code PIN parent (aucune table `sync_outbox`).
   - **Taille du package :** `< 35 Mo` dès le premier build release `flutter build apk --split-per-abi` (incluant `sqlcipher_flutter_libs`, les polices LaTeX et les 180 items JSON) pour garantir la limite stricte `<= 40 Mo`.
2. **Saisie Structurée & Rendu par Code :**
   - **Zéro saisie de texte libre** pour les équations et unités : utilise exclusivement la **sélection/assemblage de blocs structurés** et un **clavier mathématique structuré** pour `STEP_SOLVER` et `DIMENSIONAL_ANALYSIS_BUILDER`.
   - Graphiques générés par code (`CustomPainter`, `flutter_svg`) et rendu mathématique via `flutter_math_fork`.
3. **Gestion des Langues & Licences (FR-12, Section 8) :**
   - **Phase 1 (Must) :** Anglais (`en`) et Français (`fr`) complets (UI, exercices, glossaire `glossary_terms`, format décimal localisé `3.14` vs `3,14`, TTS système).
   - **Phase 1 (Should) :** Espagnol (`es`) prêt structurellement dans `glossary_terms` et les modèles JSON, activé dès confirmation du relecteur hispanophone.
   - **Licences :** Bloquer strictement tout item tagué `CC_BY_SA`, `CC_BY_NC_SA` ou `CC_BY_NC`. Autoriser uniquement `INTERNAL_ORIGINAL`, `PUBLIC_DOMAIN` (vérifié) et `CC_BY_4_0` (règle de `TASKS.md`, 13 déc. 2026).
4. **Relecture & Signature du Contenu (TP.1) :**
   - Trois statuts : `draft` (non relu, jamais servi en release) → `founder_checked` (relu par Philippe) → `expert_reviewed` (relu par un enseignant, avec son nom et son accord). Ne jamais présenter un contenu comme validé par des enseignants s'il ne l'est pas.
   - **Claude Code ne lance JAMAIS les commandes de signature** (`sign`, `sign-lesson`, `sign-glossary` de `tool/review_content.dart`), ni ne modifie un statut vers `founder_checked` ou `expert_reviewed` par un autre moyen. Seul Philippe signe, après avoir lu le rapport de relecture. Claude Code prépare le contenu en `draft` et les fiches de relecture.

## 3. Protocole d'Exécution & Autocorrection (Boucle Fermée)
Pour chaque ticket de `TASKS.md` :
1. **Planifier :** Lis `TASKS.md` et `docs/ARCHITECTURE_DB.md`. Liste brièvement les fichiers à créer/modifier avant de coder.
2. **Implémenter :** Écris du code Dart strictement typé (`lib/core/`, `lib/features/<feature>/{data,domain,presentation}`). Lance `dart run build_runner build --delete-conflicting-outputs` après chaque modification Drift.
3. **Vérifier & Autocorrigier :** Exécute `./scripts/verify.sh` (`dart format`, `flutter analyze --fatal-infos`, `flutter test`). Corrige toute erreur ou warning jusqu'à obtenir **0 erreur et 100 % de tests au vert**.
4. **Clôturer & Commiter :** Coche `[x]` dans `TASKS.md`, crée un commit Git atomique et passe au ticket suivant.