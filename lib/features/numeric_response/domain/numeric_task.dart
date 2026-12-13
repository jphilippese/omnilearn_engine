import 'dart:convert';

import '../../../core/database/enums.dart';
import '../../../core/math/exact_expression.dart';
import '../../../core/math/exact_value.dart';
import 'numeric_figure.dart';

/// Forme de la réponse attendue, déduite de sa valeur exacte : elle fixe
/// les cases du clavier structuré (`□`, `□ π`, `□ √□`).
enum NumericForm {
  number,
  pi,
  sqrt;

  static NumericForm of(ExactValue v) => v.pi
      ? NumericForm.pi
      : v.radicand == 1
          ? NumericForm.number
          : NumericForm.sqrt;
}

/// Mauvaise réponse prévue par l'auteur, reliée à une erreur type si elle
/// en traduit une (`null` = simple distracteur).
class NumericDistractor {
  const NumericDistractor(this.value, this.misconceptionId);

  final ExactValue value;
  final String? misconceptionId;
}

/// Question à réponse numérique : la question finale de l'item, ou une
/// sous-étape guidée (ligne de `item_steps`) qui la prépare.
class NumericPart {
  NumericPart({
    required this.stepId,
    required this.expected,
    this.prompt,
    List<NumericDistractor> distractors = const [],
    Map<String, List<String>> hints = const {},
    this.preferDecimal = false,
    this.prefixTex,
    this.suffixTex,
  })  : distractors = List.unmodifiable(distractors),
        hints = Map.unmodifiable(hints) {
    if (distractors.length > 3) {
      throw FormatException('$stepId : 3 distracteurs au plus');
    }
    final seen = {expected};
    for (final d in distractors) {
      if (!seen.add(d.value)) {
        throw FormatException(
          '$stepId : distracteur ${d.value} égal à la réponse ou à un autre',
        );
      }
    }
    for (final MapEntry(:key, :value) in hints.entries) {
      if (value.length != 3 || value.any((h) => h.trim().isEmpty)) {
        throw FormatException('$stepId : 3 indices gradués attendus en "$key"');
      }
    }
    for (final tex in [prefixTex, suffixTex]) {
      if (tex != null && (tex.isEmpty || tex.length > 40)) {
        throw FormatException('$stepId : préfixe ou suffixe TeX invalide');
      }
    }
  }

  /// Lit les clés communes à `params_json` et aux blocs d'une sous-étape :
  /// `compute` (expression recalculée), `display`, `prefix`, `suffix`,
  /// `distractors` (`[{"value": expr, "misconception": id?}]`).
  factory NumericPart.fromJson(
    String stepId,
    Map<String, Object?> json, {
    Map<String, String>? prompt,
    Map<String, List<String>> hints = const {},
  }) {
    final compute = json['compute'];
    if (compute is! String) {
      throw FormatException('$stepId : "compute" (expression) requis');
    }
    final display = json['display'] ?? 'fraction';
    if (display != 'fraction' && display != 'decimal') {
      throw FormatException('$stepId : "display" invalide : $display');
    }
    final rawDistractors = json['distractors'] ?? const <Object?>[];
    if (rawDistractors is! List) {
      throw FormatException('$stepId : "distractors" doit être une liste');
    }
    return NumericPart(
      stepId: stepId,
      expected: ExactExpression.evaluate(compute),
      prompt: prompt,
      distractors: [
        for (final d in rawDistractors)
          if (d is Map &&
              d['value'] is String &&
              (d['misconception'] == null || d['misconception'] is String))
            NumericDistractor(
              ExactExpression.evaluate(d['value'] as String),
              d['misconception'] as String?,
            )
          else
            throw FormatException('$stepId : distracteur invalide : $d'),
      ],
      hints: hints,
      preferDecimal: display == 'decimal',
      prefixTex: _optionalString(json['prefix'], '$stepId.prefix'),
      suffixTex: _optionalString(json['suffix'], '$stepId.suffix'),
    );
  }

  final String stepId;
  final ExactValue expected;

  /// Consigne propre à une sous-étape ; null pour la question finale (la
  /// consigne de l'item s'affiche alors).
  final Map<String, String>? prompt;
  final List<NumericDistractor> distractors;
  final Map<String, List<String>> hints;

  /// Choix et rappels affichés en décimal (`12.50`) plutôt qu'en fraction.
  final bool preferDecimal;

  /// Unité ou symbole autour de la valeur (`\$`, `\text{ ft}^2`).
  final String? prefixTex;
  final String? suffixTex;

  NumericForm get form => NumericForm.of(expected);

  /// Erreur type associée à une valeur, si c'est un distracteur prévu.
  NumericDistractor? distractorFor(ExactValue value) =>
      distractors.where((d) => d.value == value).firstOrNull;

  List<String>? hintsFor(AppLocale locale) =>
      hints[locale.code] ?? hints[AppLocale.en.code];

  String? promptFor(AppLocale locale) => prompt == null
      ? null
      : prompt![locale.code] ?? prompt![AppLocale.en.code];

  static String? _optionalString(Object? raw, String path) {
    if (raw == null) return null;
    if (raw is! String) throw FormatException('$path : texte attendu');
    return raw;
  }
}

/// Consigne d'un item `NUMERIC_RESPONSE` (Sprint A, TA.1a).
///
/// `params_json` : `{"compute": "1200 * 0.05 * 3", "display": "decimal",
/// "prefix": "\\$", "distractors": [{"value": "180", "misconception":
/// "MC_…"}], "hints": {"en": [3 indices]}, "figure": {…}, "choices": false}`.
/// Les lignes `item_steps` facultatives sont des sous-étapes guidées, jouées
/// avant la question finale : blocs `{"compute", "prompt": {"en", …}, …}`.
class NumericTask {
  NumericTask({
    required List<NumericPart> parts,
    this.figure,
    this.forceChoices = false,
  }) : parts = List.unmodifiable(parts) {
    if (parts.isEmpty) throw const FormatException('Aucune question');
    final ids = <String>{};
    for (final p in parts) {
      if (!ids.add(p.stepId)) {
        throw FormatException('step_id dupliqué : ${p.stepId}');
      }
    }
    if (parts.last.prompt != null) {
      throw const FormatException('La question finale reprend la consigne');
    }
    if (forceChoices && !supportsChoices) {
      throw const FormatException(
        'Mode 4 choix : une seule question et exactement 3 distracteurs',
      );
    }
  }

  factory NumericTask.fromColumns(
    String paramsJson,
    List<({String stepId, String blocksJson, String hintsJson})> steps,
  ) {
    final json = _decodeMap(paramsJson);
    final figure = json['figure'];
    final choices = json['choices'] ?? false;
    if (choices is! bool) throw const FormatException('"choices" booléen');
    return NumericTask(
      parts: [
        for (final s in steps)
          () {
            final blocks = _decodeMap(s.blocksJson);
            final prompt = blocks['prompt'];
            if (prompt is! Map ||
                prompt.values.any((v) => v is! String || v.trim().isEmpty) ||
                prompt['en'] == null) {
              throw FormatException('${s.stepId} : "prompt" (en requis)');
            }
            return NumericPart.fromJson(
              s.stepId,
              blocks,
              prompt: prompt.cast<String, String>(),
              hints: _decodeHints(jsonDecode(s.hintsJson), s.stepId),
            );
          }(),
        NumericPart.fromJson(
          finalStepId,
          json,
          hints: _decodeHints(json['hints'] ?? const {}, finalStepId),
        ),
      ],
      figure: figure == null ? null : NumericFigure.fromJson(figure),
      forceChoices: choices,
    );
  }

  /// `attempt_events.step_id` de la question finale.
  static const finalStepId = 'answer';

  final List<NumericPart> parts;
  final NumericFigure? figure;

  /// Item toujours présenté en 4 choix, même hors test blanc.
  final bool forceChoices;

  NumericPart get finalPart => parts.last;
  ExactValue get answer => finalPart.expected;

  /// Présentable en 4 choix A–D (test blanc) : une seule question et
  /// exactement 3 distracteurs.
  bool get supportsChoices =>
      parts.length == 1 && finalPart.distractors.length == 3;

  /// Erreurs types citées par les distracteurs (contrôle du seed).
  Set<String> get misconceptionIds => {
        for (final p in parts)
          for (final d in p.distractors)
            if (d.misconceptionId != null) d.misconceptionId!,
      };

  static Map<String, List<String>> _decodeHints(Object? raw, String stepId) {
    if (raw is List && raw.isEmpty) return const {};
    if (raw is! Map) throw FormatException('$stepId : indices invalides');
    final hints = <String, List<String>>{};
    for (final MapEntry(:key, :value) in raw.entries) {
      if (value is! List || value.any((h) => h is! String)) {
        throw FormatException('$stepId : indices invalides pour "$key"');
      }
      hints[key as String] = value.cast<String>();
    }
    return hints;
  }

  static Map<String, Object?> _decodeMap(String text) {
    final decoded = jsonDecode(text);
    if (decoded is! Map) throw FormatException('Objet JSON attendu : $text');
    return decoded.cast<String, Object?>();
  }
}
