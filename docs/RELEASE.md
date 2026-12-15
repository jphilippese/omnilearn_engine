# Préparer une version du pilote (T4.6)

## 1. Clé de signature (une fois par machine)
```bash
./scripts/create_release_key.sh
```
Crée `~/.omnilearn/omnilearn-release.jks` et `android/key.properties`, tous deux **hors dépôt** (`.gitignore`). Sans ce fichier, `flutter build apk --release` échoue : la clé debug n'est jamais utilisée en release. Sauvegardez `~/.omnilearn/` et les mots de passe en lieu sûr : une mise à jour doit être signée par la même clé pour s'installer par-dessus la version distribuée.

La variable `OMNI_KEY_PROPERTIES=/chemin/key.properties` permet d'utiliser un autre fichier (ex. clé jetable pour un essai).

## 2. Contenu signé
En release, seuls les items `signed` sont servis. Relire puis signer avec `dart run tool/review_content.dart` (voir `docs/ARCHITECTURE_DB.md`, section *Relecture et signature*). Le script de contrôle avertit si aucun item n'est signé.

## 3. Contrôles
```bash
./scripts/verify.sh                       # format, analyse, tests unitaires et widgets
flutter test integration_test -d <appareil> # parcours pilote sur appareil/émulateur
./scripts/check_release_size.sh           # APK par ABI < 35 Mo, sans réseau, clé release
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
