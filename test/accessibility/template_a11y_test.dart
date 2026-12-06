import 'dart:io';

import 'package:flutter/material.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:omnilearn_engine/core/content/seed/seed_bundle.dart';
import 'package:omnilearn_engine/core/content/seed/seed_importer.dart';
import 'package:omnilearn_engine/core/database/app_database.dart';
import 'package:omnilearn_engine/features/session/domain/learning_item.dart';

import '../core/content/seed_render_test.dart' show view;
import '../helpers/widget_helpers.dart';

void main() {
  final seed = SeedBundle.parse(
    curriculumJson: File(SeedAssets.curriculum).readAsStringSync(),
    glossaryJson: File(SeedAssets.glossary).readAsStringSync(),
  );
  final steps = <String, List<ItemStepRow>>{};
  for (final s in seed.steps) {
    (steps[s.itemId] ??= []).add(s);
  }
  LearningItem item(String id) => LearningItem.fromRows(
        seed.items.firstWhere((i) => i.itemId == id),
        steps[id] ?? const [],
      );

  for (final id in [
    'frac_represent_pre',
    'frac_add_pre',
    'eq_two_step_pre',
    'unit_speed_pre',
    'formula_002',
    'balance_003',
  ]) {
    testWidgets('a11y : $id', (tester) async {
      final handle = tester.ensureSemantics();
      tester.view.physicalSize = const Size(1080, 2340);
      tester.view.devicePixelRatio = 3.0;
      addTearDown(tester.view.reset);
      await tester.pumpWidget(localizedApp(view(item(id))));
      await tester.pumpAndSettle();
      await expectLater(tester, meetsGuideline(androidTapTargetGuideline));
      await expectLater(tester, meetsGuideline(iOSTapTargetGuideline));
      await expectLater(tester, meetsGuideline(labeledTapTargetGuideline));
      await expectLater(tester, meetsGuideline(textContrastGuideline));
      handle.dispose();
    });
  }
}
