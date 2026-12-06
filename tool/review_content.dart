// Circuit de relecture et de signature du contenu (T4.3).
//
//   dart run tool/review_content.dart validate
//   dart run tool/review_content.dart report [--concept ID] [--out FICHIER]
//   dart run tool/review_content.dart sign --reviewer "NOM"
//       (--items ID,ID | --concept ID,ID) [--date AAAA-MM-JJ]
//   dart run tool/review_content.dart sign-glossary --reviewer "NOM"
//       --lang en|fr|es (--terms ID,ID | --all) [--date AAAA-MM-JJ]
//   dart run tool/review_content.dart sign-lesson --reviewer "NOM"
//       (--concept ID,ID | --all) [--date AAAA-MM-JJ]
//
// Le seed est validé (SeedBundle) avant et après chaque signature ; rien
// n'est écrit si la validation échoue. La signature reste un acte humain :
// l'outil n'approuve jamais rien de lui-même.
import 'dart:io';

import 'package:omnilearn_engine/core/content/review/content_review.dart';
import 'package:omnilearn_engine/core/content/seed/seed_bundle.dart';
import 'package:omnilearn_engine/core/database/enums.dart';

const curriculumPath = 'assets/seed/curriculum_v1.json';
const glossaryPath = 'assets/seed/glossary_v1.json';

Never fail(String message) {
  stderr.writeln('Erreur : $message');
  exit(1);
}

Map<String, String> options(List<String> args) {
  final result = <String, String>{};
  for (var i = 0; i < args.length; i++) {
    final a = args[i];
    if (!a.startsWith('--')) fail('argument inattendu : $a');
    final key = a.substring(2);
    if (key == 'all') {
      result[key] = 'true';
    } else if (i + 1 < args.length) {
      result[key] = args[++i];
    } else {
      fail('valeur manquante pour --$key');
    }
  }
  return result;
}

Set<String> ids(String? raw) => {
      for (final id in (raw ?? '').split(','))
        if (id.trim().isNotEmpty) id.trim(),
    };

DateTime date(String? raw) {
  if (raw == null) return DateTime.now();
  final parsed = DateTime.tryParse(raw);
  return parsed ?? fail('date invalide : $raw (AAAA-MM-JJ)');
}

SeedBundle validate(String curriculum, String glossary) {
  try {
    return SeedBundle.parse(curriculumJson: curriculum, glossaryJson: glossary);
  } on Object catch (e) {
    fail('seed invalide :\n$e');
  }
}

void main(List<String> args) {
  if (args.isEmpty) {
    stdout.writeln(
      'Commandes : validate | report | sign | sign-glossary | sign-lesson '
      '(voir l\'en-tête de tool/review_content.dart)',
    );
    exit(64);
  }
  final command = args.first;
  final opts = options(args.skip(1).toList());
  final curriculum = File(curriculumPath).readAsStringSync();
  final glossary = File(glossaryPath).readAsStringSync();
  final seed = validate(curriculum, glossary);

  switch (command) {
    case 'validate':
      stdout.writeln('Seed valide : ${seed.concepts.length} concepts, '
          '${seed.items.length} items, ${seed.glossary.length} termes, '
          '${seed.lessons.length} micro-leçons.');
    case 'report':
      final text = ContentReview.report(seed, conceptId: opts['concept']);
      final out = opts['out'];
      if (out == null) {
        stdout.write(text);
      } else {
        File(out)
          ..createSync(recursive: true)
          ..writeAsStringSync(text);
        stdout.writeln('Rapport écrit : $out');
      }
    case 'sign':
      final result = ContentReview.signItems(
        ContentReview.decode(curriculum),
        reviewer: opts['reviewer'] ?? '',
        date: date(opts['date']),
        itemIds: ids(opts['items']),
        conceptIds: ids(opts['concept']),
      );
      final updated = ContentReview.encode(result.document);
      validate(updated, glossary);
      File(curriculumPath).writeAsStringSync(updated);
      stdout.writeln('Items signés (${result.signed.length}) : '
          '${result.signed.join(', ')}');
      if (result.alreadySigned.isNotEmpty) {
        stdout.writeln('Déjà signés : ${result.alreadySigned.join(', ')}');
      }
    case 'sign-lesson':
      final all = opts['all'] == 'true';
      final concepts = ids(opts['concept']);
      if (!all && concepts.isEmpty) fail('--concept ID,ID ou --all requis');
      final result = ContentReview.signLessons(
        ContentReview.decode(curriculum),
        reviewer: opts['reviewer'] ?? '',
        date: date(opts['date']),
        conceptIds: all ? null : concepts,
      );
      final updated = ContentReview.encode(result.document);
      validate(updated, glossary);
      File(curriculumPath).writeAsStringSync(updated);
      stdout.writeln('Leçons signées (${result.signed.length}) : '
          '${result.signed.join(', ')}');
      if (result.alreadySigned.isNotEmpty) {
        stdout.writeln('Déjà signées : ${result.alreadySigned.join(', ')}');
      }
    case 'sign-glossary':
      final lang =
          AppLocale.values.where((l) => l.code == opts['lang']).firstOrNull ??
              fail('--lang en|fr|es requis');
      final all = opts['all'] == 'true';
      final terms = ids(opts['terms']);
      if (!all && terms.isEmpty) fail('--terms ID,ID ou --all requis');
      final result = ContentReview.signGlossary(
        ContentReview.decode(glossary),
        reviewer: opts['reviewer'] ?? '',
        date: date(opts['date']),
        locale: lang,
        termIds: all ? null : terms,
      );
      final updated = ContentReview.encode(result.document);
      validate(curriculum, updated);
      File(glossaryPath).writeAsStringSync(updated);
      stdout.writeln('Termes relus en ${lang.code} (${result.signed.length}) : '
          '${result.signed.join(', ')}');
    default:
      fail('commande inconnue : $command');
  }
}
