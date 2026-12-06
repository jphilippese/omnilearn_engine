import 'package:flutter_riverpod/flutter_riverpod.dart';

import '../../../core/database/app_database.dart';
import '../../../core/providers.dart';
import '../../session/data/learning_repository.dart';
import '../../session/domain/learning_item.dart';
import '../domain/concept_lesson.dart';

/// Micro-leçon prête à afficher, avec le nom du concept.
class LessonView {
  const LessonView({required this.lesson, required this.conceptName});

  final ConceptLesson lesson;
  final Map<String, String> conceptName;

  String nameFor(AppLocale locale) =>
      conceptName[locale.code] ?? conceptName['en'] ?? lesson.conceptId;
}

/// Lecture des micro-leçons (T5.2). Comme pour les items, une build
/// release ne montre que les leçons `signed`.
class LessonRepository {
  LessonRepository(this._db, {required this.allowDraftContent});

  final AppDatabase _db;
  final bool allowDraftContent;

  /// Leçon du concept, ou `null` s'il n'en a pas (ou pas encore signée en
  /// release).
  Future<LessonView?> lessonFor(String conceptId) async {
    final row = await (_db.select(_db.concepts)
          ..where((c) => c.conceptId.equals(conceptId)))
        .getSingleOrNull();
    if (row == null) return null;
    final lesson = ConceptLesson.fromRow(row);
    if (lesson == null || (!lesson.isSigned && !allowDraftContent)) {
      return null;
    }
    return LessonView(
      lesson: lesson,
      conceptName: LearningItem.decodeI18n(row.nameI18nJson),
    );
  }

  /// Concepts dont la leçon est affichable (icône « Leçon » du parcours).
  Future<Set<String>> conceptsWithLesson() async {
    final rows = await _db.select(_db.concepts).get();
    return {
      for (final row in rows)
        if (row.keyIdeaI18nJson != null &&
            row.workedExampleI18nJson != null &&
            row.commonPitfallI18nJson != null &&
            (allowDraftContent ||
                row.lessonReviewStatus == ReviewStatus.signed))
          row.conceptId,
    };
  }
}

final lessonRepositoryProvider = Provider<LessonRepository>(
  (ref) => LessonRepository(
    ref.watch(appDatabaseProvider),
    allowDraftContent: ref.watch(learningRepositoryProvider).allowDraftContent,
  ),
);
