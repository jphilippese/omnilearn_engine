import 'dart:convert';

import '../../../core/database/enums.dart';
import '../../../core/math/rational.dart';
import 'linear_equation.dart';

/// Étape attendue d'un item `STEP_SOLVER` (ligne de `item_steps`).
class StepSolverStep {
  StepSolverStep({
    required this.stepId,
    required this.operation,
    this.expectedResult,
    Map<String, List<String>> hints = const {},
    List<String> misconceptionIds = const [],
  })  : hints = Map.unmodifiable(hints),
        misconceptionIds = List.unmodifiable(misconceptionIds) {
    for (final entry in hints.entries) {
      if (entry.value.length != 3) {
        throw FormatException(
          'Étape $stepId : 3 indices gradués attendus en "${entry.key}"',
        );
      }
    }
  }

  /// Lit les colonnes `expected_blocks_json` (`{"op","operand","result"?}`),
  /// `hints_i18n_json` (`{"en":[3 indices],"fr":[...]}`) et
  /// `misconception_ids_json`.
  factory StepSolverStep.fromColumns({
    required String stepId,
    required String expectedBlocksJson,
    String hintsI18nJson = '{}',
    String misconceptionIdsJson = '[]',
  }) {
    final blocks = _decodeMap(expectedBlocksJson);
    final result = blocks['result'];
    final rawHints = jsonDecode(hintsI18nJson);
    final hints = <String, List<String>>{};
    if (rawHints is Map) {
      for (final MapEntry(:key, :value) in rawHints.entries) {
        if (value is! List || value.any((h) => h is! String)) {
          throw FormatException('Indices invalides pour "$key"');
        }
        hints[key as String] = value.cast<String>();
      }
    } else if (rawHints is! List || rawHints.isNotEmpty) {
      throw FormatException('hints_i18n_json invalide : $hintsI18nJson');
    }
    final ids = jsonDecode(misconceptionIdsJson);
    if (ids is! List || ids.any((id) => id is! String)) {
      throw FormatException('misconception_ids_json invalide : $ids');
    }
    return StepSolverStep(
      stepId: stepId,
      operation: StepOperation.fromJson(blocks),
      expectedResult: result is String ? Rational.parse(result) : null,
      hints: hints,
      misconceptionIds: ids.cast<String>(),
    );
  }

  final String stepId;
  final StepOperation operation;

  /// Résultat attendu (membre de droite) déclaré dans le contenu ; vérifié
  /// contre le calcul exact à la construction de la tâche.
  final Rational? expectedResult;

  /// Indices gradués (3 niveaux) par code de langue.
  final Map<String, List<String>> hints;
  final List<String> misconceptionIds;

  /// Indices dans la langue demandée, repli sur l'anglais.
  List<String>? hintsFor(AppLocale locale) =>
      hints[locale.code] ?? hints[AppLocale.en.code];

  static Map<String, Object?> _decodeMap(String text) {
    final decoded = jsonDecode(text);
    if (decoded is! Map) throw FormatException('Objet JSON attendu : $text');
    return decoded.cast<String, Object?>();
  }
}

/// Consigne d'un item `STEP_SOLVER` (FR-4, FR-5).
///
/// `params_json` : `{"variable":"x","a":"3","b":"5","c":"20",
/// "display":"fraction"|"decimal", "relation":"="|"<"|"<="|">"|">="}` ;
/// les étapes viennent de `item_steps`.
class StepSolverTask {
  StepSolverTask({
    required this.initial,
    required List<StepSolverStep> steps,
    this.preferDecimal = false,
  }) : steps = List.unmodifiable(steps) {
    if (steps.isEmpty) throw const FormatException('Aucune étape');
    final ids = <String>{};
    var current = initial;
    final chain = [current];
    for (final step in steps) {
      if (!ids.add(step.stepId)) {
        throw FormatException('step_id dupliqué : ${step.stepId}');
      }
      if (!step.operation.preservesEquivalence) {
        throw FormatException('Étape ${step.stepId} : × 0 ou ÷ 0 interdit');
      }
      current = current.apply(step.operation);
      if (step.expectedResult case final r? when r != current.c) {
        throw FormatException(
          'Étape ${step.stepId} : résultat déclaré $r ≠ calculé ${current.c}',
        );
      }
      chain.add(current);
    }
    if (!current.isSolved) {
      throw FormatException('Les étapes n\'isolent pas l\'inconnue : $current');
    }
    equations = List.unmodifiable(chain);
  }

  factory StepSolverTask.fromParamsJson(
    String paramsJson,
    List<StepSolverStep> steps,
  ) {
    final json = StepSolverStep._decodeMap(paramsJson);
    Rational coef(String key, {String? fallback}) {
      final raw = json[key] ?? fallback;
      if (raw is! String) throw FormatException('"$key" manquant : $json');
      return Rational.parse(raw);
    }

    final display = json['display'] ?? 'fraction';
    if (display != 'fraction' && display != 'decimal') {
      throw FormatException('"display" invalide : $display');
    }
    return StepSolverTask(
      initial: LinearEquation(
        a: coef('a'),
        b: coef('b', fallback: '0'),
        c: coef('c'),
        variable: json['variable'] as String? ?? 'x',
        relation: EquationRelation.fromCode(json['relation'] ?? '='),
      ),
      steps: steps,
      preferDecimal: display == 'decimal',
    );
  }

  final LinearEquation initial;
  final List<StepSolverStep> steps;

  /// Affichage décimal (`2,5`) plutôt que fractionnaire (`5/2`).
  final bool preferDecimal;

  /// `equations[i]` = équation avant l'étape `i` ; la dernière est résolue.
  late final List<LinearEquation> equations;

  Rational get solution => equations.last.c;

  /// Relation de la solution (`x > 3`) ; `=` pour une équation.
  EquationRelation get solutionRelation => equations.last.relation;

  bool get isInequality => initial.relation.isInequality;
}
