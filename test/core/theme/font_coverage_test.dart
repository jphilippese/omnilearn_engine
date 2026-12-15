import 'dart:convert';
import 'dart:io';

import 'package:flutter_test/flutter_test.dart';
import 'package:omnilearn_engine/core/content/seed/seed_importer.dart';
import 'package:omnilearn_engine/core/theme/omni_theme_data.dart';

import '../../helpers/font_cmap.dart';

/// TP.7 — tout caractère affiché (seed : items, leçons, glossaire, erreurs
/// types ; textes de l'interface `app_*.arb`) doit exister dans les polices
/// embarquées : aucun carré sur un appareil sans police système adéquate.
void main() {
  /// Dossier d'un paquet résolu (`.dart_tool/package_config.json`).
  String packageRoot(String name) {
    final config = jsonDecode(
      File('.dart_tool/package_config.json').readAsStringSync(),
    ) as Map<String, Object?>;
    final entry = (config['packages']! as List)
        .cast<Map<String, Object?>>()
        .firstWhere((p) => p['name'] == name);
    final root = Uri.parse(entry['rootUri']! as String);
    return root.isAbsolute
        ? root.toFilePath()
        : Directory('.dart_tool').uri.resolveUri(root).toFilePath();
  }

  /// Polices du thème : celles de `pubspec.yaml` (section `flutter:
  /// fonts:`) et KaTeX_Main de flutter_math_fork (secours pour →),
  /// regroupées par graisse : Regular (défaut) et Bold (700).
  Map<String, List<String>> embeddedFonts() {
    final katex = '${packageRoot('flutter_math_fork')}/lib/katex_fonts/fonts';
    final byWeight = <String, List<String>>{
      'regular': ['$katex/KaTeX_Main-Regular.ttf'],
      'bold': ['$katex/KaTeX_Main-Bold.ttf'],
    };
    final lines = File('pubspec.yaml').readAsLinesSync();
    for (var i = 0; i < lines.length; i++) {
      final asset = RegExp(r'^\s+- asset: (\S+\.(ttf|otf))$').firstMatch(
        lines[i],
      );
      if (asset == null) continue;
      final next = i + 1 < lines.length ? lines[i + 1] : '';
      final weight = next.contains('weight: 700') ? 'bold' : 'regular';
      byWeight[weight]!.add(asset[1]!);
    }
    return byWeight;
  }

  /// Toutes les chaînes d'un document JSON (valeurs, clés exclues).
  Iterable<String> strings(Object? json) sync* {
    switch (json) {
      case final String s:
        yield s;
      case final List<Object?> l:
        for (final v in l) {
          yield* strings(v);
        }
      case final Map<String, Object?> m:
        for (final v in m.values) {
          yield* strings(v);
        }
    }
  }

  final sources = <String, Iterable<String>>{
    SeedAssets.curriculum: strings(
      jsonDecode(File(SeedAssets.curriculum).readAsStringSync()),
    ),
    SeedAssets.glossary: strings(
      jsonDecode(File(SeedAssets.glossary).readAsStringSync()),
    ),
    for (final lang in ['en', 'fr', 'es'])
      'app_$lang.arb': strings(
        jsonDecode(
          File('lib/core/l10n/arb/app_$lang.arb').readAsStringSync(),
        ),
      ),
  };

  final fonts = embeddedFonts();

  test('polices embarquées déclarées (Regular et Bold) et thème', () {
    expect(fonts['regular'], hasLength(3));
    expect(fonts['bold'], hasLength(3));
    // Le thème utilise exactement ces polices de secours.
    expect(omniFontFallback, [
      'NotoSans',
      'packages/flutter_math_fork/KaTeX_Main',
    ]);
  });

  for (final MapEntry(key: weight, value: paths) in fonts.entries) {
    test('chaque caractère affiché existe en $weight', () {
      final covered = {for (final p in paths) ...fontCodePoints(p)};
      final missing = <int, Set<String>>{};
      for (final MapEntry(key: source, value: texts) in sources.entries) {
        for (final text in texts) {
          for (final rune in text.runes) {
            // Contrôles (retour à la ligne…) : jamais dessinés.
            if (rune < 0x20) continue;
            if (!covered.contains(rune)) {
              missing.putIfAbsent(rune, () => {}).add(source);
            }
          }
        }
      }
      expect(
        missing.entries
            .map(
              (e) => 'U+${e.key.toRadixString(16).toUpperCase()} '
                  '« ${String.fromCharCode(e.key)} » dans '
                  '${e.value.join(', ')}',
            )
            .toList(),
        isEmpty,
        reason: 'caractères absents des polices $weight : $paths',
      );
    });
  }
}
