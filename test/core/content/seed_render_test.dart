import 'dart:io';

import 'package:flutter/material.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:omnilearn_engine/core/content/seed/seed_bundle.dart';
import 'package:omnilearn_engine/core/content/seed/seed_importer.dart';
import 'package:omnilearn_engine/core/database/app_database.dart';
import 'package:omnilearn_engine/features/dimensional_analysis/presentation/da_builder_view.dart';
import 'package:omnilearn_engine/features/dynamic_balancer/presentation/balancer_view.dart';
import 'package:omnilearn_engine/features/formula_rebuilder/presentation/formula_rebuilder_view.dart';
import 'package:omnilearn_engine/features/fraction_model/presentation/fraction_model_view.dart';
import 'package:omnilearn_engine/features/numeric_response/presentation/numeric_response_view.dart';
import 'package:omnilearn_engine/features/session/domain/learning_item.dart';
import 'package:omnilearn_engine/features/step_solver/presentation/step_solver_view.dart';

import '../../helpers/widget_helpers.dart';

Widget view(LearningItem item) => switch (item.task) {
      FractionModelItemTask(:final task) =>
        FractionModelView(task: task, onSubmitted: (_) {}),
      StepSolverItemTask(:final task) => StepSolverView(
          task: task,
          separator: DecimalSeparator.comma,
          onAttempt: (_) {},
        ),
      DimensionalAnalysisItemTask(:final task) => DaBuilderView(
          task: task,
          separator: DecimalSeparator.comma,
          onAttempt: (_) {},
        ),
      FormulaItemTask(:final task) =>
        FormulaRebuilderView(task: task, onAttempt: (_) {}),
      BalanceItemTask(:final task) =>
        BalancerView(task: task, onAttempt: (_) {}),
      NumericItemTask(:final task) => NumericResponseView(
          task: task,
          separator: DecimalSeparator.comma,
          choices: item.purpose == ItemPurpose.mockTest,
          onAttempt: (_) {},
        ),
    };

void main() {
  final seed = SeedBundle.parse(
    curriculumJson: File(SeedAssets.curriculum).readAsStringSync(),
    glossaryJson: File(SeedAssets.glossary).readAsStringSync(),
  );
  final steps = <String, List<ItemStepRow>>{};
  for (final s in seed.steps) {
    (steps[s.itemId] ??= []).add(s);
  }

  for (final scale in [1.0, 2.0]) {
    testWidgets(
        'chaque item du seed s\'affiche sur un téléphone de 360 dp '
        '(texte ×$scale)', (tester) async {
      tester.view.physicalSize = const Size(1080, 2340);
      tester.view.devicePixelRatio = 3.0;
      tester.platformDispatcher.textScaleFactorTestValue = scale;
      addTearDown(tester.view.reset);
      addTearDown(tester.platformDispatcher.clearTextScaleFactorTestValue);
      final failures = <String>[];
      for (final row in seed.items) {
        final item = LearningItem.fromRows(row, steps[row.itemId] ?? const []);
        await tester.pumpWidget(
          localizedApp(
            SingleChildScrollView(
              padding: const EdgeInsets.all(16),
              child: view(item),
            ),
            locale: const Locale('fr'),
          ),
        );
        await tester.pump();
        final error = tester.takeException();
        if (error != null) {
          failures.add('${row.itemId} : ${'$error'.split('\n').first}');
        }
      }
      expect(failures, isEmpty, reason: failures.join('\n'));
    });
  }
}
