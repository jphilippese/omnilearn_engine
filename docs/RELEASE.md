# Préparer une version du pilote (T4.6)

## 1. Clé de signature

### Pourquoi c'est critique
Android n'installe une mise à jour **que si elle est signée avec la même clé** que la version déjà installée. Avec une autre clé, l'installation par-dessus échoue : la seule issue est de désinstaller, ce qui **efface les données des familles** (profils, progression), sauf sauvegarde `.omni`. La clé debug n'est jamais utilisée en release.

### Création (une fois, sur une seule machine)
```bash
./scripts/create_release_key.sh
```
Crée `~/.omnilearn/omnilearn-release.jks` et `android/key.properties`, tous deux **hors dépôt** (`.gitignore`). `key.properties` contient le mot de passe de la clé **en clair**. Sans ce fichier, `flutter build apk --release` échoue.

La variable `OMNI_KEY_PROPERTIES=/chemin/key.properties` permet d'utiliser un autre fichier (ex. clé jetable pour un essai, jamais distribué).

### Sauvegarde de la clé
Sauvegarder **`~/.omnilearn/omnilearn-release.jks` et `android/key.properties` ensemble**, en **deux copies chiffrées hors du Mac**, par exemple :
1. une clé USB chiffrée (APFS chiffré ou VeraCrypt), rangée hors de la maison du Mac ;
2. un gestionnaire de mots de passe (pièces jointes du coffre).

Interdits : Git (même privé), e-mail, messagerie, ou tout service de fichiers non chiffré de bout en bout. Après chaque sauvegarde, vérifier qu'une copie se relit (ouvrir le `.jks` avec `keytool -list -keystore <fichier>`). Perdre la clé = ne plus pouvoir mettre à jour l'app chez les familles.

### Empreinte du certificat (avant chaque distribution)
L'empreinte SHA-256 du certificat de l'APK doit être **identique** à celle de la version précédente :
```bash
apksigner verify --print-certs build/app/outputs/flutter-apk/app-arm64-v8a-release.apk | grep SHA-256
```
`./scripts/check_release_size.sh` la compare automatiquement à l'empreinte de référence `android/release-cert.sha256` (publique, versionnée ; ce n'est pas un secret). Lors de la **première** distribution, l'enregistrer une fois :
```bash
apksigner verify --print-certs build/app/outputs/flutter-apk/app-arm64-v8a-release.apk \
  | sed -n 's/.*certificate SHA-256 digest: //p' | head -1 > android/release-cert.sha256
```
puis commiter ce fichier. Ne jamais le modifier ensuite pour « faire passer » un contrôle : une empreinte différente signifie une autre clé.

## 2. Contenu relu
Trois statuts (TP.1) :

| Statut | Signification | Servi en release |
|---|---|---|
| `draft` | Non relu (contenu préparé par Claude Code) | Jamais |
| `founder_checked` | Relu et signé par Philippe | Oui, **sauf chimie** |
| `expert_reviewed` | Relu par un enseignant (nom et accord enregistrés) | Oui |

**Chimie du lycée** (TP.4, `ContentPolicy.scienceConceptIds` : masse molaire, `formula_rearrange`, concentration, équilibrages, stœchiométrie, réactif limitant, rendement, dilution, gaz parfaits) : servie en release **uniquement** en `expert_reviewed`, après relecture par un enseignant de sciences. La relecture du fondateur ne suffit pas.

Les mêmes règles s'appliquent aux micro-leçons ; le glossaire est relu langue par langue. Les items de test blanc ASVAB (`MOCK_TEST`) suivent aussi ces règles : une forme n'est proposée que si ses 15 questions sont servables. En debug, tout est servi pour le développement.

Procédure : lire `docs/review/RAPPORT_RELECTURE.md` et les fiches `docs/review/fiches/`, puis signer avec `dart run tool/review_content.dart sign | sign-lesson | sign-glossary` (voir `docs/ARCHITECTURE_DB.md`, section *Relecture et signature*). **Seul Philippe signe** ; Claude Code ne lance jamais ces commandes. `dart run tool/review_content.dart status` affiche ce qu'un APK release servira ; `./scripts/check_release_size.sh` avertit si rien n'est servable.

## 3. Contrôles
```bash
./scripts/verify.sh                       # format, analyse, tests unitaires et widgets
flutter test integration_test -d <appareil> # parcours pilote sur appareil/émulateur
./scripts/check_release_size.sh           # APK par ABI < 35 Mo, sans réseau, clé release, empreinte
```
`integration_test/pilot_flow_test.dart` couvre : premier lancement, PIN, profil, positionnement, fermeture puis reprise < 2 s, sauvegarde `.omni` restaurée sur une base vide. `test/features/backup/sprint2_compat_test.dart` restaure une sauvegarde produite par le code du Sprint 2 (`test/fixtures/sprint2_backup.omni`, PIN 2468).

### Contrôle manuel : mise à jour sans perte de la base (vrai téléphone)
La clé de la base chiffrée est rangée dans le stockage sécurisé d'Android (`flutter_secure_storage`). Si elle ne peut plus être relue après une mise à jour, l'app ne peut plus ouvrir les données des familles. Les tests automatiques ne couvrent pas ce cas : il se vérifie sur un **vrai téléphone Android**, pas sur l'émulateur.

1. Installer l'APK **actuellement distribué** (version précédente, même clé de signature).
2. Créer le PIN parent, un profil, faire une séance (quelques réponses) et noter sa progression.
3. Installer le nouvel APK **par-dessus**, sans désinstaller : `adb install -r app-<abi>-release.apk`.
4. Ouvrir l'app : le PIN parent est demandé (et non recréé), le profil, la progression et la séance à reprendre sont présents.
5. Redémarrer le téléphone, rouvrir l'app : mêmes vérifications.
6. Dans `adb logcat`, aucune erreur côté Dart (`E/flutter`, `SqliteException`, `file is not a database`). Les lignes `FlutterSecureStorage … Falling back to custom ciphers` sont tolérées **seulement** si les étapes 4 et 5 sont bonnes.

En cas d'échec, ne pas distribuer : les familles perdraient leurs données (seule une sauvegarde `.omni` permettrait de les retrouver).

## 4. Version
`pubspec.yaml` : `version: 0.4.0+4` (incrémenter le numéro après `+` à chaque APK distribué).

## 5. Distribution
Fichiers `build/app/outputs/flutter-apk/app-<abi>-release.apk`, remis aux familles avec `docs/GUIDE_PARENT_FR.md` / `docs/PARENT_GUIDE_EN.md`.

### Avant toute mise à jour chez les familles
1. Empreinte du certificat identique à la version précédente (section 1, contrôlée par `check_release_size.sh`).
2. Contrôle manuel de mise à jour sans perte de la base réussi (section 3).
3. **Rappeler aux familles de faire une sauvegarde `.omni` avant d'installer** : *Espace parent › Sauvegarde › Exporter une sauvegarde* (EN : *Parent area › Backup › Export a backup*), et de garder le PIN de cette sauvegarde. C'est leur seul filet si la mise à jour se passe mal.
