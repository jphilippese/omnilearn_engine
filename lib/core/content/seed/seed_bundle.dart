import 'dart:convert';

import '../../../features/dimensional_analysis/domain/da_engine.dart';
import '../../../features/formula_rebuilder/domain/formula.dart';
import '../../../features/fraction_model/domain/fraction.dart';
import '../../../features/fraction_model/domain/fraction_model_task.dart';
import '../../../features/lesson/domain/concept_lesson.dart';
import '../../../features/session/domain/learning_item.dart';
import '../../database/app_database.dart';
import '../../math/exact_expression.dart';
import '../../math/number_entry.dart';
import '../../math/rational.dart';
import '../glossary.dart';
import '../license_policy.dart';
import '../misconception_ids.dart';

/// Erreur de contenu du seed, avec le chemin fautif.
class SeedValidationException implements Exception {
  const SeedValidationException(this.errors);

  final List<String> errors;

  @override
  String toString() =>
      'SeedValidationException (${errors.length}) :\n${errors.join('\n')}';
}

/// Contenu pédagogique initial (`assets/seed/*.json`), décodé en lignes
/// Drift et entièrement validé : licences, traductions EN + FR, glossaire,
/// erreurs types, graphe de prérequis, parcours dédiés et cohérence des
/// réponses avec les moteurs des gabarits.
///
/// Concepts réservés à un parcours (`"exclusiveTrack": "ASVAB"`, Sprint A) :
/// leurs items, leur leçon et les erreurs types qui y renvoient peuvent
/// n'exister qu'en anglais ; leur nom reste exigé en EN et FR.
class SeedBundle {
  SeedBundle._({
    required this.version,
    required this.concepts,
    required this.trackConcepts,
    required this.lessons,
    required this.dependencies,
    required this.misconceptions,
    required this.glossary,
    required this.items,
    required this.itemReviewers,
    required this.steps,
  });

  /// Décode et valide ; lève [SeedValidationException] au moindre défaut.
  factory SeedBundle.parse({
    required String curriculumJson,
    required String glossaryJson,
  }) {
    final errors = <String>[];
    final curriculum = _object(jsonDecode(curriculumJson), 'curriculum');
    final glossaryDoc = _object(jsonDecode(glossaryJson), 'glossary');

    // --- Glossaire ---------------------------------------------------------
    final glossary = <GlossaryTermRow>[];
    for (final (i, raw) in _list(glossaryDoc['terms'], 'terms').indexed) {
      final path = 'glossary.terms[$i]';
      try {
        final term = _object(raw, path);
        final id = _string(term['id'], '$path.id');
        final translations = GlossaryTranslations.decode(
          jsonEncode(term['translations']),
        );
        glossary.add(
          GlossaryTermRow(
            termId: id,
            category: _string(term['category'], '$path.category'),
            translationsJson: translations.encode(),
          ),
        );
      } on FormatException catch (e) {
        errors.add('$path : ${e.message}');
      }
    }
    final glossaryIds = {for (final g in glossary) g.termId};
    if (glossaryIds.length != glossary.length) {
      errors.add('glossary : identifiants dupliqués');
    }

    // --- Concepts et prérequis ------------------------------------------
    final concepts = <ConceptRow>[];
    final lessons = <ConceptLesson>[];
    final dependencies = <ConceptDependencyRow>[];
    final orderOf = <String, int>{};
    final exclusive = <String, LearningTrack>{};
    final rawConcepts = _list(curriculum['concepts'], 'concepts');
    for (final (i, raw) in rawConcepts.indexed) {
      final path = 'concepts[$i]';
      try {
        final c = _object(raw, path);
        final id = _string(c['id'], '$path.id');
        final order = c['order'];
        if (order is! int) throw const FormatException('"order" entier requis');
        final band = _string(c['gradeBand'], '$path.gradeBand');
        AgeBand.converter.fromSql(band);
        if (orderOf.containsKey(id)) throw FormatException('$id dupliqué');
        if (orderOf.containsValue(order)) {
          throw FormatException('ordre $order dupliqué');
        }
        orderOf[id] = order;
        final track = c['exclusiveTrack'] == null
            ? null
            : LearningTrack.converter
                .fromSql(_string(c['exclusiveTrack'], '$path.exclusiveTrack'));
        if (track == LearningTrack.core) {
          throw const FormatException('"exclusiveTrack" : CORE interdit');
        }
        if (track != null) exclusive[id] = track;
        // Micro-leçon facultative (T5.1), validée entièrement.
        final lesson = c['lesson'] == null
            ? null
            : ConceptLesson.fromSeed(id, c['lesson'], '$path.lesson');
        if (lesson != null) {
          if (track == null && lesson.texts.any((t) => !t.has(AppLocale.fr))) {
            throw FormatException('$path.lesson : traduction "fr" manquante');
          }
          lessons.add(lesson);
        }
        concepts.add(
          ConceptRow(
            conceptId: id,
            sequenceOrder: order,
            gradeBand: band,
            nameI18nJson: jsonEncode(_i18n(c['name'], '$path.name')),
            keyIdeaI18nJson:
                lesson == null ? null : jsonEncode(lesson.keyIdea.toJson()),
            workedExampleI18nJson: lesson == null
                ? null
                : jsonEncode(lesson.workedExample.toJson()),
            commonPitfallI18nJson:
                lesson == null ? null : jsonEncode(lesson.pitfall.toJson()),
            lessonReviewStatus: lesson?.reviewStatus ?? ReviewStatus.draft,
            exclusiveTrack: track,
          ),
        );
      } on FormatException catch (e) {
        errors.add('$path : ${e.message}');
      } on ArgumentError catch (e) {
        errors.add('$path : ${e.message}');
      }
    }
    for (final (i, raw) in rawConcepts.indexed) {
      if (raw is! Map) continue;
      final id = raw['id'];
      final prereqs = raw['prerequisites'];
      if (id is! String || prereqs is! List) continue;
      for (final p in prereqs) {
        // Un prérequis doit précéder le concept sur le fil : le graphe est
        // alors acyclique par construction.
        if (p is! String || !orderOf.containsKey(p)) {
          errors.add('concepts[$i] : prérequis inconnu $p');
        } else if (orderOf[p]! >= (orderOf[id] ?? 0)) {
          errors.add('concepts[$i] : prérequis $p placé après $id sur le fil');
        } else {
          dependencies.add(
            ConceptDependencyRow(conceptId: id, prerequisiteConceptId: p),
          );
        }
      }
    }

    // --- Parcours dédiés (Sprint A) ---------------------------------------
    final trackConcepts = <TrackConceptRow>[];
    final rawTracks = curriculum['tracks'] ?? const <Object?>[];
    final tracksSeen = <LearningTrack>{};
    for (final (i, raw) in _list(rawTracks, 'tracks').indexed) {
      final path = 'tracks[$i]';
      try {
        final t = _object(raw, path);
        final track =
            LearningTrack.converter.fromSql(_string(t['id'], '$path.id'));
        if (track == LearningTrack.core) {
          throw const FormatException(
              'le fil principal n\'est pas un parcours');
        }
        if (!tracksSeen.add(track)) {
          throw FormatException('parcours ${track.code} dupliqué');
        }
        final ids = <String>{};
        for (final (j, c) in _list(t['concepts'], '$path.concepts').indexed) {
          if (c is! String || !orderOf.containsKey(c)) {
            throw FormatException('concept inconnu $c');
          }
          if (!ids.add(c)) throw FormatException('concept $c dupliqué');
          if (exclusive[c] case final other? when other != track) {
            throw FormatException('$c est réservé au parcours ${other.code}');
          }
          trackConcepts.add(
            TrackConceptRow(trackId: track, conceptId: c, sequenceOrder: j),
          );
        }
      } on FormatException catch (e) {
        errors.add('$path : ${e.message}');
      } on ArgumentError catch (e) {
        errors.add('$path : ${e.message}');
      }
    }
    for (final MapEntry(key: id, value: track) in exclusive.entries) {
      if (!trackConcepts.any((r) => r.conceptId == id && r.trackId == track)) {
        errors
            .add('concept $id réservé à ${track.code} mais absent du parcours');
      }
    }

    // --- Erreurs types ----------------------------------------------------
    final misconceptions = <MisconceptionRow>[];
    for (final (i, raw)
        in _list(curriculum['misconceptions'], 'misconceptions').indexed) {
      final path = 'misconceptions[$i]';
      try {
        final m = _object(raw, path);
        final id = _string(m['id'], '$path.id');
        if (!MisconceptionIds.all.contains(id)) {
          throw FormatException('identifiant inconnu du moteur : $id');
        }
        final remediation = m['remediationConcept'];
        if (remediation != null && !orderOf.containsKey(remediation)) {
          throw FormatException('concept de remédiation inconnu $remediation');
        }
        // Erreur type propre à un parcours anglais : `fr` facultatif.
        final french = !exclusive.containsKey(remediation);
        final hints = _object(m['learnerHints'], '$path.learnerHints');
        for (final code in french ? const ['en', 'fr'] : const ['en']) {
          final levels = hints[code];
          if (levels is! List ||
              levels.length != 3 ||
              levels.any((h) => h is! String || h.trim().isEmpty)) {
            throw FormatException('3 indices gradués requis en "$code"');
          }
        }
        misconceptions.add(
          MisconceptionRow(
            misconceptionId: id,
            descriptionI18nJson: jsonEncode(
              _i18n(m['description'], '$path.description', french: french),
            ),
            learnerHintI18nJson: jsonEncode(hints),
            tutorQuestionI18nJson: jsonEncode(
              _i18n(m['tutorQuestion'], '$path.tutorQuestion', french: french),
            ),
            remediationConceptId: remediation as String?,
          ),
        );
      } on FormatException catch (e) {
        errors.add('$path : ${e.message}');
      }
    }
    final misconceptionIds = {
      for (final m in misconceptions) m.misconceptionId
    };

    // --- Items et étapes --------------------------------------------------
    final items = <ItemRow>[];
    final itemReviewers = <String, String>{};
    final steps = <ItemStepRow>[];
    final itemIds = <String>{};
    for (final (i, raw) in _list(curriculum['items'], 'items').indexed) {
      final path = 'items[$i]';
      try {
        final it = _object(raw, path);
        final id = _string(it['id'], '$path.id');
        if (!itemIds.add(id)) throw FormatException('$id dupliqué');
        final concept = _string(it['concept'], '$path.concept');
        if (!orderOf.containsKey(concept)) {
          throw FormatException('concept inconnu $concept');
        }
        final license = LicensePolicy.parse(_string(it['license'], 'license'));
        final glossaryRefs = _list(it['glossary'], '$path.glossary');
        for (final g in glossaryRefs) {
          if (g is! String || !glossaryIds.contains(g)) {
            throw FormatException('terme de glossaire inconnu $g');
          }
        }
        final row = ItemRow(
          itemId: id,
          conceptId: concept,
          template: ItemTemplate.converter
              .fromSql(_string(it['template'], '$path.template')),
          itemPurpose: ItemPurpose.converter
              .fromSql(_string(it['purpose'], '$path.purpose')),
          promptI18nJson: jsonEncode(
            _i18n(
              it['prompt'],
              '$path.prompt',
              french: !exclusive.containsKey(concept),
            ),
          ),
          glossaryIdsJson: jsonEncode(glossaryRefs),
          paramsJson: jsonEncode(_object(it['params'], '$path.params')),
          answerJson: jsonEncode(_object(it['answer'], '$path.answer')),
          licenseType: license,
          sourceReference: _string(it['source'], '$path.source'),
          reviewStatus: ReviewStatus.converter
              .fromSql(_string(it['reviewStatus'], '$path.reviewStatus')),
        );
        // Statut relu ⇔ relecteur et date enregistrés (TP.1).
        final reviewer = it['reviewer'];
        final hasReviewer = reviewer is String && reviewer.trim().isNotEmpty;
        if (reviewer != null && !hasReviewer) {
          throw const FormatException('"reviewer" : texte requis');
        }
        if (row.reviewStatus.isChecked != hasReviewer) {
          throw const FormatException(
            'un statut relu exige "reviewer", et inversement',
          );
        }
        final itemSteps = <ItemStepRow>[];
        for (final (s, rawStep) in _list(it['steps'], '$path.steps').indexed) {
          final st = _object(rawStep, '$path.steps[$s]');
          final mcs = _list(st['misconceptions'] ?? const [], 'misconceptions');
          for (final mc in mcs) {
            if (!misconceptionIds.contains(mc)) {
              throw FormatException('erreur type non déclarée $mc');
            }
          }
          itemSteps.add(
            ItemStepRow(
              itemId: id,
              stepIndex: s,
              stepId: _string(st['id'], '$path.steps[$s].id'),
              expectedBlocksJson: jsonEncode(
                _object(st['blocks'], '$path.steps[$s].blocks'),
              ),
              hintsI18nJson:
                  jsonEncode(st['hints'] ?? const <String, Object>{}),
              misconceptionIdsJson: jsonEncode(mcs),
            ),
          );
        }
        // Décodage par les moteurs : rejette toute consigne incohérente.
        final item = LearningItem.fromRows(row, itemSteps);
        _checkAnswer(item, _object(it['answer'], '$path.answer'));
        _checkTemplateRules(item, misconceptionIds);
        items.add(row);
        if (hasReviewer) itemReviewers[id] = reviewer;
        steps.addAll(itemSteps);
      } on BlockedLicenseException catch (e) {
        errors.add('$path : licence ${e.licenseCode} refusée (${e.reason})');
      } on FormatException catch (e) {
        errors.add('$path : ${e.message}');
      } on ArgumentError catch (e) {
        errors.add('$path : ${e.message}');
      }
    }

    if (errors.isNotEmpty) throw SeedValidationException(errors);
    final version = curriculum['version'];
    return SeedBundle._(
      version: version is int ? version : 0,
      concepts: concepts,
      trackConcepts: trackConcepts,
      lessons: lessons,
      dependencies: dependencies,
      misconceptions: misconceptions,
      glossary: glossary,
      items: items,
      itemReviewers: itemReviewers,
      steps: steps,
    );
  }

  final int version;
  final List<ConceptRow> concepts;

  /// Concepts des parcours dédiés, dans l'ordre de chaque parcours.
  final List<TrackConceptRow> trackConcepts;

  /// Micro-leçons décodées (une au plus par concept, T5.1).
  final List<ConceptLesson> lessons;
  final List<ConceptDependencyRow> dependencies;
  final List<MisconceptionRow> misconceptions;
  final List<GlossaryTermRow> glossary;
  final List<ItemRow> items;

  /// Relecteur et date des items relus (`items[].reviewer` du seed).
  final Map<String, String> itemReviewers;
  final List<ItemStepRow> steps;

  /// La réponse déclarée doit être celle que calcule le moteur.
  static void _checkAnswer(LearningItem item, Map<String, Object?> answer) {
    switch (item.task) {
      case FractionModelItemTask(:final task):
        final text = _string(answer['fraction'], 'answer.fraction');
        final parts = text.split('/');
        final declared = parts.length == 2
            ? Fraction(int.parse(parts[0]), int.parse(parts[1]))
            : throw FormatException('answer.fraction invalide : $text');
        if (!declared.isEquivalentTo(task.expected)) {
          throw FormatException('réponse $declared ≠ ${task.expected}');
        }
        if (task case EquivalentTask(targetDenominator: final int den)
            when declared.denominator != den) {
          throw FormatException('réponse $declared : $den parts attendues');
        }
      case StepSolverItemTask(:final task):
        final declared = Rational.parse(_string(answer['value'], 'value'));
        if (declared != task.solution) {
          throw FormatException('réponse $declared ≠ ${task.solution}');
        }
        final relation = answer['relation'] ?? '=';
        if (relation != task.solutionRelation.code) {
          throw FormatException(
            'réponse : sens $relation ≠ ${task.solutionRelation.code}',
          );
        }
      case NumericItemTask(:final task):
        final text = _string(answer['value'], 'answer.value');
        final declared = ExactExpression.evaluate(text);
        if (declared != task.answer) {
          throw FormatException('réponse $text = $declared ≠ ${task.answer} '
              '(recalculée depuis params.compute)');
        }
      case FormulaItemTask(:final task):
        final target = _string(answer['target'], 'answer.target');
        final declared = FormulaExpression.fromJson(answer);
        if (target != task.target ||
            !sameMonomial(declared.monomial, task.expected.monomial)) {
          throw FormatException(
            'réponse $target = ${declared.toPlain()} ≠ ${task.expectedPlain}',
          );
        }
      case BalanceItemTask(:final task):
        final declared = _list(answer['coefficients'], 'answer.coefficients');
        if (declared.length != task.solution.length ||
            [
              for (var i = 0; i < declared.length; i++)
                declared[i] == task.solution[i]
            ].contains(false)) {
          throw FormatException(
            'réponse $declared ≠ ${task.solution} (${task.plainSpecies()})',
          );
        }
      case DimensionalAnalysisItemTask(:final task):
        final value = _string(answer['value'], 'answer.value');
        final expected = DaEngine.checkContent(task).value;
        final verdict = DaEngine.evaluateValue(
          task,
          expected,
          NumberEntry.parseCanonical(value),
        );
        if (verdict != DaFeedback.correct) {
          throw FormatException('réponse $value refusée par le moteur '
              '(${verdict.name}, attendu ≈ ${expected.toDouble()})');
        }
    }
  }

  /// Règles propres aux gabarits du Sprint A.
  static void _checkTemplateRules(LearningItem item, Set<String> declared) {
    final task = item.task;
    if (item.purpose == ItemPurpose.mockTest &&
        (task is! NumericItemTask || !task.task.supportsChoices)) {
      throw const FormatException(
        'MOCK_TEST : NUMERIC_RESPONSE à une question et 3 distracteurs requis',
      );
    }
    final emitted = switch (task) {
      NumericItemTask(:final task) => task.misconceptionIds,
      StepSolverItemTask(:final task)
          when task.steps.any((s) => s.operation.flipsInequality) &&
              task.isInequality =>
        {MisconceptionIds.inequalityNoFlip},
      _ => const <String>{},
    };
    for (final id in emitted) {
      if (!declared.contains(id)) {
        throw FormatException('erreur type non déclarée $id');
      }
    }
  }

  static Map<String, Object?> _object(Object? raw, String path) {
    if (raw is! Map) throw FormatException('$path : objet attendu');
    return raw.cast<String, Object?>();
  }

  static List<Object?> _list(Object? raw, String path) {
    if (raw is! List) throw FormatException('$path : liste attendue');
    return raw;
  }

  static String _string(Object? raw, String path) {
    if (raw is! String || raw.trim().isEmpty) {
      throw FormatException('$path : texte requis');
    }
    return raw;
  }

  /// Texte i18n : `en` et `fr` obligatoires (Must), `es` optionnel ; `fr`
  /// facultatif si [french] vaut `false` (concept réservé, anglais seul).
  static Map<String, String> _i18n(
    Object? raw,
    String path, {
    bool french = true,
  }) {
    final map = _object(raw, path);
    final out = <String, String>{};
    for (final MapEntry(:key, :value) in map.entries) {
      if (!const ['en', 'fr', 'es'].contains(key)) {
        throw FormatException('$path : langue inconnue "$key"');
      }
      out[key] = _string(value, '$path.$key');
    }
    for (final code in french ? const ['en', 'fr'] : const ['en']) {
      if (!out.containsKey(code)) {
        throw FormatException('$path : traduction "$code" manquante');
      }
    }
    return out;
  }
}
