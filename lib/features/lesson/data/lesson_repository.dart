import 'package:drift/drift.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';

import '../../../core/content/content_policy.dart';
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
/// release ne montre que les leçons relues ([ContentPolicy]).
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
    if (lesson == null || !_servable(conceptId, lesson.reviewStatus)) {
      return null;
    }
    return LessonView(
      lesson: lesson,
      conceptName: LearningItem.decodeI18n(row.nameI18nJson),
    );
  }

  bool _servable(String conceptId, ReviewStatus status) =>
      ContentPolicy.isServable(
        conceptId,
        status,
        allowDraft: allowDraftContent,
      );

  /// Seuil de maîtrise sous lequel un concept est « nouveau » (T5.3).
  static const newConceptMasteryPct = 20.0;

  /// Ouverture automatique de la leçon (T5.3) : le concept a une leçon
  /// affichable, sa maîtrise est < 20 % et le profil n'a encore aucune
  /// tentative sur un item de pratique de ce concept. Le pré-test ne compte
  /// pas : la leçon s'ouvre après lui, pour ne pas fausser le gain mesuré.
  Future<bool> shouldAutoOpen(String profileId, String conceptId) async {
    if (!(await conceptsWithLesson()).contains(conceptId)) return false;
    final row = await _db.customSelect(
      'SELECT '
      '(SELECT MIN(procedural_mastery_pct, conceptual_mastery_pct) '
      ' FROM review_states WHERE profile_id = ?1 AND concept_id = ?2) '
      ' AS mastery, '
      '(SELECT COUNT(*) FROM attempt_events a '
      ' JOIN items i ON i.item_id = a.item_id '
      ' WHERE a.profile_id = ?1 AND i.concept_id = ?2 '
      ' AND i.item_purpose = ?3) AS practice',
      variables: [
        Variable.withString(profileId),
        Variable.withString(conceptId),
        Variable.withString(ItemPurpose.practice.code),
      ],
      readsFrom: {_db.reviewStates, _db.attemptEvents, _db.items},
    ).getSingle();
    final mastery = row.read<double?>('mastery') ?? 0;
    return mastery < newConceptMasteryPct && row.read<int>('practice') == 0;
  }

  /// Concepts dont la leçon est affichable (icône « Leçon » du parcours).
  Future<Set<String>> conceptsWithLesson() async {
    final rows = await _db.select(_db.concepts).get();
    return {
      for (final row in rows)
        if (row.keyIdeaI18nJson != null &&
            row.workedExampleI18nJson != null &&
            row.commonPitfallI18nJson != null &&
            _servable(row.conceptId, row.lessonReviewStatus))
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
