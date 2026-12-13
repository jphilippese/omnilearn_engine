import 'dart:io';

import 'package:drift/native.dart';
import 'package:flutter/material.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:omnilearn_engine/core/database/app_database.dart';
import 'package:omnilearn_engine/features/backup/data/backup_service.dart';
import 'package:omnilearn_engine/features/backup/data/omni_backup_codec.dart';
import 'package:omnilearn_engine/features/feedback/data/feedback_repository.dart';
import 'package:omnilearn_engine/features/feedback/presentation/feedback_bar.dart';
import 'package:omnilearn_engine/features/lesson/presentation/concept_lesson_screen.dart';
import 'package:omnilearn_engine/features/session/domain/session_plan.dart';
import 'package:omnilearn_engine/features/session/presentation/learning_session_screen.dart';

import '../../helpers/app_harness.dart';
import '../../helpers/content_fixtures.dart';
import '../../helpers/screen_harness.dart';
import '../../helpers/test_database.dart';
import '../../helpers/widget_helpers.dart';

/// TP.3 — boutons « J'ai compris / Je n'ai pas compris / Je crois qu'il y a
/// une erreur » en fin d'item et de micro-leçon.
void main() {
  final day = DateTime(2026, 12, 13, 18);

  Future<LearnerProfileRow> profile(AppDatabase db, String id) =>
      (db.select(db.learnerProfiles)..where((p) => p.profileId.equals(id)))
          .getSingle();

  Future<AppDatabase> seeded() async {
    final db = openTestDatabase();
    await insertConceptWithLesson(db, 'c_eq', 1);
    await insertStepSolverItem(db, 'eq_001', 'c_eq');
    await insertStepSolverItem(db, 'eq_002', 'c_eq');
    await insertProfile(db, name: 'Noé');
    await insertProfile(
      db,
      id: 'early',
      name: 'Lou',
      role: LearnerRole.early,
      ageBand: AgeBand.early3to5,
      dailyLimitMinutes: 10,
    );
    await insertProfile(
      db,
      id: 'tutor',
      name: 'Awa',
      role: LearnerRole.tutor,
      ageBand: AgeBand.adult,
    );
    return db;
  }

  group('dépôt', () {
    late AppDatabase db;
    late FeedbackRepository repo;

    setUp(() async {
      db = await seeded();
      repo = FeedbackRepository(db, () => day);
    });
    tearDown(() => db.close());

    test('un retour par profil et par contenu, le dernier remplace', () async {
      final noe = await profile(db, 'p1');
      const item = ItemFeedbackTarget('eq_001');
      await repo.record(
          profile: noe, target: item, kind: FeedbackKind.understood);
      await repo.record(
          profile: noe, target: item, kind: FeedbackKind.errorSuspected);
      await repo.record(
        profile: noe,
        target: const LessonFeedbackTarget('c_eq'),
        kind: FeedbackKind.notUnderstood,
      );
      final rows = await db.select(db.contentFeedback).get();
      expect(rows, hasLength(2));
      final onItem = (await repo.find('p1', item))!;
      expect(onItem.kind, FeedbackKind.errorSuspected);
      expect(onItem.itemId, 'eq_001');
      expect(onItem.conceptId, isNull);
      final onLesson =
          (await repo.find('p1', const LessonFeedbackTarget('c_eq')))!;
      expect(onLesson.conceptId, 'c_eq');
      expect(onLesson.itemId, isNull);
    });

    test('Éveil exclu ; commentaire réservé aux adultes et tuteurs', () async {
      final early = await profile(db, 'early');
      final noe = await profile(db, 'p1');
      final awa = await profile(db, 'tutor');
      expect(FeedbackRepository.acceptsFeedback(early), isFalse);
      expect(FeedbackRepository.mayComment(noe), isFalse);
      expect(FeedbackRepository.mayComment(awa), isTrue);
      await expectLater(
        repo.record(
          profile: early,
          target: const ItemFeedbackTarget('eq_001'),
          kind: FeedbackKind.understood,
        ),
        throwsStateError,
      );
      await expectLater(
        repo.record(
          profile: noe,
          target: const ItemFeedbackTarget('eq_001'),
          kind: FeedbackKind.errorSuspected,
          comment: 'texte libre',
        ),
        throwsStateError,
      );
      await repo.record(
        profile: awa,
        target: const ItemFeedbackTarget('eq_001'),
        kind: FeedbackKind.errorSuspected,
        comment: '  ${'x' * 400}  ',
      );
      final row =
          (await repo.find('tutor', const ItemFeedbackTarget('eq_001')))!;
      expect(row.comment, hasLength(feedbackCommentMaxLength));
      expect(await db.select(db.contentFeedback).get(), hasLength(1));
    });

    test('contraintes : un seul contenu visé, type connu', () async {
      Future<void> insert(String sql) => db.customStatement(
            'INSERT INTO content_feedback (feedback_id, profile_id, '
            'target_key, item_id, concept_id, kind, recorded_at) VALUES $sql',
          );
      for (final values in [
        "('a', 'p1', 'x', 'eq_001', 'c_eq', 'UNDERSTOOD', 0)",
        "('b', 'p1', 'x', NULL, NULL, 'UNDERSTOOD', 0)",
        "('c', 'p1', 'x', 'eq_001', NULL, 'LIKE', 0)",
      ]) {
        await expectLater(insert(values), throwsA(anything), reason: values);
      }
    });

    test('résumé du pilote : anonyme, erreurs signalées en tête', () async {
      final noe = await profile(db, 'p1');
      final awa = await profile(db, 'tutor');
      await repo.record(
        profile: noe,
        target: const ItemFeedbackTarget('eq_001'),
        kind: FeedbackKind.understood,
      );
      await repo.record(
        profile: awa,
        target: const ItemFeedbackTarget('eq_002'),
        kind: FeedbackKind.errorSuspected,
        comment: "L'étape 2\ndevrait diviser par 3.",
      );
      await repo.record(
        profile: noe,
        target: const LessonFeedbackTarget('c_eq'),
        kind: FeedbackKind.notUnderstood,
      );
      final summary = await repo.pilotSummary();
      expect(summary, contains('# Retours du pilote OmniLearn'));
      expect(summary, contains('contenus : 3 · retours : 3'));
      expect(
        summary.indexOf('`item:eq_002`'),
        lessThan(summary.indexOf('`item:eq_001`')),
      );
      expect(summary,
          contains("Commentaire (ERROR_SUSPECTED) : L'étape 2 devrait"));
      expect(summary, contains('Tranches d\'âge : MIDDLE_11_14'));
      for (final secret in ['Noé', 'Awa', 'p1', 'tutor']) {
        expect(summary, isNot(contains(secret)), reason: secret);
      }

      final dir = await Directory.systemTemp.createTemp('omni_fb_');
      addTearDown(() => dir.delete(recursive: true));
      final file = await repo.exportSummary(dir);
      expect(file.path, endsWith('.md'));
      expect(await file.readAsString(), summary);
    });

    test('suppression d\'un profil : ses retours disparaissent', () async {
      await repo.record(
        profile: await profile(db, 'p1'),
        target: const ItemFeedbackTarget('eq_001'),
        kind: FeedbackKind.understood,
      );
      await (db.delete(db.learnerProfiles)
            ..where((p) => p.profileId.equals('p1')))
          .go();
      expect(await db.select(db.contentFeedback).get(), isEmpty);
    });
  });

  group('schéma 7', () {
    test('migration v6 → v7 : table créée, données conservées', () async {
      final dir = await Directory.systemTemp.createTemp('omni_mig7_');
      addTearDown(() => dir.delete(recursive: true));
      final file = File('${dir.path}/v6.db');
      AppDatabase open() => AppDatabase(
            NativeDatabase(
              file,
              setup: (raw) => raw.execute('PRAGMA foreign_keys = ON'),
            ),
          );
      var db = open();
      await insertConcept(db, 'c_eq', 1);
      await insertStepSolverItem(db, 'eq_001', 'c_eq');
      await insertProfile(db);
      await downgradeToV6(db);
      await db.close();

      db = open();
      addTearDown(db.close);
      final version = await db.customSelect('PRAGMA user_version').getSingle();
      expect(version.data.values.single, 7);
      expect(await db.select(db.learnerProfiles).get(), hasLength(1));
      await FeedbackRepository(db, () => day).record(
        profile: await profile(db, 'p1'),
        target: const ItemFeedbackTarget('eq_001'),
        kind: FeedbackKind.understood,
      );
      expect(await db.select(db.contentFeedback).get(), hasLength(1));
    });

    group('sauvegardes .omni', () {
      const codec = OmniBackupCodec(iterations: 1000, useIsolate: false);
      DateTime now() => day;

      test('les retours font l\'aller-retour', () async {
        final source = await seeded();
        addTearDown(source.close);
        await FeedbackRepository(source, now).record(
          profile: await profile(source, 'tutor'),
          target: const LessonFeedbackTarget('c_eq'),
          kind: FeedbackKind.notUnderstood,
          comment: 'Analogie floue',
        );
        final bytes =
            await BackupService(source, codec, now).exportBytes('1357');

        final target = await seeded();
        addTearDown(target.close);
        final report =
            await BackupService(target, codec, now).importBytes(bytes, '1357');
        expect(report.restoredRows['content_feedback'], 1);
        final row = await target.select(target.contentFeedback).getSingle();
        expect(row.comment, 'Analogie floue');
        expect(row.kind, FeedbackKind.notUnderstood);
      });

      test('une sauvegarde au schéma 6 (sans retours) se restaure', () async {
        final source = await seeded();
        addTearDown(source.close);
        final bytes =
            await BackupService(source, codec, now).exportBytes('1357');
        final payload = await codec.decrypt(bytes, '1357');
        final old = await codec.encrypt({
          ...payload,
          'schemaVersion': 6,
          'tables': {...payload['tables']! as Map<String, Object?>}
            ..remove('content_feedback'),
        }, '1357');
        final target = await seeded();
        addTearDown(target.close);
        final report =
            await BackupService(target, codec, now).importBytes(old, '1357');
        expect(report.profileCount, 3);
        expect(await target.select(target.contentFeedback).get(), isEmpty);
      });
    });
  });

  group('écrans', () {
    testWidgets('fin d\'item : trois boutons, choix enregistré, pas de texte',
        (tester) async {
      final db = (await tester.runAsync(seeded))!;
      await pumpProviderScreen(
        tester,
        testOverrides(db, clock: () => day),
        LearningSessionScreen(
          profileId: 'p1',
          plan: SessionPlan(
            mode: SessionMode.practice,
            itemIds: const ['eq_001', 'eq_002'],
          ),
        ),
        viewSize: const Size(432, 1400),
      );
      // Leçon ouverte d'office avant la 1re pratique : on la termine.
      expect(find.byType(ConceptLessonScreen), findsOneWidget);
      for (final key in [
        'lesson_next',
        'lesson_reveal_step',
        'lesson_reveal_step',
        'lesson_reveal_step',
        'lesson_next',
        'lesson_finish',
      ]) {
        await tester.ensureVisible(find.byKey(Key(key)));
        await tester.tap(find.byKey(Key(key)));
        await tester.pumpAndSettle();
      }
      expect(find.byKey(const Key('feedback_bar')), findsNothing);
      await tapKey(tester, 'ss_op_sub');
      await typeNumber(tester, '5');
      await tapKey(tester, 'ss_apply');
      await tester.pumpAndSettle();
      await typeNumber(tester, '15');
      await tapKey(tester, 'ss_check');
      await tapKey(tester, 'ss_op_div');
      await typeNumber(tester, '3');
      await tapKey(tester, 'ss_apply');
      await typeNumber(tester, '5');
      await tapKey(tester, 'ss_check');
      await tester.pumpAndSettle();

      expect(find.byKey(const Key('feedback_bar')), findsOneWidget);
      expect(find.text("J'ai compris"), findsOneWidget);
      expect(find.text("Je n'ai pas compris"), findsOneWidget);
      expect(find.text("Je crois qu'il y a une erreur"), findsOneWidget);
      // Un enfant n'a jamais de champ de texte.
      expect(find.byKey(const Key('feedback_comment')), findsNothing);
      await tester
          .ensureVisible(find.byKey(const Key('feedback_NOT_UNDERSTOOD')));
      await tester.tap(find.byKey(const Key('feedback_NOT_UNDERSTOOD')));
      await tester.pumpAndSettle();
      expect(find.byKey(const Key('feedback_thanks')), findsOneWidget);
      expect(find.byKey(const Key('feedback_comment')), findsNothing);
      expect(find.byType(TextField), findsNothing);
      final row = (await tester.runAsync(
        () => db.select(db.contentFeedback).getSingle(),
      ))!;
      expect(row.kind, FeedbackKind.notUnderstood);
      expect(row.itemId, 'eq_001');

      await tapKey(tester, 'session_next');
      await tester.pumpAndSettle();
      expect(find.byKey(const Key('feedback_bar')), findsNothing);
      await unmountScreen(tester);
      await tester.runAsync(db.close);
    });

    testWidgets('fin de micro-leçon : boutons sur la dernière carte',
        (tester) async {
      final db = (await tester.runAsync(seeded))!;
      await pumpProviderScreen(
        tester,
        testOverrides(db, clock: () => day),
        const ConceptLessonScreen(profileId: 'p1', conceptId: 'c_eq'),
      );
      expect(find.byKey(const Key('feedback_bar')), findsNothing);
      Future<void> tap(String key) async {
        await tester.ensureVisible(find.byKey(Key(key)));
        await tester.tap(find.byKey(Key(key)));
        await tester.pumpAndSettle();
      }

      await tap('lesson_next');
      for (var i = 0; i < 3; i++) {
        await tap('lesson_reveal_step');
      }
      await tap('lesson_next');
      expect(find.byKey(const Key('feedback_bar')), findsOneWidget);
      await tap('feedback_UNDERSTOOD');
      final row = (await tester.runAsync(
        () => db.select(db.contentFeedback).getSingle(),
      ))!;
      expect(row.conceptId, 'c_eq');
      expect(row.kind, FeedbackKind.understood);
      await unmountScreen(tester);
      await tester.runAsync(db.close);
    });

    Future<void> pumpBar(
      WidgetTester tester,
      AppDatabase db,
      String profileId,
    ) async {
      final row = (await tester.runAsync(() => profile(db, profileId)))!;
      await pumpProviderScreen(
        tester,
        testOverrides(db, clock: () => day),
        Scaffold(
          body: FeedbackBar(
            profile: row,
            target: const ItemFeedbackTarget('eq_001'),
          ),
        ),
      );
    }

    testWidgets('profil Éveil : rien n\'est affiché', (tester) async {
      final db = (await tester.runAsync(seeded))!;
      await pumpBar(tester, db, 'early');
      expect(find.byKey(const Key('feedback_bar')), findsNothing);
      expect(find.byType(OutlinedButton), findsNothing);
      await unmountScreen(tester);
      await tester.runAsync(db.close);
    });

    testWidgets('tuteur : commentaire facultatif enregistré', (tester) async {
      final db = (await tester.runAsync(seeded))!;
      await pumpBar(tester, db, 'tutor');
      expect(find.byKey(const Key('feedback_comment')), findsNothing);
      await tester.tap(find.byKey(const Key('feedback_ERROR_SUSPECTED')));
      await tester.pumpAndSettle();
      await tester.tap(find.byKey(const Key('feedback_comment')));
      await tester.pumpAndSettle();
      await tester.enterText(
        find.byKey(const Key('feedback_comment_field')),
        'Le signe est inversé.',
      );
      await tester.tap(find.byKey(const Key('feedback_comment_save')));
      await tester.pumpAndSettle();
      expect(find.text('Le signe est inversé.'), findsOneWidget);
      final row = (await tester.runAsync(
        () => db.select(db.contentFeedback).getSingle(),
      ))!;
      expect(row.kind, FeedbackKind.errorSuspected);
      expect(row.comment, 'Le signe est inversé.');
      await unmountScreen(tester);
      await tester.runAsync(db.close);
    });

    testWidgets('cibles ≥ 48 dp et texte ×2 sans débordement', (tester) async {
      final db = (await tester.runAsync(seeded))!;
      for (final scale in [1.0, 2.0]) {
        tester.platformDispatcher.textScaleFactorTestValue = scale;
        addTearDown(tester.platformDispatcher.clearTextScaleFactorTestValue);
        final row = (await tester.runAsync(() => profile(db, 'tutor')))!;
        await pumpProviderScreen(
          tester,
          testOverrides(db, clock: () => day),
          Scaffold(
            body: SingleChildScrollView(
              child: FeedbackBar(
                profile: row,
                target: const ItemFeedbackTarget('eq_002'),
              ),
            ),
          ),
          viewSize: const Size(360, 800),
        );
        expect(tester.takeException(), isNull);
        await expectLater(tester, meetsGuideline(androidTapTargetGuideline));
        await unmountScreen(tester);
      }
      await tester.runAsync(db.close);
    });
  });
}
