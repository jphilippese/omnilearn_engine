import 'dart:io';

import 'package:flutter_test/flutter_test.dart';

/// Garde-fous NFR-1 / NFR-8 : aucune permission réseau en release et aucun
/// SDK cloud / analytique / publicitaire dans l'arbre de dépendances.
void main() {
  test('le manifeste Android main ne déclare aucune permission réseau', () {
    final manifest =
        File('android/app/src/main/AndroidManifest.xml').readAsStringSync();
    final permissions = RegExp(r'<uses-permission[^>]*>').allMatches(manifest);
    for (final match in permissions) {
      final tag = match.group(0)!;
      if (tag.contains('android.permission.INTERNET') ||
          tag.contains('NETWORK_STATE') ||
          tag.contains('WIFI_STATE')) {
        expect(
          tag,
          contains('tools:node="remove"'),
          reason: 'Permission réseau interdite : $tag',
        );
      }
    }
  });

  test('aucun SDK cloud, analytique ou publicitaire dans pubspec.lock', () {
    final lock = File('pubspec.lock').readAsStringSync();
    const forbidden = [
      'firebase',
      'supabase',
      'sentry',
      'google_mobile_ads',
      'amplitude',
      'mixpanel',
      'appwrite',
      'datadog',
      'bugsnag',
    ];
    for (final name in forbidden) {
      expect(
        RegExp('^  $name', multiLine: true).hasMatch(lock),
        isFalse,
        reason: 'Dépendance interdite détectée : $name',
      );
    }
  });
}
