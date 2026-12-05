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

# Le manifeste fusionné de release ne doit contenir aucune permission réseau.
merged=$(find build/app/intermediates -path '*release*' -name AndroidManifest.xml | head -1)
if [[ -n "$merged" ]] && grep -qE 'android.permission.(INTERNET|ACCESS_NETWORK_STATE)' "$merged"; then
  echo "ÉCHEC : permission réseau présente dans $merged"
  status=1
fi
exit $status
