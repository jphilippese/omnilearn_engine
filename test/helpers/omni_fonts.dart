import 'dart:convert';

import 'package:flutter/services.dart';

bool _loaded = false;

/// Charge toutes les polices déclarées (Atkinson Hyperlegible, KaTeX de
/// `flutter_math_fork`) dans le moteur de test, pour que les goldens
/// montrent le vrai rendu plutôt que des blocs.
Future<void> loadOmniFonts() async {
  if (_loaded) return;
  final manifest = jsonDecode(
    await rootBundle.loadString('FontManifest.json'),
  ) as List<dynamic>;
  for (final entry in manifest.cast<Map<String, dynamic>>()) {
    final loader = FontLoader(entry['family'] as String);
    for (final font in (entry['fonts'] as List).cast<Map<String, dynamic>>()) {
      loader.addFont(rootBundle.load(font['asset'] as String));
    }
    await loader.load();
  }
  _loaded = true;
}
