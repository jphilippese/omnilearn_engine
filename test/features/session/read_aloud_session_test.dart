import 'package:flutter/material.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:omnilearn_engine/core/database/app_database.dart';
import 'package:omnilearn_engine/features/session/domain/session_plan.dart';
import 'package:omnilearn_engine/features/session/presentation/learning_session_screen.dart';

import '../../helpers/app_harness.dart';
import '../../helpers/content_fixtures.dart';
import '../../helpers/fake_speech.dart';
import '../../helpers/screen_harness.dart';
import '../../helpers/test_database.dart';
import '../../helpers/widget_helpers.dart';

void main() {
  late AppDatabase db;

  setUp(() async {
    db = openTestDatabase();
    await insertConcept(db, 'c_eq', 1);
    await insertStepSolverItem(db, 'eq_001', 'c_eq');
  });

  final plan = SessionPlan(
    mode: SessionMode.practice,
    itemIds: const ['eq_001'],
  );

  testWidgets('consigne lue à l\'ouverture puis à la demande, en français',
      (tester) async {
    await insertProfile(db);
    final speech = FakeSpeechService();
    await pumpProviderScreen(
      tester,
      testOverrides(db, speech: speech),
      LearningSessionScreen(profileId: 'p1', plan: plan),
    );
    expect(speech.texts, ['Résous trois x plus cinq égale vingt.']);
    expect(speech.spoken.single.$2, AppLocale.fr);

    await tapKey(tester, 'speak_prompt');
    expect(speech.texts, hasLength(2));

    // Indice gradué : bouton « écouter » sur chaque niveau révélé.
    await tapKey(tester, 'ss_hint');
    await tester.pumpAndSettle();
    await tapKey(tester, 'speak_hint_1');
    expect(speech.texts, hasLength(3));

    await unmountScreen(tester);
    expect(speech.stops, greaterThan(0));
    await tester.runAsync(db.close);
  });

  testWidgets('lecture désactivée pour le profil : aucun son, aucun bouton',
      (tester) async {
    await insertProfile(db, ttsEnabled: false);
    final speech = FakeSpeechService();
    await pumpProviderScreen(
      tester,
      testOverrides(db, speech: speech),
      LearningSessionScreen(profileId: 'p1', plan: plan),
    );
    expect(speech.spoken, isEmpty);
    expect(find.byIcon(Icons.volume_up_outlined), findsNothing);
    await unmountScreen(tester);
    await tester.runAsync(db.close);
  });

  testWidgets('aucune voix hors-ligne : message, jamais de voix réseau',
      (tester) async {
    await insertProfile(db, locale: AppLocale.en);
    final speech = FakeSpeechService(available: false);
    await pumpProviderScreen(
      tester,
      testOverrides(db, speech: speech),
      LearningSessionScreen(profileId: 'p1', plan: plan),
      locale: const Locale('en'),
    );
    await tapKey(tester, 'speak_prompt');
    await tester.pump();
    expect(
      find.text('No offline voice is installed for this language on this '
          'device.'),
      findsOneWidget,
    );
    await unmountScreen(tester);
    await tester.runAsync(db.close);
  });
}
