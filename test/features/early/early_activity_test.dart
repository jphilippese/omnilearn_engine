import 'dart:math';

import 'package:flutter/material.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:omnilearn_engine/core/database/app_database.dart';
import 'package:omnilearn_engine/features/early/domain/early_activity.dart';
import 'package:omnilearn_engine/features/early/presentation/early_activity_screen.dart';
import 'package:omnilearn_engine/features/profiles/presentation/learner_home_screen.dart';
import 'package:omnilearn_engine/features/session/app_session.dart';

import '../../helpers/app_harness.dart';
import '../../helpers/content_fixtures.dart';
import '../../helpers/fake_speech.dart';
import '../../helpers/screen_harness.dart';
import '../../helpers/test_database.dart';
import '../../helpers/widget_helpers.dart';

void main() {
  group('générateur', () {
    test('compter : 1 à 10, trois choix distincts dont la réponse', () {
      final gen = EarlyActivityGenerator(Random(1));
      for (var i = 0; i < 200; i++) {
        final r = gen.count();
        expect(r.count, inInclusiveRange(1, 10));
        expect(r.choices.toSet(), hasLength(3));
        expect(r.choices, contains(r.count));
        expect(r.choices.every((c) => c >= 1 && c <= 10), isTrue);
      }
    });

    test('comparer : plus / moins / autant', () {
      expect(
        const CompareRound(
          left: 5,
          right: 3,
          question: CompareQuestion.more,
          shape: EarlyShape.apple,
        ).answer,
        CompareAnswer.left,
      );
      expect(
        const CompareRound(
          left: 5,
          right: 3,
          question: CompareQuestion.fewer,
          shape: EarlyShape.apple,
        ).answer,
        CompareAnswer.right,
      );
      expect(
        const CompareRound(
          left: 4,
          right: 4,
          question: CompareQuestion.fewer,
          shape: EarlyShape.star,
        ).answer,
        CompareAnswer.same,
      );
      final gen = EarlyActivityGenerator(Random(2));
      final rounds = [for (var i = 0; i < 300; i++) gen.compare()];
      expect(rounds.any((r) => r.answer == CompareAnswer.same), isTrue);
      expect(rounds.every((r) => r.left <= 8 && r.right <= 8), isTrue);
    });

    test('trier : un seul critère varie, les deux paniers servent', () {
      final gen = EarlyActivityGenerator(Random(3));
      for (var i = 0; i < 200; i++) {
        final r = gen.sort();
        expect(r.objects.length, inInclusiveRange(4, 6));
        expect({for (final o in r.objects) r.basketFor(o)}, {0, 1});
        expect({for (final o in r.objects) o.shape}, hasLength(1));
        if (r.criterion == SortCriterion.size) {
          expect({for (final o in r.objects) o.color}, {EarlyColor.red});
        } else {
          expect({for (final o in r.objects) o.size}, {EarlySize.big});
        }
      }
    });

    test('limite de séance plafonnée à 10 min', () {
      expect(earlySessionLimit(10), const Duration(minutes: 10));
      expect(earlySessionLimit(5), const Duration(minutes: 5));
      expect(earlySessionLimit(60), const Duration(minutes: 10));
    });
  });

  group('écrans', () {
    late AppDatabase db;

    setUp(() async {
      db = openTestDatabase();
      await insertProfile(
        db,
        name: 'Lou',
        role: LearnerRole.early,
        ageBand: AgeBand.early3to5,
        dailyLimitMinutes: 10,
      );
    });

    Future<void> expectNothingRecorded() async {
      expect(await db.select(db.attemptEvents).get(), isEmpty);
      expect(await db.select(db.reviewStates).get(), isEmpty);
      expect(await db.select(db.activeSessionSnapshots).get(), isEmpty);
    }

    Future<FakeSpeechService> pumpActivity(
      WidgetTester tester,
      EarlyActivityKind kind,
      int seed,
    ) async {
      final speech = FakeSpeechService();
      await pumpProviderScreen(
        tester,
        [
          ...testOverrides(db, speech: speech),
          earlyRandomProvider.overrideWithValue(Random(seed)),
        ],
        EarlyActivityScreen(profileId: 'p1', kind: kind),
      );
      return speech;
    }

    testWidgets('accueil Éveil : trois activités accompagnées', (tester) async {
      await pumpProviderScreen(
        tester,
        [
          ...testOverrides(db),
          activeProfileIdProvider.overrideWith((ref) => 'p1'),
        ],
        const LearnerHomeScreen(profileId: 'p1'),
      );
      for (final kind in EarlyActivityKind.values) {
        expect(find.byKey(Key('early_${kind.name}')), findsOneWidget);
      }
      expect(find.byKey(const Key('early_with_adult')), findsOneWidget);
      await tapKey(tester, 'early_count');
      await tester.pumpAndSettle();
      expect(find.byKey(const Key('early_count_objects')), findsOneWidget);
      await unmountScreen(tester);
      await tester.runAsync(db.close);
    });

    testWidgets('compter : retour bienveillant, consigne lue, rien écrit',
        (tester) async {
      final round = EarlyActivityGenerator(Random(7)).count();
      final speech = await pumpActivity(tester, EarlyActivityKind.count, 7);
      expect(speech.texts.first, startsWith('Combien y en a-t-il'));

      final wrong = round.choices.firstWhere((c) => c != round.count);
      await tapKey(tester, 'early_choice_$wrong');
      expect(find.byKey(const Key('early_retry')), findsOneWidget);
      await tapKey(tester, 'early_choice_${round.count}');
      expect(find.byKey(const Key('early_success')), findsOneWidget);
      expect(speech.texts.last, 'Bravo !');
      await tapKey(tester, 'early_next');
      expect(find.byKey(const Key('early_success')), findsNothing);

      await unmountScreen(tester);
      await expectNothingRecorded();
      await tester.runAsync(db.close);
    });

    testWidgets('comparer : toucher le bon groupe', (tester) async {
      final round = EarlyActivityGenerator(Random(11)).compare();
      await pumpActivity(tester, EarlyActivityKind.compare, 11);
      await tapKey(tester, 'early_${round.answer.name}');
      expect(find.byKey(const Key('early_success')), findsOneWidget);
      await unmountScreen(tester);
      await expectNothingRecorded();
      await tester.runAsync(db.close);
    });

    testWidgets('trier : objet puis panier, jusqu\'au dernier', (tester) async {
      final round = EarlyActivityGenerator(Random(5)).sort();
      await pumpActivity(tester, EarlyActivityKind.sort, 5);
      // Panier touché sans objet choisi : on explique le geste.
      await tapKey(tester, 'early_basket_0');
      expect(find.text("Touche d'abord un objet, puis un panier."),
          findsOneWidget);
      // Mauvais panier puis bon panier.
      final first = round.objects.first;
      await tapKey(tester, 'early_obj_${first.id}');
      await tapKey(tester, 'early_basket_${1 - round.basketFor(first)}');
      expect(find.text('Presque ! Essaie encore.'), findsOneWidget);
      for (final o in round.objects) {
        await tapKey(tester, 'early_obj_${o.id}');
        await tapKey(tester, 'early_basket_${round.basketFor(o)}');
      }
      expect(find.byKey(const Key('early_success')), findsOneWidget);
      await unmountScreen(tester);
      await expectNothingRecorded();
      await tester.runAsync(db.close);
    });

    testWidgets('arrêt automatique à 10 minutes', (tester) async {
      await pumpActivity(tester, EarlyActivityKind.count, 1);
      await tester.pump(const Duration(minutes: 9, seconds: 59));
      expect(find.byKey(const Key('early_over')), findsNothing);
      await tester.pump(const Duration(seconds: 1));
      await tester.pump();
      expect(find.byKey(const Key('early_over')), findsOneWidget);
      expect(find.byKey(const Key('early_choice_1')), findsNothing);
      await unmountScreen(tester);
      await expectNothingRecorded();
      await tester.runAsync(db.close);
    });
  });
}
