import 'package:flutter/material.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:omnilearn_engine/core/database/app_database.dart';

import '../helpers/app_harness.dart';
import '../helpers/test_database.dart';

void main() {
  late AppDatabase db;

  setUp(() => db = openTestDatabase());

  /// Premier lancement : choix du Mode Famille, puis création du PIN.
  Future<void> createPinAndOpenDashboard(WidgetTester tester) async {
    await tester.tap(find.byKey(const Key('mode_family')));
    await tester.pumpAndSettle();
    expect(find.text('Crée un code PIN parent à 4 chiffres'), findsOneWidget);
    await enterPin(tester, '1234');
    expect(find.text('Confirme le code PIN parent'), findsOneWidget);
    await enterPin(tester, '1234');
    expect(find.byKey(const Key('add_profile')), findsOneWidget);
  }

  Future<void> addProfile(
    WidgetTester tester,
    String name, {
    String learningLocaleLabel = 'Français',
  }) async {
    await tester.tap(find.byKey(const Key('add_profile')));
    await tester.pumpAndSettle();
    await tester.enterText(find.byKey(const Key('display_name')), name);
    await tester.tap(find.byKey(const Key('avatar_owl')));
    await tester.tap(
      find.descendant(
        of: find.byKey(const Key('learning_locale')),
        matching: find.text(learningLocaleLabel),
      ),
    );
    await tester.pumpAndSettle();
    final save = find.byKey(const Key('save_profile'));
    await tester.tap(save);
    await tester.pumpAndSettle();
  }

  testWidgets('premier lancement : choix du mode, en langue appareil',
      (tester) async {
    await pumpOmniLearn(tester, db);
    expect(find.text('Bienvenue dans OmniLearn'), findsOneWidget);
    for (final key in ['mode_family', 'mode_solo', 'mode_classroom']) {
      expect(find.byKey(Key(key)), findsOneWidget);
    }
    expect(find.byKey(const Key('open_parent_area')), findsNothing);
    await disposeOmniLearn(tester, db);
  });

  testWidgets('Mode Famille : retour arrière depuis le PIN = choix du mode',
      (tester) async {
    await pumpOmniLearn(tester, db);
    await tester.tap(find.byKey(const Key('mode_family')));
    await tester.pumpAndSettle();
    // `pageBack` cherche l'infobulle anglaise « Back » : interface en français.
    await tester.tap(find.byType(BackButton));
    await tester.pumpAndSettle();
    expect(find.byKey(const Key('mode_family')), findsOneWidget);
    expect(await db.select(db.appSettings).get(), isEmpty);

    await createPinAndOpenDashboard(tester);
    expect(
      (await db.select(db.appSettings).getSingle()).usageMode,
      UsageMode.family,
    );
    await tester.tap(find.byKey(const Key('lock_parent')));
    await tester.pumpAndSettle();
    expect(find.byKey(const Key('no_profiles')), findsOneWidget);
    expect(find.text('Espace parent'), findsOneWidget);
    await disposeOmniLearn(tester, db);
  });

  testWidgets(
      'création du PIN, d\'un profil anglophone et langues indépendantes',
      (tester) async {
    await pumpOmniLearn(tester, db);
    await createPinAndOpenDashboard(tester);
    await addProfile(tester, 'Léa', learningLocaleLabel: 'English');

    expect(find.text('Léa'), findsOneWidget);
    // Retour à l'accueil : verrouillage de l'espace parent.
    await tester.tap(find.byKey(const Key('lock_parent')));
    await tester.pumpAndSettle();
    expect(find.text('Qui apprend aujourd\'hui ?'), findsOneWidget);

    // Le profil de l'enfant s'ouvre dans SA langue (anglais).
    await tester.tap(find.text('Léa'));
    await tester.pumpAndSettle();
    expect(find.text('Hello Léa!'), findsOneWidget);

    // Retour : l'interface repasse dans la langue du parent (français).
    await tester.tap(find.byKey(const Key('back_to_profiles')));
    await tester.pumpAndSettle();
    expect(find.text('Qui apprend aujourd\'hui ?'), findsOneWidget);

    final stored = await db.select(db.learnerProfiles).getSingle();
    expect(stored.learningLocale, AppLocale.en);
    expect(stored.decimalSeparator, DecimalSeparator.dot);
    expect(stored.avatarId, 'owl');
    await disposeOmniLearn(tester, db);
  });

  testWidgets('basculement dynamique FR -> EN de la langue parent',
      (tester) async {
    await pumpOmniLearn(tester, db);
    await createPinAndOpenDashboard(tester);
    expect(find.text('Langue du parent'), findsOneWidget);

    await tester.tap(
      find.descendant(
        of: find.byKey(const Key('parent_locale')),
        matching: find.text('English'),
      ),
    );
    await tester.pumpAndSettle();
    expect(find.text('Parent language'), findsOneWidget);
    expect(find.text('Add a profile'), findsOneWidget);
    await disposeOmniLearn(tester, db);
  });

  testWidgets('PIN erroné refusé, bon PIN accepté', (tester) async {
    await pumpOmniLearn(tester, db);
    await createPinAndOpenDashboard(tester);
    await tester.tap(find.byKey(const Key('lock_parent')));
    await tester.pumpAndSettle();

    await tester.tap(find.byKey(const Key('open_parent_area')));
    await tester.pumpAndSettle();
    expect(find.text('Saisis le code PIN parent'), findsOneWidget);
    await enterPin(tester, '9999');
    expect(find.text('Code PIN incorrect'), findsOneWidget);
    expect(find.byKey(const Key('add_profile')), findsNothing);

    await enterPin(tester, '1234');
    expect(find.byKey(const Key('add_profile')), findsOneWidget);
    await disposeOmniLearn(tester, db);
  });

  testWidgets('modification puis suppression d\'un profil', (tester) async {
    await pumpOmniLearn(tester, db);
    await createPinAndOpenDashboard(tester);
    await addProfile(tester, 'Noé');

    await tester.tap(find.text('Noé'));
    await tester.pumpAndSettle();
    await tester.enterText(find.byKey(const Key('display_name')), 'Noé L.');
    final save = find.byKey(const Key('save_profile'));
    await tester.tap(save);
    await tester.pumpAndSettle();
    expect(find.text('Noé L.'), findsOneWidget);

    final id = (await db.select(db.learnerProfiles).getSingle()).profileId;
    await tester.tap(find.byKey(Key('delete_$id')));
    await tester.pumpAndSettle();
    await tester.tap(find.byKey(const Key('confirm_delete')));
    await tester.pumpAndSettle();
    expect(find.text('Noé L.'), findsNothing);
    expect(await db.select(db.learnerProfiles).get(), isEmpty);
    await disposeOmniLearn(tester, db);
  });

  testWidgets('un nom vide affiche une erreur et n\'enregistre rien',
      (tester) async {
    await pumpOmniLearn(tester, db);
    await createPinAndOpenDashboard(tester);
    await tester.tap(find.byKey(const Key('add_profile')));
    await tester.pumpAndSettle();
    final save = find.byKey(const Key('save_profile'));
    await tester.tap(save);
    await tester.pumpAndSettle();
    expect(
      find.text('Saisis un prénom ou un pseudo (30 caractères max).'),
      findsOneWidget,
    );
    expect(await db.select(db.learnerProfiles).get(), isEmpty);
    await disposeOmniLearn(tester, db);
  });
}
