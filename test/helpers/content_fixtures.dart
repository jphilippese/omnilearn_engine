import 'dart:convert';

import 'package:drift/drift.dart';
import 'package:omnilearn_engine/core/database/app_database.dart';

Future<void> insertConcept(AppDatabase db, String id, int order) =>
    db.into(db.concepts).insert(
          ConceptsCompanion.insert(
            conceptId: id,
            sequenceOrder: order,
            gradeBand: 'MIDDLE_11_14',
            nameI18nJson: jsonEncode({'en': id, 'fr': id}),
          ),
        );

/// Item STEP_SOLVER `3x + 5 = 20` (− 5, ÷ 3).
Future<void> insertStepSolverItem(
  AppDatabase db,
  String itemId,
  String conceptId, {
  ReviewStatus status = ReviewStatus.draft,
  ItemPurpose purpose = ItemPurpose.practice,
}) async {
  await db.into(db.items).insert(
        ItemsCompanion.insert(
          itemId: itemId,
          conceptId: conceptId,
          template: ItemTemplate.stepSolver,
          itemPurpose: purpose,
          promptI18nJson: jsonEncode({
            'en': 'Solve 3x + 5 = 20.',
            'fr': 'Résous 3x + 5 = 20.',
          }),
          paramsJson: const Value('{"variable":"x","a":"3","b":"5","c":"20"}'),
          answerJson: '{"value":"5"}',
          licenseType: LicenseType.internalOriginal,
          sourceReference: 'test',
          reviewStatus: Value(status),
        ),
      );
  for (final (i, blocks) in [
    '{"op":"sub","operand":"5","result":"15"}',
    '{"op":"div","operand":"3","result":"5"}',
  ].indexed) {
    await db.into(db.itemSteps).insert(
          ItemStepsCompanion.insert(
            itemId: itemId,
            stepIndex: i,
            stepId: 's${i + 1}',
            expectedBlocksJson: blocks,
          ),
        );
  }
}

Future<String> insertProfile(
  AppDatabase db, {
  String id = 'p1',
  String name = 'Noé',
  LearnerRole role = LearnerRole.learner,
  AgeBand ageBand = AgeBand.middle11to14,
  AppLocale locale = AppLocale.fr,
  int dailyLimitMinutes = 15,
  bool ttsEnabled = true,
  List<String> tutoredProfileIds = const [],
}) async {
  await db.into(db.learnerProfiles).insert(
        LearnerProfilesCompanion.insert(
          profileId: id,
          displayName: name,
          avatarId: 'owl',
          ageBand: ageBand,
          role: role,
          learningLocale: locale,
          decimalSeparator: locale.defaultDecimalSeparator,
          dailyLimitMinutes: Value(dailyLimitMinutes),
          ttsEnabled: Value(ttsEnabled),
          tutoredProfileIdsJson: Value(jsonEncode(tutoredProfileIds)),
          createdAt: 0,
        ),
      );
  return id;
}
