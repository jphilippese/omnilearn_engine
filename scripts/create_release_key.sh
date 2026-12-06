#!/usr/bin/env bash
# Crée la clé de signature release locale (T4.6), une seule fois par machine.
# La clé et ses mots de passe restent hors dépôt (voir .gitignore) :
#   ~/.omnilearn/omnilearn-release.jks  +  android/key.properties
# Sauvegardez ce dossier en lieu sûr : sans lui, impossible de publier une
# mise à jour installable par-dessus la version déjà distribuée.
set -euo pipefail
cd "$(dirname "$0")/.."

KEY_DIR="${OMNI_KEY_DIR:-$HOME/.omnilearn}"
STORE="$KEY_DIR/omnilearn-release.jks"
PROPS="android/key.properties"

if [[ -f "$PROPS" ]]; then
  echo "android/key.properties existe déjà : rien à faire."
  exit 0
fi
mkdir -p "$KEY_DIR"
chmod 700 "$KEY_DIR"

read -r -s -p "Mot de passe de la clé (≥ 6 caractères) : " PASS; echo
read -r -s -p "Confirmation : " PASS2; echo
[[ "$PASS" == "$PASS2" && ${#PASS} -ge 6 ]] || { echo "Mots de passe invalides."; exit 1; }

keytool -genkeypair -v -keystore "$STORE" -storetype JKS \
  -keyalg RSA -keysize 4096 -validity 10000 -alias omnilearn \
  -storepass "$PASS" -keypass "$PASS" \
  -dname "CN=OmniLearn Pilote, O=Projet personnel"

umask 077
cat > "$PROPS" <<PROPS_EOF
storeFile=$STORE
storePassword=$PASS
keyAlias=omnilearn
keyPassword=$PASS
PROPS_EOF
echo "Clé créée : $STORE ; configuration : $PROPS (ignoré par Git)."
