#!/usr/bin/env bash
set -e

echo "=== 1. Formatage du code Dart ==="
dart format --output=none --set-exit-if-changed lib test || dart format lib test

echo "=== 2. Analyse statique Flutter (0 warning toléré) ==="
flutter analyze --fatal-infos

echo "=== 3. Exécution des tests unitaires et widgets ==="
flutter test --reporter expanded

echo "=== SUCCÈS : Toutes les vérifications sont au vert ==="