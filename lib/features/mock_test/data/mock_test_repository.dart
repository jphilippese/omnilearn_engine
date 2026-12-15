import 'dart:convert';

import 'package:drift/drift.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:uuid/uuid.dart';

import '../../../core/content/content_policy.dart';
import '../../../core/database/app_database.dart';
import '../../../core/providers.dart';
import '../../numeric_response/domain/numeric_engine.dart';
import '../../session/data/learning_repository.dart';
import '../../session/domain/learning_item.dart';
import '../domain/mock_test.dart';

/// Résultat complet d'un test terminé, prêt à afficher.
class MockTestReport {
  const MockTestReport({
    required this.run,
    required this.score,
    required this.conceptNames,
    required this.errorTexts,
  });

  final PracticeTestRunRow run;
  final MockTestScore score;

  /// Nom des concepts à revoir, par code de langue.
  final Map<String, Map<String, String>> conceptNames;

  /// Description des erreurs fréquentes, par code de langue.
  final Map<String, Map<String, String>> errorTexts;

  MockTestMode get mode =>
      run.timeLimitMs == null ? MockTestMode.practice : MockTestMode.timed;

  Duration? get timeUsed => run.finishedAt == null
      ? null
      : Duration(milliseconds: run.finishedAt! - run.startedAt);
}

/// Tests blancs (TA.2) : formes servables, passages et résultats, tous
/// dérivés de `practice_test_runs` et `attempt_events`.
class MockTestRepository {
  MockTestRepository(this._db, this._learning, this._now);

  final AppDatabase _db;
  final LearningRepository _learning;
  final DateTime Function() _now;
  static const _uuid = Uuid();

  /// Formes complètes (15 questions servables, positions 1 à 15), triées
  /// par sous-test puis par forme. Release : rien tant que non relu.
  Future<List<MockForm>> availableForms() async {
    final rows = await (_db.select(_db.items)
          ..where(
            (i) =>
                i.itemPurpose.equalsValue(ItemPurpose.mockTest) &
                i.template.equalsValue(ItemTemplate.numericResponse),
          ))
        .get();
    final groups = <(PracticeSubtest, String), Map<int, String>>{};
    for (final row in rows) {
      final servable = ContentPolicy.servableStatuses(
        row.conceptId,
        allowDraft: _learning.allowDraftContent,
      );
      if (!servable.contains(row.reviewStatus)) continue;
      final mock = (jsonDecode(row.paramsJson) as Map)['mock'];
      if (mock is! Map) continue;
      final subtest = PracticeSubtest.values
          .where((s) => s.code == mock['subtest'])
          .firstOrNull;
      final form = mock['form'];
      final position = mock['position'];
      if (subtest == null || form is! String || position is! int) continue;
      (groups[(subtest, form)] ??= {})[position] = row.itemId;
    }
    final forms = [
      for (final MapEntry(key: (subtest, form), value: byPosition)
          in groups.entries)
        if (byPosition.length == MockTestSpec.questionCount &&
            List.generate(MockTestSpec.questionCount, (i) => i + 1)
                .every(byPosition.containsKey))
          MockForm(
            subtest: subtest,
            form: form,
            itemIds: [
              for (var p = 1; p <= MockTestSpec.questionCount; p++)
                byPosition[p]!,
            ],
          ),
    ]..sort((a, b) {
        final bySubtest = a.subtest.index - b.subtest.index;
        return bySubtest != 0 ? bySubtest : a.form.compareTo(b.form);
      });
    return forms;
  }

  /// Commence un passage ; renvoie son identifiant.
  Future<String> start({
    required String profileId,
    required MockForm form,
    required MockTestMode mode,
  }) async {
    final runId = _uuid.v4();
    await _db.into(_db.practiceTestRuns).insert(
          PracticeTestRunsCompanion.insert(
            runId: runId,
            profileId: profileId,
            subtest: form.subtest,
            timeLimitMs: Value(
              mode == MockTestMode.timed
                  ? MockTestSpec.timeLimit(form.subtest).inMilliseconds
                  : null,
            ),
            itemIdsJson: jsonEncode(form.itemIds),
            startedAt: _now().millisecondsSinceEpoch,
          ),
        );
    return runId;
  }

  Future<PracticeTestRunRow> run(String runId) =>
      (_db.select(_db.practiceTestRuns)..where((r) => r.runId.equals(runId)))
          .getSingle();

  static List<String> itemIdsOf(PracticeTestRunRow run) =>
      (jsonDecode(run.itemIdsJson) as List).cast<String>();

  /// Enregistre la réponse à une question (la première seulement compte).
  Future<void> answer({
    required PracticeTestRunRow run,
    required String itemId,
    required NumericAttempt attempt,
    required int durationMs,
  }) async {
    final existing = await (_db.select(_db.attemptEvents)
          ..where(
            (a) => a.testRunId.equals(run.runId) & a.itemId.equals(itemId),
          ))
        .get();
    if (existing.isNotEmpty) return;
    await _learning.recordAttempt(
      profileId: run.profileId,
      itemId: itemId,
      stepId: attempt.stepId,
      submitted: attempt.submitted,
      isCorrect: attempt.isCorrect,
      misconceptionId: attempt.misconceptionId,
      durationMs: durationMs,
      testRunId: run.runId,
    );
  }

  /// Termine un passage (questions restantes : sans réponse).
  Future<void> finish(String runId) => (_db.update(_db.practiceTestRuns)
            ..where((r) => r.runId.equals(runId) & r.finishedAt.isNull()))
          .write(
        PracticeTestRunsCompanion(
          finishedAt: Value(_now().millisecondsSinceEpoch),
        ),
      );

  /// Résultat d'un passage, calculé à partir des tentatives enregistrées.
  Future<MockTestReport> report(String runId) async {
    final run = await this.run(runId);
    final itemIds = itemIdsOf(run);
    final items = {
      for (final i in await (_db.select(_db.items)
            ..where((i) => i.itemId.isIn(itemIds)))
          .get())
        i.itemId: i,
    };
    final attempts = await (_db.select(_db.attemptEvents)
          ..where((a) => a.testRunId.equals(runId))
          ..orderBy([(a) => OrderingTerm.asc(a.recordedAt)]))
        .get();
    final first = <String, AttemptEventRow>{};
    for (final a in attempts) {
      first.putIfAbsent(a.itemId, () => a);
    }
    final score = MockTestScore.compute([
      for (final id in itemIds)
        if (items[id] case final item?)
          MockQuestionOutcome(
            itemId: id,
            conceptId: item.conceptId,
            answered: first.containsKey(id),
            correct: first[id]?.isCorrect ?? false,
            misconceptionId: first[id]?.detectedMisconceptionId,
          ),
    ]);
    final concepts = await (_db.select(_db.concepts)
          ..where((c) => c.conceptId.isIn(score.conceptsToReview)))
        .get();
    final errorIds = [for (final e in score.frequentErrors) e.id];
    final errors = await (_db.select(_db.misconceptions)
          ..where((m) => m.misconceptionId.isIn(errorIds)))
        .get();
    return MockTestReport(
      run: run,
      score: score,
      conceptNames: {
        for (final c in concepts)
          c.conceptId: LearningItem.decodeI18n(
            c.nameI18nJson,
            requireFrench: false,
          ),
      },
      errorTexts: {
        for (final m in errors)
          m.misconceptionId: LearningItem.decodeI18n(
            m.descriptionI18nJson,
            requireFrench: false,
          ),
      },
    );
  }

  /// Dernier passage terminé d'un sous-test (mode GT, TA.3) ; null si aucun.
  Future<MockTestReport?> latestReport(
    String profileId,
    PracticeSubtest subtest,
  ) async {
    final last = await (_db.select(_db.practiceTestRuns)
          ..where(
            (r) =>
                r.profileId.equals(profileId) &
                r.subtest.equalsValue(subtest) &
                r.finishedAt.isNotNull(),
          )
          ..orderBy([(r) => OrderingTerm.desc(r.finishedAt)])
          ..limit(1))
        .getSingleOrNull();
    return last == null ? null : report(last.runId);
  }

  /// Dernier passage terminé de chaque forme d'un profil : score.
  Future<Map<(PracticeSubtest, String), MockTestScore>> lastScores(
    String profileId,
    List<MockForm> forms,
  ) async {
    final runs = await (_db.select(_db.practiceTestRuns)
          ..where(
            (r) => r.profileId.equals(profileId) & r.finishedAt.isNotNull(),
          )
          ..orderBy([(r) => OrderingTerm.desc(r.finishedAt)]))
        .get();
    final result = <(PracticeSubtest, String), MockTestScore>{};
    for (final form in forms) {
      final key = (form.subtest, form.form);
      final match = runs
          .where(
            (r) =>
                r.subtest == form.subtest &&
                itemIdsOf(r).join() == form.itemIds.join(),
          )
          .firstOrNull;
      if (match != null) result[key] = (await report(match.runId)).score;
    }
    return result;
  }
}

final mockTestRepositoryProvider = Provider<MockTestRepository>(
  (ref) => MockTestRepository(
    ref.watch(appDatabaseProvider),
    ref.watch(learningRepositoryProvider),
    ref.watch(clockProvider),
  ),
);
