#!/usr/bin/env bash
# Build release Android par ABI et contrôle du budget de taille (CLAUDE.md §2) :
# chaque APK doit rester < 35 Mo (limite stricte <= 40 Mo).
set -euo pipefail

BUDGET_BYTES=$((35 * 1024 * 1024))
cd "$(dirname "$0")/.."

flutter build apk --release --split-per-abi

status=0
for apk in build/app/outputs/flutter-apk/app-*-release.apk; do
  size=$(stat -f%z "$apk" 2>/dev/null || stat -c%s "$apk")
  mb=$(awk "BEGIN { printf \"%.2f\", $size / 1048576 }")
  if (( size < BUDGET_BYTES )); then
    echo "OK    $(basename "$apk") : $mb Mo"
  else
    echo "ÉCHEC $(basename "$apk") : $mb Mo (budget 35 Mo)"
    status=1
  fi
done

# Aucune permission réseau dans les APK produits (inspection directe).
AAPT2=""
if [[ -n "${ANDROID_HOME:-}" ]]; then
  AAPT2=$(ls -d "$ANDROID_HOME"/build-tools/*/ 2>/dev/null | sort -V | tail -1)aapt2
fi
for apk in build/app/outputs/flutter-apk/app-*-release.apk; do
  if [[ -x "$AAPT2" ]]; then
    perms=$("$AAPT2" dump permissions "$apk")
  else
    merged=build/app/intermediates/merged_manifest/release/AndroidManifest.xml
    echo "aapt2 introuvable : contrôle sur $merged"
    perms=$(cat "$merged")
  fi
  if grep -qE 'android.permission.(INTERNET|ACCESS_NETWORK_STATE|ACCESS_WIFI_STATE)' <<<"$perms"; then
    echo "ÉCHEC $(basename "$apk") : permission réseau présente"
    status=1
  else
    echo "OK    $(basename "$apk") : aucune permission réseau"
  fi
done
# Signée par la clé release locale, jamais par la clé debug (T4.6).
APKSIGNER=""
if [[ -n "${ANDROID_HOME:-}" ]]; then
  APKSIGNER=$(ls -d "$ANDROID_HOME"/build-tools/*/ 2>/dev/null | sort -V | tail -1)apksigner
fi
# Empreinte attendue (docs/RELEASE.md §1) : même clé que la version
# précédente, sinon la mise à jour échoue chez les familles.
CERT_REF=android/release-cert.sha256
EXPECTED=""
if [[ -f "$CERT_REF" ]]; then
  EXPECTED=$(tr -d '[:space:]:' < "$CERT_REF" | tr '[:upper:]' '[:lower:]')
fi
for apk in build/app/outputs/flutter-apk/app-*-release.apk; do
  if [[ ! -x "$APKSIGNER" ]]; then
    echo "apksigner introuvable : signature et empreinte non contrôlées"
    break
  fi
  certs=$("$APKSIGNER" verify --print-certs "$apk" 2>&1) || {
    echo "ÉCHEC $(basename "$apk") : signature invalide"
    status=1
    continue
  }
  if grep -q "CN=Android Debug" <<<"$certs"; then
    echo "ÉCHEC $(basename "$apk") : signée avec la clé debug"
    status=1
  else
    echo "OK    $(basename "$apk") : $(grep -m1 'certificate DN' <<<"$certs" | sed 's/.*DN: //')"
  fi
  digest=$(sed -n 's/.*certificate SHA-256 digest: //p' <<<"$certs" | head -1 \
    | tr -d '[:space:]:' | tr '[:upper:]' '[:lower:]')
  if [[ -z "$EXPECTED" ]]; then
    echo "AVERTISSEMENT $(basename "$apk") : pas d'empreinte de référence ($CERT_REF)."
    echo "              Première distribution : enregistrer $digest (docs/RELEASE.md §1)."
  elif [[ "$digest" == "$EXPECTED" ]]; then
    echo "OK    $(basename "$apk") : empreinte identique à la version précédente"
  else
    echo "ÉCHEC $(basename "$apk") : empreinte $digest ≠ $EXPECTED (autre clé : mise à jour impossible)"
    status=1
  fi
done
# Contenu (TP.1, TP.4) : statuts de relecture et ce que l'APK servira.
# Seuls `founder_checked` et `expert_reviewed` sont servis en release ; la
# chimie exige `expert_reviewed`. La signature est lancée par Philippe
# uniquement (tool/review_content.dart sign …), jamais par ce script.
echo "--- Statuts du contenu"
if dart run tool/review_content.dart status; then
  echo "OK    contenu servi en release"
else
  echo "AVERTISSEMENT : aucun item relu — l'APK release ne proposera aucune activité (voir docs/review/fiches/README.md)."
fi
exit $status
