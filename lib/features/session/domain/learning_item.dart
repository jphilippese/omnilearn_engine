import 'dart:convert';

import '../../../core/database/app_database.dart';
import '../../dimensional_analysis/domain/da_engine.dart';
import '../../dimensional_analysis/domain/da_task.dart';
import '../../dynamic_balancer/domain/balance_task.dart';
import '../../formula_rebuilder/domain/formula_task.dart';
import '../../fraction_model/domain/fraction_model_task.dart';
import '../../numeric_response/domain/numeric_task.dart';
import '../../step_solver/domain/step_solver_task.dart';

/// Consigne exécutable d'un item, selon son gabarit.
sealed class TemplateTask {
  const TemplateTask();
}

final class FractionModelItemTask extends TemplateTask {
  const FractionModelItemTask(this.task);
  final FractionModelTask task;
}

final class StepSolverItemTask extends TemplateTask {
  const StepSolverItemTask(this.task);
  final StepSolverTask task;
}

final class DimensionalAnalysisItemTask extends TemplateTask {
  const DimensionalAnalysisItemTask(this.task);
  final DaTask task;
}

final class FormulaItemTask extends TemplateTask {
  const FormulaItemTask(this.task);
  final FormulaTask task;
}

final class BalanceItemTask extends TemplateTask {
  const BalanceItemTask(this.task);
  final BalanceTask task;
}

final class NumericItemTask extends TemplateTask {
  const NumericItemTask(this.task);
  final NumericTask task;
}

/// Item prêt à jouer : ligne `items` + étapes `item_steps` décodées.
class LearningItem {
  LearningItem({
    required this.itemId,
    required this.conceptId,
    required this.template,
    required this.purpose,
    required Map<String, String> prompt,
    required this.task,
    List<String> glossaryIds = const [],
    Map<String, Object?> answer = const {},
  })  : prompt = Map.unmodifiable(prompt),
        answer = Map.unmodifiable(answer),
        glossaryIds = List.unmodifiable(glossaryIds);

  /// Décode et valide un item. Lève [FormatException] si le contenu est
  /// incohérent ou si le gabarit n'est pas encore pris en charge.
  factory LearningItem.fromRows(ItemRow row, List<ItemStepRow> steps) {
    final sorted = [...steps]..sort((a, b) => a.stepIndex - b.stepIndex);
    final TemplateTask task = switch (row.template) {
      ItemTemplate.fractionModel => FractionModelItemTask(
          FractionModelTask.fromParamsJson(row.paramsJson),
        ),
      ItemTemplate.stepSolver => StepSolverItemTask(
          StepSolverTask.fromParamsJson(row.paramsJson, [
            for (final s in sorted)
              StepSolverStep.fromColumns(
                stepId: s.stepId,
                expectedBlocksJson: s.expectedBlocksJson,
                hintsI18nJson: s.hintsI18nJson,
                misconceptionIdsJson: s.misconceptionIdsJson,
              ),
          ]),
        ),
      ItemTemplate.dimensionalAnalysisBuilder => DimensionalAnalysisItemTask(
          _checkedDa(DaTask.fromParamsJson(row.paramsJson)),
        ),
      ItemTemplate.formulaRebuilder => FormulaItemTask(
          FormulaTask.fromParamsJson(row.paramsJson),
        ),
      ItemTemplate.dynamicBalancer => BalanceItemTask(
          BalanceTask.fromParamsJson(row.paramsJson),
        ),
      ItemTemplate.numericResponse => NumericItemTask(
          NumericTask.fromColumns(row.paramsJson, [
            for (final s in sorted)
              (
                stepId: s.stepId,
                blocksJson: s.expectedBlocksJson,
                hintsJson: s.hintsI18nJson,
              ),
          ]),
        ),
    };
    return LearningItem(
      itemId: row.itemId,
      conceptId: row.conceptId,
      template: row.template,
      purpose: row.itemPurpose,
      // Anglais seul admis pour les concepts réservés à un parcours (le
      // contrôle EN + FR du fil principal est fait par `SeedBundle`).
      prompt: decodeI18n(row.promptI18nJson, requireFrench: false),
      task: task,
      glossaryIds: _decodeStrings(row.glossaryIdsJson),
      answer: _decodeMap(row.answerJson),
    );
  }

  static DaTask _checkedDa(DaTask task) {
    DaEngine.checkContent(task);
    return task;
  }

  final String itemId;
  final String conceptId;
  final ItemTemplate template;
  final ItemPurpose purpose;

  /// Consigne par code de langue (`en`, `fr`, `es`).
  final Map<String, String> prompt;
  final TemplateTask task;
  final List<String> glossaryIds;

  /// Réponse déclarée (`answer_json`), montrée au tuteur uniquement.
  final Map<String, Object?> answer;

  /// Consigne dans la langue demandée, repli sur l'anglais.
  String promptFor(AppLocale locale) =>
      prompt[locale.code] ?? prompt[AppLocale.en.code] ?? '';

  /// `{"en": "...", "fr": "..."}` → map ; `en` obligatoire, `fr` aussi sauf
  /// si [requireFrench] vaut `false`.
  static Map<String, String> decodeI18n(
    String json, {
    bool requireFrench = true,
  }) {
    final decoded = jsonDecode(json);
    if (decoded is! Map || decoded.values.any((v) => v is! String)) {
      throw FormatException('Texte i18n invalide : $json');
    }
    final map = decoded.cast<String, String>();
    for (final code in requireFrench ? const ['en', 'fr'] : const ['en']) {
      if ((map[code] ?? '').trim().isEmpty) {
        throw FormatException('Texte i18n : "$code" manquant dans $json');
      }
    }
    return map;
  }

  static Map<String, Object?> _decodeMap(String json) {
    final decoded = jsonDecode(json);
    if (decoded is! Map) throw FormatException('Objet JSON attendu : $json');
    return decoded.cast<String, Object?>();
  }

  static List<String> _decodeStrings(String json) {
    final decoded = jsonDecode(json);
    if (decoded is! List || decoded.any((v) => v is! String)) {
      throw FormatException('Liste de chaînes attendue : $json');
    }
    return decoded.cast<String>();
  }
}
