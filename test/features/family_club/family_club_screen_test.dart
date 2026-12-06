import 'package:flutter/material.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:omnilearn_engine/core/database/app_database.dart';
import 'package:omnilearn_engine/features/parent/data/parent_settings_repository.dart';
import 'package:omnilearn_engine/features/parent/presentation/parent_dashboard_screen.dart';
import 'package:omnilearn_engine/features/profiles/presentation/learner_home_screen.dart';
import 'package:omnilearn_engine/features/profiles/presentation/profile_selection_screen.dart';

import '../../helpers/app_harness.dart';
import '../../helpers/content_fixtures.dart';
import '../../helpers/screen_harness.dart';
import '../../helpers/test_database.dart';
import '../../helpers/widget_helpers.dart';

void main() {
  late AppDatabase db;
  final now = DateTime(2026, 12, 9, 18);
  var events = 0;

  Future<void> attempt(String profile, DateTime at) =>
      db.into(db.attemptEvents).insert(
            AttemptEventsCompanion.insert(
              eventId: 'e${events++}',
              profileId: profile,
              itemId: 'eq_1',
              stepId: 's2',
              submittedBlocksJson: '[]',
              isCorrect: true,
              durationMs: 1000,
              recordedAt: at.millisecondsSinceEpoch,
            ),
          );

  setUp(() async {
    db = openTestDatabase();
    await insertConcept(db, 'c_eq', 1);
    await insertStepSolverItem(db, 'eq_1', 'c_eq');
    await insertProfile(db, id: 'lea', name: 'Léa');
    await insertProfile(db, id: 'tom', name: 'Tom');
    await insertProfile(
      db,
      id: 'lou',
      name: 'Lou',
      role: LearnerRole.early,
      ageBand: AgeBand.early3to5,
      dailyLimitMinutes: 10,
    );
    await ParentSettingsRepository(db, testPinHasher, () => now)
        .setPin('2468', parentLocale: AppLocale.fr);
    for (var d = 5; d <= 9; d++) {
      await attempt('lea', DateTime(2026, 12, d, 10));
    }
  });

  tearDown(() => db.close());

  Finder keyStarting(String prefix) => find.byWidgetPredicate(
        (w) =>
            w.key is ValueKey<String> &&
            (w.key! as ValueKey<String>).value.startsWith(prefix),
      );

  testWidgets(
      'accueil partagé : défi commun, séries, mur, kudos prédéfini '
      'reçu sur l\'accueil de l\'enfant', (tester) async {
    await pumpProviderScreen(
      tester,
      testOverrides(db, clock: () => now),
      const ProfileSelectionScreen(),
    );
    await tester.scrollUntilVisible(
      find.byKey(const Key('family_challenge')),
      300,
    );
    // Une seule progression familiale (Léa : 1 item réussi cette semaine).
    expect(find.text('1 / 10 activités réussies ensemble'), findsOneWidget);
    expect(find.byKey(const Key('streak_lea')), findsOneWidget);
    expect(find.byKey(const Key('streak_tom')), findsNothing);
    expect(find.byKey(const Key('streak_lou')), findsNothing);
    expect(find.text('Léa : série de 3 jours'), findsOneWidget);

    // Kudos depuis le mur : boutons uniquement, aucun champ de texte.
    final kudos = keyStarting('kudos_streak:lea');
    await tester.scrollUntilVisible(kudos, 300);
    await tester.tap(kudos);
    await tester.pumpAndSettle();
    expect(find.byKey(const Key('kudos_sheet')), findsOneWidget);
    expect(find.byType(TextField), findsNothing);
    expect(find.byKey(const Key('kudos_from_lou')), findsNothing);
    expect(find.byKey(const Key('kudos_from_lea')), findsNothing);
    final send = find.byKey(const Key('kudos_msg_PROUD_OF_YOU'));
    expect(tester.widget<OutlinedButton>(send).onPressed, isNull);
    await tapKey(tester, 'kudos_from_tom');
    await tester.ensureVisible(send);
    await tester.pumpAndSettle();
    final haptics = recordHaptics(tester);
    await tester.tap(send);
    await tester.pumpAndSettle();
    expect(find.text('Kudos envoyé à Léa !'), findsOneWidget);
    // T7.3 : cœur affiché une fois et confirmation haptique légère.
    expect(find.byKey(const Key('kudos_sent_heart')), findsOneWidget);
    expect(haptics, ['HapticFeedbackType.lightImpact']);
    final row = await db.select(db.kudos).getSingle();
    expect(
      (row.fromProfileId, row.toProfileId, row.message),
      ('tom', 'lea', KudosMessage.proudOfYou),
    );
    await unmountScreen(tester);

    // Léa le voit sur son accueil, puis remercie.
    await pumpProviderScreen(
      tester,
      testOverrides(db, clock: () => now),
      const LearnerHomeScreen(profileId: 'lea'),
    );
    expect(find.byKey(const Key('kudos_inbox')), findsOneWidget);
    // T7.2 : l'emoji du kudos est affiché à part, en pastille.
    expect(find.text('Tom : Quelle fierté !'), findsOneWidget);
    expect(find.text('🌟'), findsOneWidget);
    await tapKey(tester, 'kudos_thanks');
    await tester.pumpAndSettle();
    expect(find.byKey(const Key('kudos_inbox')), findsNothing);
    await unmountScreen(tester);

    // Profil Éveil : pas de Club.
    await pumpProviderScreen(
      tester,
      testOverrides(db, clock: () => now),
      const LearnerHomeScreen(profileId: 'lou'),
    );
    expect(find.byKey(const Key('kudos_inbox')), findsNothing);
    await unmountScreen(tester);
  });

  testWidgets('espace parent : objectif du défi par pas, sans saisie libre',
      (tester) async {
    await pumpProviderScreen(
      tester,
      testOverrides(db, clock: () => now),
      const ParentDashboardScreen(),
    );
    expect(find.text('10 activités'), findsOneWidget);
    await tapKey(tester, 'family_goal_more');
    await tester.pumpAndSettle();
    expect(find.text('15 activités'), findsOneWidget);
    expect(
      (await db.select(db.parentSettings).getSingle()).weeklyFamilyGoal,
      15,
    );
    for (var i = 0; i < 3; i++) {
      await tapKey(tester, 'family_goal_less');
      await tester.pumpAndSettle();
    }
    expect(find.text('5 activités'), findsOneWidget);
    expect(
      tester
          .widget<IconButton>(find.byKey(const Key('family_goal_less')))
          .onPressed,
      isNull,
    );
    await unmountScreen(tester);
  });
}
