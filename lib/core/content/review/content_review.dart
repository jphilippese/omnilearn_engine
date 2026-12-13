import 'dart:convert';

import '../content_policy.dart';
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
    int count(ReviewStatus status) =>
        items.where((i) => i.reviewStatus == status).length;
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
    int lessonCountOf(ReviewStatus status) => concepts
        .where((c) => lessons[c.conceptId]?.reviewStatus == status)
        .length;

    final b = StringBuffer()
      ..writeln('# Rapport de relecture du contenu OmniLearn')
      ..writeln()
      ..writeln('- Version du seed : ${seed.version}')
      ..writeln('- Concepts : ${concepts.length} · items : ${items.length} '
          '(${_counts(count)})')
      ..writeln('- Glossaire : ${seed.glossary.length} termes, relus '
          'EN ${glossaryReviewed[AppLocale.en]} · '
          'FR ${glossaryReviewed[AppLocale.fr]} · '
          'ES ${glossaryReviewed[AppLocale.es]}')
      ..writeln('- Micro-leçons : $lessonCount / ${concepts.length} '
          '(${_counts(lessonCountOf)})')
      ..writeln()
      ..writeln('Statuts : brouillon (non relu, jamais servi en release) → '
          'vérifié par le fondateur → relu par un enseignant (nom et accord). '
          'Pour chaque item, vérifier la consigne dans chaque langue, la '
          'réponse attendue et les erreurs types, puis cocher. La signature '
          'est lancée par Philippe uniquement : '
          '`dart run tool/review_content.dart sign --level founder …`.')
      ..writeln();

    for (final c in concepts) {
      final name = LearningItem.decodeI18n(c.nameI18nJson);
      b
        ..writeln('## ${c.sequenceOrder} · `${c.conceptId}` — ${name['fr']}')
        ..writeln()
        ..writeln('- EN : ${name['en']} · ES : ${name['es'] ?? '—'}')
        ..writeln('- Tranche : ${c.gradeBand}');
      if (ContentPolicy.scienceConceptIds.contains(c.conceptId)) {
        b.writeln('- **Chimie (TP.4)** : servie en release seulement une '
            'fois relue par un enseignant de sciences (`--level expert`).');
      }
      b.writeln();
      _writeLesson(b, lessons[c.conceptId]);
      for (final row in items.where((i) => i.conceptId == c.conceptId)) {
        final steps = stepsByItem[row.itemId] ?? const [];
        final item = LearningItem.fromRows(row, steps);
        final status = statusLabel(
          row.reviewStatus,
          seed.itemReviewers[row.itemId],
        );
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

  /// Fiches de relecture par concept (TP.5), tirées du même rapport :
  /// nom de fichier → contenu Markdown, plus un `README.md` d'index.
  /// Une fiche ne signe rien : elle donne les cases à cocher et les
  /// commandes que Philippe lance lui-même après relecture.
  static Map<String, String> sheets(SeedBundle seed) {
    final concepts = [...seed.concepts]
      ..sort((a, b) => a.sequenceOrder.compareTo(b.sequenceOrder));
    final lessons = {for (final l in seed.lessons) l.conceptId: l};
    final files = <String, String>{};
    final index = StringBuffer()
      ..writeln('# Fiches de relecture par concept (TP.5)')
      ..writeln()
      ..writeln('Générées par `dart run tool/review_content.dart sheets` '
          'depuis le contenu du rapport `docs/review/RAPPORT_RELECTURE.md`. '
          'Une fiche par concept : relecture par Philippe '
          '(`founder_checked`), puis par un enseignant (`expert_reviewed`, '
          'avec son nom et son accord). **Les fiches ne signent rien** : '
          'seul Philippe lance les commandes de signature, après relecture.')
      ..writeln()
      ..writeln('| Fiche | Tranche | Items (brouillon / fondateur / '
          'enseignant) | Micro-leçon | Relecture exigée en release |')
      ..writeln('|---|---|---|---|---|');
    for (final c in concepts) {
      final id = c.conceptId;
      final name = LearningItem.decodeI18n(c.nameI18nJson)['fr'];
      final file = '${c.sequenceOrder.toString().padLeft(2, '0')}_$id.md';
      final items = seed.items.where((i) => i.conceptId == id).toList();
      int count(ReviewStatus s) =>
          items.where((i) => i.reviewStatus == s).length;
      final lesson = lessons[id];
      final science = ContentPolicy.scienceConceptIds.contains(id);
      final lessonLabel = lesson == null
          ? 'absente'
          : statusLabel(lesson.reviewStatus, lesson.reviewer);
      index.writeln('| [`$id`]($file) — $name | ${c.gradeBand} | '
          '${count(ReviewStatus.draft)} / '
          '${count(ReviewStatus.founderChecked)} / '
          '${count(ReviewStatus.expertReviewed)} | $lessonLabel | '
          '${science ? 'enseignant de sciences (TP.4)' : 'fondateur'} |');

      final report = ContentReview.report(seed, conceptId: id);
      final body = report.substring(report.indexOf('\n## ') + 1);
      String commands(String level, {bool consent = false}) {
        final who = level == 'founder' ? '"Philippe Segoulin"' : '"Nom Prénom"';
        final tail = consent ? ' --consent' : '';
        return [
          '```sh',
          'dart run tool/review_content.dart sign --level $level '
              '--reviewer $who --date AAAA-MM-JJ --concept $id$tail',
          if (lesson != null)
            'dart run tool/review_content.dart sign-lesson --level $level '
                '--reviewer $who --date AAAA-MM-JJ --concept $id$tail',
          '```',
        ].join('\n');
      }

      files[file] = (StringBuffer()
            ..writeln('# Fiche de relecture — ${c.sequenceOrder} · `$id` — '
                '$name')
            ..writeln()
            ..writeln('> Fiche préparée automatiquement (TP.5). Elle ne '
                'signe rien : la signature est lancée par Philippe '
                'uniquement, après relecture.')
            ..writeln()
            ..writeln('- Items : ${items.length} (${_counts(count)})')
            ..writeln('- Micro-leçon : $lessonLabel')
            ..writeln(science
                ? '- **Chimie (TP.4)** : servie en release seulement après '
                    'la relecture d\'un enseignant de sciences (étape 2). '
                    'L\'étape 1 seule ne suffit pas.'
                : '- Servi en release dès l\'étape 1.')
            ..writeln()
            ..writeln('## Étape 1 — Relecture par Philippe '
                '(`founder_checked`)')
            ..writeln()
            ..writeln('- [ ] Consignes relues en EN et en FR (ES si présent)')
            ..writeln('- [ ] Réponses attendues recalculées à la main')
            ..writeln('- [ ] Erreurs types plausibles et bien rattachées')
            ..writeln('- [ ] Micro-leçon : idée clé, exemple résolu, piège')
            ..writeln('- [ ] Niveau adapté à la tranche ${c.gradeBand}')
            ..writeln('- Corrections à faire : ')
            ..writeln('- Relu par : ____________ le : ____________')
            ..writeln()
            ..writeln('Puis, par Philippe uniquement :')
            ..writeln()
            ..writeln(commands('founder'))
            ..writeln()
            ..writeln('## Étape 2 — Relecture par un enseignant '
                '(`expert_reviewed`)')
            ..writeln()
            ..writeln('- Nom : ____________ · Matière : ____________')
            ..writeln('- [ ] Accepte que son nom apparaisse comme '
                'relecteur (obligatoire : `--consent`)')
            ..writeln('- [ ] Contenu exact et conforme au programme')
            ..writeln('- [ ] Vocabulaire et notations d\'usage en classe')
            ..writeln('- [ ] Erreurs types réalistes')
            ..writeln('- Remarques : ')
            ..writeln('- Date : ____________')
            ..writeln()
            ..writeln('Puis, par Philippe uniquement, avec l\'accord '
                'écrit de l\'enseignant :')
            ..writeln()
            ..writeln(commands('expert', consent: true))
            ..writeln()
            ..writeln('## Contenu à relire')
            ..writeln()
            // Titres du rapport abaissés d'un niveau sous « Contenu ».
            ..write(
              body.replaceAllMapped(
                RegExp(r'^(#+) ', multiLine: true),
                (m) => '#${m[1]} ',
              ),
            ))
          .toString();
    }
    index
      ..writeln()
      ..writeln('Glossaire : relu à part avec `sign-glossary --lang en|fr|es` '
          '(voir le rapport complet).');
    files['README.md'] = index.toString();
    return files;
  }

  /// Libellé d'un statut dans le rapport : `brouillon`, `vérifié par le
  /// fondateur — Nom (date)`, `relu par un enseignant — Nom, …`.
  static String statusLabel(ReviewStatus status, String? reviewer) {
    final who = reviewer == null ? '' : ' — $reviewer';
    return switch (status) {
      ReviewStatus.draft => 'brouillon',
      ReviewStatus.founderChecked => 'vérifié par le fondateur$who',
      ReviewStatus.expertReviewed => 'relu par un enseignant$who',
    };
  }

  static String _counts(int Function(ReviewStatus) count) => [
        'brouillons : ${count(ReviewStatus.draft)}',
        'vérifiés par le fondateur : ${count(ReviewStatus.founderChecked)}',
        'relus par un enseignant : ${count(ReviewStatus.expertReviewed)}',
      ].join(', ');

  static void _writeLesson(StringBuffer b, ConceptLesson? lesson) {
    if (lesson == null) {
      b
        ..writeln('### Micro-leçon : absente')
        ..writeln();
      return;
    }
    final status = statusLabel(lesson.reviewStatus, lesson.reviewer);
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

  /// Libellé du relecteur enregistré dans le contenu : `"Nom (AAAA-MM-JJ)"`,
  /// ou `"Nom, enseignant (AAAA-MM-JJ, accord donné)"` pour un enseignant.
  static String reviewerLabel(
    ReviewStatus level,
    String reviewer,
    DateTime date, {
    bool consent = false,
  }) {
    final name = _checkedReviewer(reviewer);
    switch (level) {
      case ReviewStatus.draft:
        throw const FormatException('Niveau de relecture requis');
      case ReviewStatus.founderChecked:
        return '$name (${_day(date)})';
      case ReviewStatus.expertReviewed:
        if (!consent) {
          throw const FormatException(
            'Relecture enseignant : accord de l\'enseignant requis '
            '(--consent), son nom sera affiché',
          );
        }
        return '$name, enseignant (${_day(date)}, accord donné)';
    }
  }

  /// `true` si un contenu au statut [current] peut monter au niveau [level]
  /// (on ne redescend jamais : un contenu relu par un enseignant le reste).
  static bool _raises(Object? current, ReviewStatus level) {
    final status =
        ReviewStatus.values.where((s) => s.code == current).firstOrNull ??
            ReviewStatus.draft;
    return status.index < level.index;
  }

  /// Fait passer au niveau [level] les micro-leçons des concepts
  /// [conceptIds] (toutes si `null`) : `lesson.reviewStatus` et
  /// `lesson.reviewer`. Les leçons déjà à ce niveau ou au-dessus sont
  /// laissées telles quelles.
  static SigningResult signLessons(
    Map<String, Object?> curriculum, {
    required ReviewStatus level,
    required String reviewer,
    required DateTime date,
    bool consent = false,
    Set<String>? conceptIds,
  }) {
    final label = reviewerLabel(level, reviewer, date, consent: consent);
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
      if (!_raises(lesson['reviewStatus'], level)) {
        already.add(id);
        continue;
      }
      lesson
        ..['reviewStatus'] = level.code
        ..['reviewer'] = label;
      signed.add(id);
    }
    return SigningResult(copy, signed: signed, alreadySigned: already);
  }

  /// Fait passer au niveau [level] les items [itemIds], ceux des concepts
  /// [conceptIds], ou tous si [all] : `reviewStatus` et `reviewer`. Les
  /// items déjà à ce niveau ou au-dessus sont laissés tels quels.
  static SigningResult signItems(
    Map<String, Object?> curriculum, {
    required ReviewStatus level,
    required String reviewer,
    required DateTime date,
    bool consent = false,
    Set<String> itemIds = const {},
    Set<String> conceptIds = const {},
    bool all = false,
  }) {
    final label = reviewerLabel(level, reviewer, date, consent: consent);
    if (!all && itemIds.isEmpty && conceptIds.isEmpty) {
      throw const FormatException(
        'Aucun item désigné (--items, --concept ou --all)',
      );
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
      if (!all &&
          !itemIds.contains(item['id']) &&
          !conceptIds.contains(item['concept'])) {
        continue;
      }
      if (!_raises(item['reviewStatus'], level)) {
        already.add('${item['id']}');
        continue;
      }
      item
        ..['reviewStatus'] = level.code
        ..['reviewer'] = label;
      signed.add('${item['id']}');
    }
    return SigningResult(copy, signed: signed, alreadySigned: already);
  }

  /// Fait passer au niveau [level] la traduction [locale] des termes
  /// [termIds] (tous si `null`). L'espagnol n'est servi qu'une fois relu ;
  /// en release, aucune traduction `draft` n'est servie.
  static SigningResult signGlossary(
    Map<String, Object?> glossary, {
    required ReviewStatus level,
    required String reviewer,
    required DateTime date,
    required AppLocale locale,
    bool consent = false,
    Set<String>? termIds,
  }) {
    final label = reviewerLabel(level, reviewer, date, consent: consent);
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
      if (!_raises(entry['status'], level)) {
        already.add('${term['id']}');
        continue;
      }
      entry
        ..['status'] = level.code
        ..['reviewer'] = label;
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
