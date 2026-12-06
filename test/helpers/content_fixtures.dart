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

/// Bloc `lesson` du seed (T5.1) : micro-leçon sur les fractions
/// équivalentes, en brouillon.
Map<String, Object?> sampleLessonJson({
  String status = 'draft',
  String? reviewer,
  int steps = 3,
}) =>
    {
      'reviewStatus': status,
      if (reviewer != null) 'reviewer': reviewer,
      'keyIdea': {
        'text': {
          'en': 'Equivalent fractions name the same amount.',
          'fr': 'Des fractions équivalentes désignent la même quantité.',
          'es': 'Las fracciones equivalentes nombran la misma cantidad.',
        },
        'analogy': {
          'en': 'Half a pizza is still half when cut into 4 slices.',
          'fr': 'Une demi-pizza reste une moitié coupée en 4 parts.',
          'es': 'Media pizza sigue siendo la mitad cortada en 4 trozos.',
        },
      },
      'workedExample': {
        'problem': {
          'en': 'Write 1/2 with a denominator of 4.',
          'fr': 'Écris 1/2 avec un dénominateur de 4.',
          'es': 'Escribe 1/2 con denominador 4.',
        },
        'steps': [
          for (var i = 0; i < steps; i++)
            {
              'text': {
                'en': 'Step ${i + 1}: multiply by 2.',
                'fr': 'Étape ${i + 1} : multiplie par 2.',
                'es': 'Paso ${i + 1}: multiplica por 2.',
              },
              if (i == steps - 1)
                'tex': r'\frac{1}{2} = \frac{1 \times 2}{2 \times 2} = '
                    r'\frac{2}{4} = 0.5',
            },
        ],
      },
      'commonPitfall': {
        'mistake': {
          'en': 'Adding the same number to top and bottom.',
          'fr': 'Ajouter le même nombre en haut et en bas.',
          'es': 'Sumar el mismo número arriba y abajo.',
        },
        'fix': {
          'en': 'Multiply top and bottom by the same number.',
          'fr': 'Multiplie le haut et le bas par le même nombre.',
          'es': 'Multiplica arriba y abajo por el mismo número.',
        },
        'wrongTex': r'\frac{1+2}{2+2} = \frac{3}{4}',
        'rightTex': r'\frac{1 \times 2}{2 \times 2} = \frac{2}{4}',
      },
    };

/// Concept avec micro-leçon, écrit directement en base (T5.2, T5.3).
Future<void> insertConceptWithLesson(
  AppDatabase db,
  String id,
  int order, {
  ReviewStatus status = ReviewStatus.draft,
}) {
  final lesson = sampleLessonJson();
  return db.into(db.concepts).insert(
        ConceptsCompanion.insert(
          conceptId: id,
          sequenceOrder: order,
          gradeBand: 'MIDDLE_11_14',
          nameI18nJson: jsonEncode({'en': id, 'fr': id}),
          keyIdeaI18nJson: Value(jsonEncode(lesson['keyIdea'])),
          workedExampleI18nJson: Value(jsonEncode(lesson['workedExample'])),
          commonPitfallI18nJson: Value(jsonEncode(lesson['commonPitfall'])),
          lessonReviewStatus: Value(status),
        ),
      );
}
