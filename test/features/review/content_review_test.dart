import 'dart:io';

import 'package:flutter/material.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:omnilearn_engine/core/content/glossary.dart';
import 'package:omnilearn_engine/core/content/review/content_review.dart';
import 'package:omnilearn_engine/core/content/seed/seed_bundle.dart';
import 'package:omnilearn_engine/core/content/seed/seed_importer.dart';
import 'package:omnilearn_engine/core/database/app_database.dart';
import 'package:omnilearn_engine/features/parent/presentation/parent_dashboard_screen.dart';
import 'package:omnilearn_engine/features/review/data/review_repository.dart';
import 'package:omnilearn_engine/features/review/presentation/review_preview_screen.dart';
import 'package:omnilearn_engine/features/session/data/learning_repository.dart';

import '../../helpers/app_harness.dart';
import '../../helpers/screen_harness.dart';
import '../../helpers/test_database.dart';

/// Seed tel que livré (signé pour le pilote depuis le commit 2035ab6).
final seedCurriculumText = File(SeedAssets.curriculum).readAsStringSync();

/// Même seed remis en brouillon : les tests de signature partent d'un
/// contenu non relu, indépendamment de l'état des assets.
final curriculumText = () {
  final json = ContentReview.decode(seedCurriculumText);
  for (final item in (json['items']! as List).cast<Map<String, Object?>>()) {
    item['reviewStatus'] = ReviewStatus.draft.code;
    item['source'] = '${item['source']}'.split(' · relu par ').first;
  }
  return ContentReview.encode(json);
}();
final glossaryText = File(SeedAssets.glossary).readAsStringSync();
final day = DateTime(2026, 12, 6);

SeedBundle parse(Map<String, Object?> curriculum,
        [Map<String, Object?>? glossary]) =>
    SeedBundle.parse(
      curriculumJson: ContentReview.encode(curriculum),
      glossaryJson:
          glossary == null ? glossaryText : ContentReview.encode(glossary),
    );

void main() {
  group('rapport et signature', () {
    test('réencodage identique octet pour octet (diffs minimaux)', () {
      expect(
        ContentReview.encode(ContentReview.decode(seedCurriculumText)),
        seedCurriculumText,
      );
      expect(
        ContentReview.encode(ContentReview.decode(glossaryText)),
        glossaryText,
      );
    });

    test('rapport : consignes EN/FR/ES, réponses calculées, cases à cocher',
        () {
      final seed = SeedBundle.parse(
        curriculumJson: curriculumText,
        glossaryJson: glossaryText,
      );
      final full = ContentReview.report(seed);
      expect(full, contains('# Rapport de relecture du contenu OmniLearn'));
      expect('- [ ] Approuvé'.allMatches(full).length, seed.items.length);
      for (final answer in [
        'Réponse attendue : **2 H2 + O2 → 2 H2O**',
        'Réponse attendue : **n = m / M**',
        'Réponse attendue : **x = 13**',
      ]) {
        expect(full, contains(answer));
      }
      expect(full, contains('Étape s1 : + 4 → 13'));
      expect(full, contains('Erreur type `MC_INVERTED_FORMULA`'));

      final one = ContentReview.report(seed, conceptId: 'formula_rearrange');
      expect(
          one,
          contains('Concepts : 1 · items : 6 (signés : 0, '
              'brouillons : 6)'));
      expect(one, isNot(contains('equation_balancing')));
      expect(() => ContentReview.report(seed, conceptId: 'nope'),
          throwsFormatException);
    });

    test('signature par item et par concept, traçabilité, seed toujours valide',
        () {
      final original = ContentReview.decode(curriculumText);
      final result = ContentReview.signItems(
        original,
        reviewer: '  Marie Dupont ',
        date: day,
        itemIds: {'eq_one_step_001'},
        conceptIds: {'equation_balancing'},
      );
      expect(result.signed, hasLength(7));
      expect(result.signed, contains('eq_one_step_001'));
      final seed = parse(result.document);
      final signed = seed.items
          .where((i) => i.reviewStatus == ReviewStatus.signed)
          .toList();
      expect(signed.map((i) => i.itemId).toSet(), result.signed.toSet());
      expect(
        signed.first.sourceReference,
        endsWith(' · relu par Marie Dupont le 2026-12-06'),
      );
      // L'original n'est pas modifié ; une 2ᵉ signature ne double rien.
      expect(ContentReview.encode(original), curriculumText);
      final again = ContentReview.signItems(
        result.document,
        reviewer: 'Autre',
        date: day,
        itemIds: {'eq_one_step_001'},
      );
      expect(again.signed, isEmpty);
      expect(again.alreadySigned, ['eq_one_step_001']);
    });

    test('refus : relecteur absent, rien de désigné, identifiant inconnu', () {
      final doc = ContentReview.decode(curriculumText);
      expect(
        () => ContentReview.signItems(doc,
            reviewer: ' ', date: day, itemIds: {'eq_one_step_001'}),
        throwsFormatException,
      );
      expect(
        () => ContentReview.signItems(doc, reviewer: 'Marie', date: day),
        throwsFormatException,
      );
      expect(
        () => ContentReview.signItems(doc,
            reviewer: 'Marie', date: day, itemIds: {'inconnu'}),
        throwsFormatException,
      );
    });

    test('glossaire : l\'espagnol n\'est servi qu\'une fois relu', () {
      GlossaryEntry es(SeedBundle seed) => GlossaryTranslations.decode(
            seed.glossary
                .firstWhere((g) => g.termId == 'fraction')
                .translationsJson,
          ).forLocale(AppLocale.es);

      final before = parse(ContentReview.decode(curriculumText));
      expect(es(before).title, 'Fraction', reason: 'repli anglais');

      final result = ContentReview.signGlossary(
        ContentReview.decode(glossaryText),
        reviewer: 'Lucía García',
        date: day,
        locale: AppLocale.es,
        termIds: {'fraction'},
      );
      expect(result.signed, ['fraction']);
      final after =
          parse(ContentReview.decode(curriculumText), result.document);
      expect(es(after).title, 'Fracción');
      expect(es(after).reviewer, 'Lucía García (2026-12-06)');
    });
  });

  group('production', () {
    test('un build release ne sert que les items signés', () async {
      final signed = ContentReview.signItems(
        ContentReview.decode(curriculumText),
        reviewer: 'Marie',
        date: day,
        conceptIds: {'eq_one_step'},
      );
      final db = openTestDatabase();
      addTearDown(db.close);
      await SeedImporter(db).import(parse(signed.document));
      final release = LearningRepository(
        db,
        () => day,
        allowDraftContent: false,
      );
      final debug = LearningRepository(db, () => day);
      expect(
        (await release.playableItems('eq_one_step')).map((i) => i.itemId),
        isNotEmpty,
      );
      expect(await release.playableItems('eq_two_step'), isEmpty);
      expect(await debug.playableItems('eq_two_step'), isNotEmpty);
      expect(
        (await release.playableItems('eq_one_step'))
            .every((i) => i.reviewStatus == ReviewStatus.signed),
        isTrue,
      );
    });
  });

  group('aperçu relecteur', () {
    late AppDatabase db;

    setUp(() async {
      db = openTestDatabase();
      await SeedImporter(db).import(
        SeedBundle.parse(
          curriculumJson: curriculumText,
          glossaryJson: glossaryText,
        ),
      );
    });

    testWidgets('joue un brouillon dans chaque langue sans rien enregistrer',
        (tester) async {
      await pumpProviderScreen(
        tester,
        testOverrides(db),
        const ReviewPreviewScreen(),
      );
      final tile = find.byKey(const Key('review_item_balance_pre'));
      await tester.scrollUntilVisible(
        tile,
        1000,
        scrollable: find.descendant(
          of: find.byKey(const Key('review_list')),
          matching: find.byType(Scrollable),
        ),
      );
      expect(
        find.descendant(of: tile, matching: find.text('brouillon')),
        findsOneWidget,
      );
      await tester.tap(tile);
      await tester.pumpAndSettle();
      expect(find.text('Équilibre : H2 + O2 → H2O'), findsOneWidget);
      expect(find.text('Réponse attendue : 2 H2 + O2 → 2 H2O'), findsOneWidget);

      await tester.tap(find.byKey(const Key('review_lang_en')));
      await tester.pumpAndSettle();
      expect(find.text('Balance: H2 + O2 → H2O'), findsOneWidget);
      expect(find.text('Balance the equation: adjust the coefficients.'),
          findsOneWidget);

      await tester.tap(find.byKey(const Key('db_check')));
      await tester.pumpAndSettle();
      expect(find.text('Dernière réponse : fausse'), findsOneWidget);
      expect(await tester.runAsync(() => db.select(db.attemptEvents).get()),
          isEmpty);
      await unmountScreen(tester);
      await tester.runAsync(db.close);
    });

    testWidgets('bouton présent en debug, absent en release', (tester) async {
      for (final enabled in [true, false]) {
        await pumpProviderScreen(
          tester,
          [
            ...testOverrides(db),
            reviewPreviewEnabledProvider.overrideWithValue(enabled),
          ],
          const ParentDashboardScreen(),
        );
        expect(
          find.byKey(const Key('open_review_preview')),
          enabled ? findsOneWidget : findsNothing,
        );
        await unmountScreen(tester);
      }
      await tester.runAsync(db.close);
    });
  });
}
