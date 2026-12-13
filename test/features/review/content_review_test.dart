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

/// Seed tel que livré (revenu en draft le 13 déc. 2026, TP.1).
final seedCurriculumText = File(SeedAssets.curriculum).readAsStringSync();

/// Même seed en brouillon : les tests de signature partent d'un contenu non
/// relu, indépendamment des relectures déjà faites par Philippe.
final curriculumText = () {
  final json = ContentReview.decode(seedCurriculumText);
  for (final item in (json['items']! as List).cast<Map<String, Object?>>()) {
    item
      ..['reviewStatus'] = ReviewStatus.draft.code
      ..remove('reviewer');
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
          contains('Concepts : 1 · items : 6 (brouillons : 6, vérifiés par '
              'le fondateur : 0, relus par un enseignant : 0)'));
      expect(one, contains('· brouillon'));
      expect(one, isNot(contains('equation_balancing')));
      expect(() => ContentReview.report(seed, conceptId: 'nope'),
          throwsFormatException);
    });

    test('signature par item et par concept, traçabilité, seed toujours valide',
        () {
      final original = ContentReview.decode(curriculumText);
      final result = ContentReview.signItems(
        original,
        level: ReviewStatus.founderChecked,
        reviewer: '  Philippe Segoulin ',
        date: day,
        itemIds: {'eq_one_step_001'},
        conceptIds: {'equation_balancing'},
      );
      expect(result.signed, hasLength(7));
      expect(result.signed, contains('eq_one_step_001'));
      final seed = parse(result.document);
      final checked = seed.items
          .where((i) => i.reviewStatus == ReviewStatus.founderChecked)
          .toList();
      expect(checked.map((i) => i.itemId).toSet(), result.signed.toSet());
      expect(
        seed.itemReviewers['eq_one_step_001'],
        'Philippe Segoulin (2026-12-06)',
      );
      // La source reste celle du contenu (aucune trace ajoutée).
      expect(checked.first.sourceReference, isNot(contains('relu')));
      final report = ContentReview.report(seed, conceptId: 'eq_one_step');
      expect(
        report,
        contains('vérifié par le fondateur — Philippe Segoulin (2026-12-06)'),
      );
      // L'original n'est pas modifié ; une 2ᵉ signature ne double rien.
      expect(ContentReview.encode(original), curriculumText);
      final again = ContentReview.signItems(
        result.document,
        level: ReviewStatus.founderChecked,
        reviewer: 'Autre',
        date: day,
        itemIds: {'eq_one_step_001'},
      );
      expect(again.signed, isEmpty);
      expect(again.alreadySigned, ['eq_one_step_001']);

      // Un enseignant relit ensuite, avec son accord ; jamais de retour
      // en arrière.
      final expert = ContentReview.signItems(
        result.document,
        level: ReviewStatus.expertReviewed,
        reviewer: 'Mme Ndiaye',
        date: DateTime(2026, 12, 20),
        consent: true,
        itemIds: {'eq_one_step_001'},
      );
      expect(expert.signed, ['eq_one_step_001']);
      final downgrade = ContentReview.signItems(
        expert.document,
        level: ReviewStatus.founderChecked,
        reviewer: 'Philippe Segoulin',
        date: day,
        itemIds: {'eq_one_step_001'},
      );
      expect(downgrade.alreadySigned, ['eq_one_step_001']);
      expect(
        parse(downgrade.document).itemReviewers['eq_one_step_001'],
        'Mme Ndiaye, enseignant (2026-12-20, accord donné)',
      );

      // Confirmation en bloc (--all).
      final all = ContentReview.signItems(
        original,
        level: ReviewStatus.founderChecked,
        reviewer: 'Philippe Segoulin',
        date: day,
        all: true,
      );
      expect(all.signed, hasLength(seed.items.length));
    });

    test('refus : relecteur absent, rien de désigné, identifiant inconnu', () {
      final doc = ContentReview.decode(curriculumText);
      const founder = ReviewStatus.founderChecked;
      expect(
        () => ContentReview.signItems(doc,
            level: founder,
            reviewer: ' ',
            date: day,
            itemIds: {'eq_one_step_001'}),
        throwsFormatException,
      );
      expect(
        () => ContentReview.signItems(doc,
            level: founder, reviewer: 'Marie', date: day),
        throwsFormatException,
      );
      expect(
        () => ContentReview.signItems(doc,
            level: founder, reviewer: 'Marie', date: day, itemIds: {'inconnu'}),
        throwsFormatException,
      );
      // Enseignant sans accord, ou niveau draft : refusés.
      expect(
        () => ContentReview.signItems(doc,
            level: ReviewStatus.expertReviewed,
            reviewer: 'Marie',
            date: day,
            itemIds: {'eq_one_step_001'}),
        throwsFormatException,
      );
      expect(
        () => ContentReview.signItems(doc,
            level: ReviewStatus.draft,
            reviewer: 'Marie',
            date: day,
            itemIds: {'eq_one_step_001'}),
        throwsFormatException,
      );
    });

    test('glossaire : l\'espagnol n\'est servi qu\'une fois relu', () {
      GlossaryEntry? es(SeedBundle seed) => GlossaryTranslations.decode(
            seed.glossary
                .firstWhere((g) => g.termId == 'fraction')
                .translationsJson,
          ).forLocale(AppLocale.es, allowDraft: true);

      final before = parse(ContentReview.decode(curriculumText));
      expect(es(before)!.title, 'Fraction', reason: 'repli anglais');

      final result = ContentReview.signGlossary(
        ContentReview.decode(glossaryText),
        level: ReviewStatus.expertReviewed,
        reviewer: 'Lucía García',
        date: day,
        consent: true,
        locale: AppLocale.es,
        termIds: {'fraction'},
      );
      expect(result.signed, ['fraction']);
      final after =
          parse(ContentReview.decode(curriculumText), result.document);
      expect(es(after)!.title, 'Fracción');
      expect(es(after)!.status, ReviewStatus.expertReviewed);
      expect(
        es(after)!.reviewer,
        'Lucía García, enseignant (2026-12-06, accord donné)',
      );
    });
  });

  group('fiches de relecture (TP.5)', () {
    test('une fiche par concept + index, sans rien signer', () {
      final seed = parse(ContentReview.decode(curriculumText));
      final sheets = ContentReview.sheets(seed);
      expect(sheets.keys, contains('README.md'));
      expect(sheets.length, seed.concepts.length + 1);
      final sheet = sheets['86_stoichiometry.md']!;
      expect(sheet, startsWith('# Fiche de relecture — 86 · `stoichiometry`'));
      expect(sheet, contains('Elle ne signe rien'));
      expect(sheet, contains('**Chimie (TP.4)**'));
      expect(
        sheet,
        contains('sign --level founder --reviewer "Philippe Segoulin" '
            '--date AAAA-MM-JJ --concept stoichiometry'),
      );
      expect(sheet, contains('--concept stoichiometry --consent'));
      // Le contenu du rapport, titres abaissés d'un niveau.
      expect(sheet, contains('\n### 86 · `stoichiometry`'));
      expect(sheet, contains('\n#### Micro-leçon · brouillon'));
      expect(sheets['90_sat_rates.md'], contains('Servi en release dès'));
      expect(sheets['README.md'],
          contains('[`stoichiometry`](86_stoichiometry.md)'));
      // Générer les fiches ne modifie pas le contenu.
      expect(
        ContentReview.encode(ContentReview.decode(curriculumText)),
        curriculumText,
      );
    });
  });

  group('production', () {
    test('un build release ne sert que founder_checked et expert_reviewed',
        () async {
      final founder = ContentReview.signItems(
        ContentReview.decode(curriculumText),
        level: ReviewStatus.founderChecked,
        reviewer: 'Philippe',
        date: day,
        conceptIds: {'eq_one_step'},
      );
      final signed = ContentReview.signItems(
        founder.document,
        level: ReviewStatus.expertReviewed,
        reviewer: 'Marie',
        date: day,
        consent: true,
        itemIds: {'eq_one_step_001'},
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
            .map((i) => i.reviewStatus)
            .toSet(),
        {ReviewStatus.founderChecked, ReviewStatus.expertReviewed},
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
