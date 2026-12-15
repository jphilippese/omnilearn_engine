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

  test(
      'contenu : consignes, indices, erreurs types, noms, leçons et glossaire '
      'en ES', () {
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

    // Module ASVAB (Sprint A) : anglais seul, hors activation de l'espagnol.
    final exclusive = {
      for (final c
          in (curriculum['concepts']! as List).cast<Map<String, Object?>>())
        if (c['exclusiveTrack'] != null) c['id'],
    };
    for (final c
        in (curriculum['concepts']! as List).cast<Map<String, Object?>>()) {
      if (exclusive.contains(c['id'])) continue;
      text(c['name'], 'concept ${c['id']}');
      // Micro-leçon (T5.4) : chaque texte lu ou affiché.
      final lesson = c['lesson'] as Map<String, Object?>?;
      if (lesson == null) continue;
      final key = lesson['keyIdea']! as Map<String, Object?>;
      text(key['text'], '${c['id']}.lesson.keyIdea.text');
      text(key['analogy'], '${c['id']}.lesson.keyIdea.analogy');
      final example = lesson['workedExample']! as Map<String, Object?>;
      text(example['problem'], '${c['id']}.lesson.problem');
      for (final (i, step)
          in (example['steps']! as List).cast<Map<String, Object?>>().indexed) {
        text(step['text'], '${c['id']}.lesson.steps[$i]');
      }
      final pitfall = lesson['commonPitfall']! as Map<String, Object?>;
      text(pitfall['mistake'], '${c['id']}.lesson.mistake');
      text(pitfall['fix'], '${c['id']}.lesson.fix');
    }
    for (final m in (curriculum['misconceptions']! as List)
        .cast<Map<String, Object?>>()) {
      if (exclusive.contains(m['remediationConcept'])) continue;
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
      if (exclusive.contains(item['concept']) ||
          item['purpose'] == 'MOCK_TEST') {
        continue;
      }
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
