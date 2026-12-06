import 'dart:convert';
import 'dart:io';

import 'package:flutter_test/flutter_test.dart';
import 'package:omnilearn_engine/core/content/seed/seed_importer.dart';

/// T4.5 — l'espagnol doit être complet pour pouvoir être activé
/// (`OMNI_ENABLE_ES`) : ce test échoue à la moindre clé d'interface,
/// consigne, indice, question tuteur, nom ou terme manquant en `es`.
void main() {
  Map<String, Object?> json(String path) =>
      jsonDecode(File(path).readAsStringSync()) as Map<String, Object?>;

  test('interface : toutes les clés EN existent en ES, mêmes paramètres', () {
    final en = json('lib/core/l10n/arb/app_en.arb');
    final es = json('lib/core/l10n/arb/app_es.arb');
    final missing = <String>[];
    for (final entry in en.entries) {
      if (entry.key.startsWith('@')) continue;
      final value = es[entry.key];
      if (value is! String || value.trim().isEmpty) {
        missing.add(entry.key);
      } else {
        // Paramètres déclarés dans les métadonnées `@clé` du fichier EN.
        final meta = en['@${entry.key}'];
        final names = meta is Map && meta['placeholders'] is Map
            ? (meta['placeholders'] as Map).keys.cast<String>()
            : const <String>[];
        for (final name in names) {
          if (!value.contains('{$name')) {
            missing.add('${entry.key} (paramètre $name)');
          }
        }
      }
    }
    expect(missing, isEmpty, reason: missing.join(', '));
  });

  test('contenu : consignes, indices, erreurs types, noms et glossaire en ES',
      () {
    final curriculum = json(SeedAssets.curriculum);
    final glossary = json(SeedAssets.glossary);
    final missing = <String>[];

    void text(Object? i18n, String where) {
      if (i18n is! Map ||
          i18n['es'] is! String ||
          (i18n['es'] as String).trim().isEmpty) {
        missing.add(where);
      }
    }

    void list(Object? i18n, String where) {
      if (i18n is! Map) return;
      final en = i18n['en'];
      final es = i18n['es'];
      if (en is List && (es is! List || es.length != en.length)) {
        missing.add(where);
      }
    }

    for (final c
        in (curriculum['concepts']! as List).cast<Map<String, Object?>>()) {
      text(c['name'], 'concept ${c['id']}');
    }
    for (final m in (curriculum['misconceptions']! as List)
        .cast<Map<String, Object?>>()) {
      text(m['description'], '${m['id']}.description');
      text(m['tutorQuestion'], '${m['id']}.tutorQuestion');
      list(m['learnerHints'], '${m['id']}.learnerHints');
      if ((m['learnerHints'] as Map<String, Object?>?)?['es'] == null) {
        missing.add('${m['id']}.learnerHints');
      }
    }
    for (final item
        in (curriculum['items']! as List).cast<Map<String, Object?>>()) {
      final id = item['id'];
      text(item['prompt'], '$id.prompt');
      for (final step
          in (item['steps']! as List).cast<Map<String, Object?>>()) {
        list(step['hints'], '$id.${step['id']}.hints');
      }
      final params = item['params'] as Map<String, Object?>;
      for (final v in (params['variables'] as List? ?? const [])
          .cast<Map<String, Object?>>()) {
        text(v['name'], '$id.variable ${v['symbol']}');
      }
    }
    for (final t in (glossary['terms']! as List).cast<Map<String, Object?>>()) {
      final es = (t['translations'] as Map<String, Object?>)['es'];
      if (es is! Map ||
          (es['title'] as String? ?? '').isEmpty ||
          (es['def'] as String? ?? '').isEmpty) {
        missing.add('glossaire ${t['id']}');
      }
    }
    expect(missing, isEmpty, reason: missing.join('\n'));
  });
}
