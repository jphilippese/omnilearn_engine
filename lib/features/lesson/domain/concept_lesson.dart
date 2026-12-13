import 'dart:convert';

import '../../../core/database/app_database.dart';

/// Texte localisé d'une micro-leçon : `en` obligatoire, `fr` exigé par
/// `SeedBundle` pour tout concept du fil principal (Must), `es` optionnel
/// (repli sur l'anglais). Seuls les concepts réservés au parcours ASVAB
/// (anglais) peuvent n'avoir que `en`.
class LessonText {
  LessonText(Map<String, String> values) : values = Map.unmodifiable(values);

  /// Décode `{"en": "...", "fr"?: "...", "es"?: "..."}` ; lève
  /// [FormatException] si une langue est inconnue ou si `en` manque.
  factory LessonText.fromJson(Object? raw, String path) {
    if (raw is! Map) throw FormatException('$path : objet {en, fr} attendu');
    final out = <String, String>{};
    for (final MapEntry(:key, :value) in raw.entries) {
      if (!const ['en', 'fr', 'es'].contains(key)) {
        throw FormatException('$path : langue inconnue "$key"');
      }
      if (value is! String || value.trim().isEmpty) {
        throw FormatException('$path.$key : texte requis');
      }
      out[key as String] = value;
    }
    if (!out.containsKey('en')) {
      throw FormatException('$path : traduction "en" manquante');
    }
    return LessonText(out);
  }

  final Map<String, String> values;

  /// Texte dans la langue demandée, repli sur l'anglais.
  String of(AppLocale locale) => values[locale.code] ?? values['en']!;

  bool has(AppLocale locale) => values.containsKey(locale.code);

  Map<String, String> toJson() => values;
}

/// Carte 1 — l'idée clé et une analogie concrète adaptée à l'âge.
class KeyIdea {
  const KeyIdea({required this.text, required this.analogy});

  factory KeyIdea.fromJson(Object? raw, String path) {
    final map = _object(raw, path);
    return KeyIdea(
      text: LessonText.fromJson(map['text'], '$path.text'),
      analogy: LessonText.fromJson(map['analogy'], '$path.analogy'),
    );
  }

  final LessonText text;
  final LessonText analogy;

  Map<String, Object?> toJson() =>
      {'text': text.toJson(), 'analogy': analogy.toJson()};
}

/// Une étape de l'exemple résolu : explication lue à voix haute et formule
/// facultative (TeX, identique dans toutes les langues, écrite avec `.`
/// comme séparateur décimal et localisée à l'affichage).
class WorkedStep {
  const WorkedStep({required this.text, this.tex});

  factory WorkedStep.fromJson(Object? raw, String path) {
    final map = _object(raw, path);
    return WorkedStep(
      text: LessonText.fromJson(map['text'], '$path.text'),
      tex: _optionalTex(map['tex'], '$path.tex'),
    );
  }

  final LessonText text;
  final String? tex;

  Map<String, Object?> toJson() =>
      {'text': text.toJson(), if (tex != null) 'tex': tex};
}

/// Carte 2 — un exemple complet résolu en 3 à 4 étapes progressives.
class WorkedExample {
  WorkedExample({required this.problem, required List<WorkedStep> steps})
      : steps = List.unmodifiable(steps);

  factory WorkedExample.fromJson(Object? raw, String path) {
    final map = _object(raw, path);
    final steps = map['steps'];
    if (steps is! List) throw FormatException('$path.steps : liste attendue');
    if (steps.length < minSteps || steps.length > maxSteps) {
      throw FormatException(
        '$path.steps : $minSteps à $maxSteps étapes attendues '
        '(${steps.length})',
      );
    }
    return WorkedExample(
      problem: LessonText.fromJson(map['problem'], '$path.problem'),
      steps: [
        for (final (i, s) in steps.indexed)
          WorkedStep.fromJson(s, '$path.steps[$i]'),
      ],
    );
  }

  static const minSteps = 3;
  static const maxSteps = 4;

  final LessonText problem;
  final List<WorkedStep> steps;

  Map<String, Object?> toJson() => {
        'problem': problem.toJson(),
        'steps': [for (final s in steps) s.toJson()],
      };
}

/// Carte 3 — le piège classique à éviter avant de pratiquer.
class CommonPitfall {
  const CommonPitfall({
    required this.mistake,
    required this.fix,
    this.wrongTex,
    this.rightTex,
  });

  factory CommonPitfall.fromJson(Object? raw, String path) {
    final map = _object(raw, path);
    return CommonPitfall(
      mistake: LessonText.fromJson(map['mistake'], '$path.mistake'),
      fix: LessonText.fromJson(map['fix'], '$path.fix'),
      wrongTex: _optionalTex(map['wrongTex'], '$path.wrongTex'),
      rightTex: _optionalTex(map['rightTex'], '$path.rightTex'),
    );
  }

  final LessonText mistake;
  final LessonText fix;

  /// Calcul erroné (affiché barré) et calcul correct, en TeX.
  final String? wrongTex;
  final String? rightTex;

  Map<String, Object?> toJson() => {
        'mistake': mistake.toJson(),
        'fix': fix.toJson(),
        if (wrongTex != null) 'wrongTex': wrongTex,
        if (rightTex != null) 'rightTex': rightTex,
      };
}

/// Micro-leçon « Comprendre le concept » (T5.1) : trois cartes
/// progressives, relues et signées indépendamment des items.
class ConceptLesson {
  const ConceptLesson({
    required this.conceptId,
    required this.keyIdea,
    required this.workedExample,
    required this.pitfall,
    required this.reviewStatus,
    this.reviewer,
  });

  /// Décode le bloc `lesson` d'un concept du seed.
  factory ConceptLesson.fromSeed(
    String conceptId,
    Object? raw,
    String path,
  ) {
    final map = _object(raw, path);
    final status = map['reviewStatus'];
    if (status is! String) {
      throw FormatException('$path.reviewStatus : texte requis');
    }
    final reviewer = map['reviewer'];
    if (reviewer != null && (reviewer is! String || reviewer.trim().isEmpty)) {
      throw FormatException('$path.reviewer : texte requis');
    }
    final lesson = ConceptLesson(
      conceptId: conceptId,
      keyIdea: KeyIdea.fromJson(map['keyIdea'], '$path.keyIdea'),
      workedExample:
          WorkedExample.fromJson(map['workedExample'], '$path.workedExample'),
      pitfall: CommonPitfall.fromJson(map['commonPitfall'], '$path.pitfall'),
      reviewStatus: ReviewStatus.converter.fromSql(status),
      reviewer: reviewer as String?,
    );
    if (lesson.reviewStatus.isChecked != (reviewer != null)) {
      throw FormatException(
        '$path : un statut relu exige un relecteur, et inversement',
      );
    }
    return lesson;
  }

  /// Relit les colonnes de `concepts` ; `null` si le concept n'a pas de
  /// leçon.
  static ConceptLesson? fromRow(ConceptRow row) {
    final key = row.keyIdeaI18nJson;
    final example = row.workedExampleI18nJson;
    final pitfall = row.commonPitfallI18nJson;
    if (key == null || example == null || pitfall == null) return null;
    final path = 'concepts.${row.conceptId}';
    return ConceptLesson(
      conceptId: row.conceptId,
      keyIdea: KeyIdea.fromJson(jsonDecode(key), '$path.key_idea'),
      workedExample: WorkedExample.fromJson(
        jsonDecode(example),
        '$path.worked_example',
      ),
      pitfall: CommonPitfall.fromJson(
        jsonDecode(pitfall),
        '$path.common_pitfall',
      ),
      reviewStatus: row.lessonReviewStatus,
    );
  }

  final String conceptId;
  final KeyIdea keyIdea;
  final WorkedExample workedExample;
  final CommonPitfall pitfall;
  final ReviewStatus reviewStatus;

  /// Relecteur et date, lus du seed (absent des colonnes de `concepts`).
  final String? reviewer;

  /// Relue par un humain : seule une leçon relue est servie en release.
  bool get isChecked => reviewStatus.isChecked;

  /// Tous les textes de la leçon (pour les contrôles de couverture).
  Iterable<LessonText> get texts sync* {
    yield keyIdea.text;
    yield keyIdea.analogy;
    yield workedExample.problem;
    for (final s in workedExample.steps) {
      yield s.text;
    }
    yield pitfall.mistake;
    yield pitfall.fix;
  }

  /// Toutes les formules TeX de la leçon.
  Iterable<String> get formulas sync* {
    for (final s in workedExample.steps) {
      if (s.tex case final tex?) yield tex;
    }
    if (pitfall.wrongTex case final tex?) yield tex;
    if (pitfall.rightTex case final tex?) yield tex;
  }
}

Map<String, Object?> _object(Object? raw, String path) {
  if (raw is! Map) throw FormatException('$path : objet attendu');
  return raw.cast<String, Object?>();
}

/// TeX facultatif : non vide et accolades équilibrées (l'analyse complète
/// par `flutter_math_fork` est faite par les tests de rendu).
String? _optionalTex(Object? raw, String path) {
  if (raw == null) return null;
  if (raw is! String || raw.trim().isEmpty) {
    throw FormatException('$path : formule TeX non vide attendue');
  }
  var depth = 0;
  for (var i = 0; i < raw.length; i++) {
    final c = raw[i];
    if (c == r'\' && i + 1 < raw.length) {
      i++; // `\{`, `\}` : accolades littérales.
      continue;
    }
    if (c == '{') depth++;
    if (c == '}' && --depth < 0) break;
  }
  if (depth != 0) throw FormatException('$path : accolades déséquilibrées');
  return raw;
}

/// Formule TeX avec le séparateur décimal du profil : `2.5` → `2{,}5`.
String localizeTex(String tex, DecimalSeparator separator) =>
    separator == DecimalSeparator.comma
        ? tex.replaceAllMapped(
            RegExp(r'(\d)\.(\d)'),
            (m) => '${m[1]}{,}${m[2]}',
          )
        : tex;
