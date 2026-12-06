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
for apk in build/app/outputs/flutter-apk/app-*-release.apk; do
  if [[ ! -x "$APKSIGNER" ]]; then
    echo "apksigner introuvable : signature non contrôlée"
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
done
# Contenu : en release, seuls les items signés sont servis.
# Une leçon signée porte aussi `reviewStatus: signed` et, elle seule, une clé
# `reviewer` (T5.1) : on la décompte des items.
signed_all=$(grep -c '"reviewStatus": "signed"' assets/seed/curriculum_v1.json || true)
lessons_signed=$(grep -c '"reviewer": "' assets/seed/curriculum_v1.json || true)
signed=$((signed_all - lessons_signed))
if (( lessons_signed == 0 )); then
  echo "AVERTISSEMENT : aucune micro-leçon signée — l'APK release n'affichera aucune leçon (dart run tool/review_content.dart sign-lesson)."
else
  echo "OK    contenu : $lessons_signed micro-leçon(s) signée(s)"
fi
if (( signed == 0 )); then
  echo "AVERTISSEMENT : aucun item signé — l'APK release ne proposera aucune activité (voir docs/RELEASE.md)."
else
  echo "OK    contenu : $signed item(s) signé(s)"
fi
exit $status
