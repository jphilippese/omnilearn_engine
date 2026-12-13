// Circuit de relecture et de signature du contenu (T4.3, trois statuts
// depuis TP.1 : draft → founder_checked → expert_reviewed).
//
//   dart run tool/review_content.dart validate
//   dart run tool/review_content.dart report [--concept ID] [--out FICHIER]
//   dart run tool/review_content.dart status   (statuts et contenu servi en release)
//   dart run tool/review_content.dart sheets [--out DOSSIER]   (fiches par concept, TP.5 ; ne signe rien)
//   dart run tool/review_content.dart sign --level founder|expert
//       --reviewer "NOM" --date AAAA-MM-JJ [--consent]
//       (--items ID,ID | --concept ID,ID | --all)
//   dart run tool/review_content.dart sign-glossary --level founder|expert
//       --reviewer "NOM" --date AAAA-MM-JJ [--consent]
//       --lang en|fr|es (--terms ID,ID | --all)
//   dart run tool/review_content.dart sign-lesson --level founder|expert
//       --reviewer "NOM" --date AAAA-MM-JJ [--consent] (--concept ID,ID | --all)
//
// `--level founder` : relu par Philippe. `--level expert` : relu par un
// enseignant ; `--consent` atteste qu'il accepte que son nom soit affiché.
// Relecteur et date sont obligatoires. Le seed est validé (SeedBundle) avant
// et après chaque signature ; rien n'est écrit si la validation échoue.
//
// La signature reste un acte humain : seul Philippe lance les commandes
// sign, sign-glossary et sign-lesson (jamais Claude Code, voir CLAUDE.md).
import 'dart:io';

import 'package:omnilearn_engine/core/content/content_policy.dart';
import 'package:omnilearn_engine/core/content/glossary.dart';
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
    if (key == 'all' || key == 'consent') {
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
  if (raw == null) fail('--date AAAA-MM-JJ requise');
  final parsed = DateTime.tryParse(raw);
  return parsed ?? fail('date invalide : $raw (AAAA-MM-JJ)');
}

ReviewStatus level(String? raw) => switch (raw) {
      'founder' => ReviewStatus.founderChecked,
      'expert' => ReviewStatus.expertReviewed,
      _ => fail('--level founder|expert requis'),
    };

/// Applique une signature ; une erreur de saisie s'affiche sans pile.
SigningResult attempt(SigningResult Function() sign) {
  try {
    return sign();
  } on FormatException catch (e) {
    fail(e.message);
  }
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
      'Commandes : validate | status | report | sheets | sign | sign-glossary | '
      'sign-lesson '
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
    case 'status':
      // Statuts de relecture et ce qu'un APK release servira (TP.6).
      // Code de sortie 2 si la release ne servirait aucun item.
      int served(String conceptId, ReviewStatus status) =>
          ContentPolicy.isServable(conceptId, status, allowDraft: false)
              ? 1
              : 0;
      int countItems(ReviewStatus s) =>
          seed.items.where((i) => i.reviewStatus == s).length;
      int countLessons(ReviewStatus s) =>
          seed.lessons.where((l) => l.reviewStatus == s).length;
      final items = seed.items
          .map((i) => served(i.conceptId, i.reviewStatus))
          .fold(0, (a, b) => a + b);
      final lessons = seed.lessons
          .map((l) => served(l.conceptId, l.reviewStatus))
          .fold(0, (a, b) => a + b);
      final glossaryEnFr = seed.glossary.where((g) {
        final t = GlossaryTranslations.decode(g.translationsJson);
        return t.entries[AppLocale.en]!.isReviewed ||
            t.entries[AppLocale.fr]!.isReviewed;
      }).length;
      String line(int Function(ReviewStatus) c) =>
          'brouillon ${c(ReviewStatus.draft)} · fondateur '
          '${c(ReviewStatus.founderChecked)} · enseignant '
          '${c(ReviewStatus.expertReviewed)}';
      stdout
        ..writeln('Items ${seed.items.length} : ${line(countItems)}')
        ..writeln('Micro-leçons ${seed.lessons.length} : '
            '${line(countLessons)}')
        ..writeln('Servis en release : $items item(s), $lessons '
            'micro-leçon(s), $glossaryEnFr terme(s) du glossaire relu(s) '
            '(chimie : enseignant de sciences requis, TP.4)');
      if (items == 0) exit(2);
    case 'sheets':
      // Fiches de relecture par concept (TP.5) : ne signent rien.
      final dir = Directory(opts['out'] ?? 'docs/review/fiches')
        ..createSync(recursive: true);
      for (final old in dir.listSync().whereType<File>()) {
        if (old.path.endsWith('.md')) old.deleteSync();
      }
      final sheets = ContentReview.sheets(seed);
      for (final MapEntry(key: name, value: text) in sheets.entries) {
        File('${dir.path}/$name').writeAsStringSync(text);
      }
      stdout.writeln('Fiches écrites : ${sheets.length - 1} concepts '
          '+ index dans ${dir.path}');
    case 'sign':
      final result = attempt(
        () => ContentReview.signItems(
          ContentReview.decode(curriculum),
          level: level(opts['level']),
          reviewer: opts['reviewer'] ?? '',
          date: date(opts['date']),
          consent: opts['consent'] == 'true',
          itemIds: ids(opts['items']),
          conceptIds: ids(opts['concept']),
          all: opts['all'] == 'true',
        ),
      );
      final updated = ContentReview.encode(result.document);
      validate(updated, glossary);
      File(curriculumPath).writeAsStringSync(updated);
      stdout.writeln('Items relus (${result.signed.length}) : '
          '${result.signed.join(', ')}');
      if (result.alreadySigned.isNotEmpty) {
        stdout.writeln('Déjà à ce niveau : ${result.alreadySigned.join(', ')}');
      }
    case 'sign-lesson':
      final all = opts['all'] == 'true';
      final concepts = ids(opts['concept']);
      if (!all && concepts.isEmpty) fail('--concept ID,ID ou --all requis');
      final result = attempt(
        () => ContentReview.signLessons(
          ContentReview.decode(curriculum),
          level: level(opts['level']),
          reviewer: opts['reviewer'] ?? '',
          date: date(opts['date']),
          consent: opts['consent'] == 'true',
          conceptIds: all ? null : concepts,
        ),
      );
      final updated = ContentReview.encode(result.document);
      validate(updated, glossary);
      File(curriculumPath).writeAsStringSync(updated);
      stdout.writeln('Leçons relues (${result.signed.length}) : '
          '${result.signed.join(', ')}');
      if (result.alreadySigned.isNotEmpty) {
        stdout.writeln('Déjà à ce niveau : ${result.alreadySigned.join(', ')}');
      }
    case 'sign-glossary':
      final lang =
          AppLocale.values.where((l) => l.code == opts['lang']).firstOrNull ??
              fail('--lang en|fr|es requis');
      final all = opts['all'] == 'true';
      final terms = ids(opts['terms']);
      if (!all && terms.isEmpty) fail('--terms ID,ID ou --all requis');
      final result = attempt(
        () => ContentReview.signGlossary(
          ContentReview.decode(glossary),
          level: level(opts['level']),
          reviewer: opts['reviewer'] ?? '',
          date: date(opts['date']),
          consent: opts['consent'] == 'true',
          locale: lang,
          termIds: all ? null : terms,
        ),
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
