import 'dart:convert';

import '../../../features/lesson/domain/concept_lesson.dart';
import '../../../features/session/domain/learning_item.dart';
import '../../../features/tutor/domain/tutor_guide.dart';
import '../../database/app_database.dart';
import '../glossary.dart';
import '../seed/seed_bundle.dart';

/// Circuit de relecture du contenu (T4.3) : rapport lisible pour le
/// relecteur humain, puis signature des items et des termes approuvés.
///
/// Pur Dart (sans Flutter) : utilisé par `tool/review_content.dart` et
/// testé par `flutter test`. Rien n'est signé automatiquement : la
/// signature exige le nom du relecteur et une liste explicite.
abstract final class ContentReview {
  /// Encodage identique à celui des fichiers `assets/seed/*.json`
  /// (indentation d'un espace, caractères non ASCII conservés).
  static String encode(Map<String, Object?> json) =>
      '${const JsonEncoder.withIndent(' ').convert(json)}\n';

  static Map<String, Object?> decode(String text) {
    final json = jsonDecode(text);
    if (json is! Map<String, Object?>) {
      throw const FormatException('Objet JSON attendu');
    }
    return json;
  }

  static String _day(DateTime date) =>
      '${date.year.toString().padLeft(4, '0')}-'
      '${date.month.toString().padLeft(2, '0')}-'
      '${date.day.toString().padLeft(2, '0')}';

  static String _checkedReviewer(String reviewer) {
    final name = reviewer.trim();
    if (name.length < 2) {
      throw const FormatException('Nom du relecteur requis (--reviewer)');
    }
    return name;
  }

  // --- Rapport -----------------------------------------------------------

  /// Rapport Markdown par concept : consignes EN/FR/ES, réponse et étapes
  /// attendues, erreurs types, licence, source et statut. Limité à
  /// [conceptId] si donné.
  static String report(SeedBundle seed, {String? conceptId}) {
    final concepts = [
      for (final c in seed.concepts)
        if (conceptId == null || c.conceptId == conceptId) c,
    ]..sort((a, b) => a.sequenceOrder.compareTo(b.sequenceOrder));
    if (conceptId != null && concepts.isEmpty) {
      throw FormatException('Concept inconnu : $conceptId');
    }
    final misconceptions = {
      for (final m in seed.misconceptions) m.misconceptionId: m,
    };
    final stepsByItem = <String, List<ItemStepRow>>{};
    for (final s in seed.steps) {
      (stepsByItem[s.itemId] ??= []).add(s);
    }
    final items = [
      for (final i in seed.items)
        if (concepts.any((c) => c.conceptId == i.conceptId)) i,
    ];
    final signed =
        items.where((i) => i.reviewStatus == ReviewStatus.signed).length;
    final glossaryReviewed = {
      for (final locale in AppLocale.values)
        locale: seed.glossary
            .where(
              (g) =>
                  GlossaryTranslations.decode(g.translationsJson)
                      .entries[locale]
                      ?.isReviewed ??
                  false,
            )
            .length,
    };

    final lessons = {for (final l in seed.lessons) l.conceptId: l};
    final lessonCount =
        concepts.where((c) => lessons.containsKey(c.conceptId)).length;
    final lessonSigned =
        concepts.where((c) => lessons[c.conceptId]?.isSigned ?? false).length;

    final b = StringBuffer()
      ..writeln('# Rapport de relecture du contenu OmniLearn')
      ..writeln()
      ..writeln('- Version du seed : ${seed.version}')
      ..writeln('- Concepts : ${concepts.length} · items : ${items.length} '
          '(signés : $signed, brouillons : ${items.length - signed})')
      ..writeln('- Glossaire : ${seed.glossary.length} termes, relus '
          'EN ${glossaryReviewed[AppLocale.en]} · '
          'FR ${glossaryReviewed[AppLocale.fr]} · '
          'ES ${glossaryReviewed[AppLocale.es]}')
      ..writeln('- Micro-leçons : $lessonCount / ${concepts.length} '
          '(signées : $lessonSigned, brouillons : '
          '${lessonCount - lessonSigned})')
      ..writeln()
      ..writeln('Pour chaque item, vérifier la consigne dans chaque langue, '
          'la réponse attendue et les erreurs types, puis cocher. Signer '
          'ensuite avec `dart run tool/review_content.dart sign`.')
      ..writeln();

    for (final c in concepts) {
      final name = LearningItem.decodeI18n(c.nameI18nJson);
      b
        ..writeln('## ${c.sequenceOrder} · `${c.conceptId}` — ${name['fr']}')
        ..writeln()
        ..writeln('- EN : ${name['en']} · ES : ${name['es'] ?? '—'}')
        ..writeln('- Tranche : ${c.gradeBand}')
        ..writeln();
      _writeLesson(b, lessons[c.conceptId]);
      for (final row in items.where((i) => i.conceptId == c.conceptId)) {
        final steps = stepsByItem[row.itemId] ?? const [];
        final item = LearningItem.fromRows(row, steps);
        final status =
            row.reviewStatus == ReviewStatus.signed ? 'signé' : 'brouillon';
        b
          ..writeln('### `${row.itemId}` · ${row.itemPurpose.code} · '
              '${row.template.code} · $status')
          ..writeln();
        for (final locale in AppLocale.values) {
          b.writeln('- ${locale.code.toUpperCase()} : '
              '${item.prompt[locale.code] ?? '— (repli anglais)'}');
        }
        final sorted = [...steps]
          ..sort((x, y) => x.stepIndex.compareTo(y.stepIndex));
        final expectation = TutorExpectation.of(item, 0, DecimalSeparator.dot);
        b.writeln('- Réponse attendue : **${expectation.answer}**');
        if (item.task is StepSolverItemTask) {
          for (final (i, s) in sorted.indexed) {
            final step = TutorExpectation.of(item, i, DecimalSeparator.dot);
            b.writeln('  - Étape ${s.stepId} : ${step.currentStep ?? '—'}');
          }
        } else if (expectation.currentStep case final step?) {
          b.writeln('- Démarche : $step');
        }
        final ids = <String>{
          for (final s in sorted)
            for (final id in jsonDecode(s.misconceptionIdsJson) as List) '$id',
        };
        for (final id in ids) {
          final description = misconceptions[id] == null
              ? id
              : () {
                  final d = LearningItem.decodeI18n(
                    misconceptions[id]!.descriptionI18nJson,
                    requireFrench: false,
                  );
                  return d['fr'] ?? d['en'];
                }();
          b.writeln('- Erreur type `$id` : $description');
        }
        b
          ..writeln('- Licence : ${row.licenseType.code} · '
              'source : ${row.sourceReference}')
          ..writeln('- [ ] Approuvé')
          ..writeln();
      }
    }
    return b.toString();
  }

  static void _writeLesson(StringBuffer b, ConceptLesson? lesson) {
    if (lesson == null) {
      b
        ..writeln('### Micro-leçon : absente')
        ..writeln();
      return;
    }
    final status = lesson.isSigned ? 'signée' : 'brouillon';
    void texts(String label, LessonText text) {
      b.writeln('- $label');
      for (final locale in AppLocale.values) {
        b.writeln('  - ${locale.code.toUpperCase()} : '
            '${text.has(locale) ? text.of(locale) : '— (repli anglais)'}');
      }
    }

    b
      ..writeln('### Micro-leçon · $status')
      ..writeln();
    texts('Idée clé', lesson.keyIdea.text);
    texts('Analogie', lesson.keyIdea.analogy);
    texts('Exemple', lesson.workedExample.problem);
    for (final (i, step) in lesson.workedExample.steps.indexed) {
      texts('Étape ${i + 1}${step.tex == null ? '' : ' : `${step.tex}`'}',
          step.text);
    }
    texts(
      'Piège${lesson.pitfall.wrongTex == null ? '' : ' : '
          '~~`${lesson.pitfall.wrongTex}`~~'}',
      lesson.pitfall.mistake,
    );
    texts(
      'Correction${lesson.pitfall.rightTex == null ? '' : ' : '
          '`${lesson.pitfall.rightTex}`'}',
      lesson.pitfall.fix,
    );
    b
      ..writeln('- [ ] Leçon approuvée')
      ..writeln();
  }

  // --- Signature ---------------------------------------------------------

  /// Signe les micro-leçons des concepts [conceptIds] (toutes si `null`) :
  /// `lesson.reviewStatus = signed` et `lesson.reviewer = "Nom (date)"`.
  /// Les leçons déjà signées sont laissées telles quelles.
  static SigningResult signLessons(
    Map<String, Object?> curriculum, {
    required String reviewer,
    required DateTime date,
    Set<String>? conceptIds,
  }) {
    final name = _checkedReviewer(reviewer);
    if (conceptIds != null && conceptIds.isEmpty) {
      throw const FormatException('Aucun concept désigné (--concept ou --all)');
    }
    final copy = decode(jsonEncode(curriculum));
    final concepts = (copy['concepts'] as List).cast<Map<String, Object?>>();
    final byId = {for (final c in concepts) c['id']: c};
    final problems = [
      for (final id in conceptIds ?? const <String>{})
        if (!byId.containsKey(id))
          'inconnu $id'
        else if (byId[id]!['lesson'] == null)
          'sans leçon $id',
    ];
    if (problems.isNotEmpty) {
      throw FormatException('Concepts refusés : ${problems.join(', ')}');
    }
    final signed = <String>[];
    final already = <String>[];
    for (final concept in concepts) {
      final id = '${concept['id']}';
      if (conceptIds != null && !conceptIds.contains(id)) continue;
      final lesson = concept['lesson'];
      if (lesson is! Map<String, Object?>) continue;
      if (lesson['reviewStatus'] == ReviewStatus.signed.code) {
        already.add(id);
        continue;
      }
      lesson
        ..['reviewStatus'] = ReviewStatus.signed.code
        ..['reviewer'] = '$name (${_day(date)})';
      signed.add(id);
    }
    return SigningResult(copy, signed: signed, alreadySigned: already);
  }

  /// Signe les items [itemIds] et tous ceux des concepts [conceptIds] :
  /// `reviewStatus = signed`, et la source garde la trace du relecteur et
  /// de la date. Les items déjà signés sont laissés tels quels.
  static SigningResult signItems(
    Map<String, Object?> curriculum, {
    required String reviewer,
    required DateTime date,
    Set<String> itemIds = const {},
    Set<String> conceptIds = const {},
  }) {
    final name = _checkedReviewer(reviewer);
    if (itemIds.isEmpty && conceptIds.isEmpty) {
      throw const FormatException('Aucun item désigné (--items ou --concept)');
    }
    final copy = decode(jsonEncode(curriculum));
    final items = (copy['items'] as List).cast<Map<String, Object?>>();
    final knownItems = {for (final i in items) i['id']};
    final knownConcepts = {for (final i in items) i['concept']};
    final unknown = [
      for (final id in itemIds)
        if (!knownItems.contains(id)) id,
      for (final id in conceptIds)
        if (!knownConcepts.contains(id)) id,
    ];
    if (unknown.isNotEmpty) {
      throw FormatException('Identifiants inconnus : ${unknown.join(', ')}');
    }
    final signed = <String>[];
    final already = <String>[];
    for (final item in items) {
      if (!itemIds.contains(item['id']) &&
          !conceptIds.contains(item['concept'])) {
        continue;
      }
      if (item['reviewStatus'] == ReviewStatus.signed.code) {
        already.add('${item['id']}');
        continue;
      }
      item['reviewStatus'] = ReviewStatus.signed.code;
      item['source'] = '${item['source']} · relu par $name le ${_day(date)}';
      signed.add('${item['id']}');
    }
    return SigningResult(copy, signed: signed, alreadySigned: already);
  }

  /// Marque la traduction [locale] des termes [termIds] (tous si `null`)
  /// comme relue : `reviewer = "Nom (AAAA-MM-JJ)"`. L'espagnol n'est servi
  /// qu'une fois relu ; sinon l'application se replie sur l'anglais.
  static SigningResult signGlossary(
    Map<String, Object?> glossary, {
    required String reviewer,
    required DateTime date,
    required AppLocale locale,
    Set<String>? termIds,
  }) {
    final name = _checkedReviewer(reviewer);
    final copy = decode(jsonEncode(glossary));
    final terms = (copy['terms'] as List).cast<Map<String, Object?>>();
    final known = {for (final t in terms) t['id']};
    final unknown = [
      for (final id in termIds ?? const <String>{})
        if (!known.contains(id)) id,
    ];
    if (unknown.isNotEmpty) {
      throw FormatException('Termes inconnus : ${unknown.join(', ')}');
    }
    final signed = <String>[];
    final already = <String>[];
    for (final term in terms) {
      if (termIds != null && !termIds.contains(term['id'])) continue;
      final translations = term['translations'] as Map<String, Object?>;
      final entry = translations[locale.code];
      if (entry is! Map<String, Object?>) {
        throw FormatException(
          'Terme ${term['id']} : pas de traduction "${locale.code}"',
        );
      }
      final current = entry['reviewer'];
      if (current is String && current.isNotEmpty) {
        already.add('${term['id']}');
        continue;
      }
      entry['reviewer'] = '$name (${_day(date)})';
      signed.add('${term['id']}');
    }
    return SigningResult(copy, signed: signed, alreadySigned: already);
  }
}

/// Document modifié et bilan de la signature.
class SigningResult {
  SigningResult(
    this.document, {
    required this.signed,
    required this.alreadySigned,
  });

  final Map<String, Object?> document;
  final List<String> signed;
  final List<String> alreadySigned;
}
