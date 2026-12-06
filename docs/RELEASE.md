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

## 4. Version
`pubspec.yaml` : `version: 0.4.0+4` (incrémenter le numéro après `+` à chaque APK distribué).

## 5. Distribution
Fichiers `build/app/outputs/flutter-apk/app-<abi>-release.apk`, remis aux familles avec `docs/GUIDE_PARENT_FR.md` / `docs/PARENT_GUIDE_EN.md`.
