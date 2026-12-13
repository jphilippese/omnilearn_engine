import 'package:flutter/material.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:omnilearn_engine/features/parent/presentation/parent_dashboard_screen.dart';
import 'package:omnilearn_engine/features/profiles/presentation/profile_selection_screen.dart';

import '../../helpers/app_harness.dart';
import '../../helpers/content_fixtures.dart';
import '../../helpers/screen_harness.dart';
import '../../helpers/test_database.dart';

/// TP.2 — mention bêta du pilote, en EN / FR / ES, sur l'écran de choix du
/// profil (vu par toute la famille) et dans l'espace parent.
void main() {
  const texts = {
    'en': 'Pilot version: content checked by the team, teacher review in '
        'progress. Please tell us about any mistake.',
    'fr': "Version pilote : contenu vérifié par l'équipe, relecture par des "
        'enseignants en cours. Signalez-nous toute erreur.',
    'es': 'Versión piloto: contenido verificado por el equipo, revisión por '
        'docentes en curso. Avísanos de cualquier error.',
  };

  for (final MapEntry(key: code, value: text) in texts.entries) {
    for (final (name, screen) in [
      ('choix du profil', const ProfileSelectionScreen()),
      ('espace parent', const ParentDashboardScreen()),
    ]) {
      testWidgets('$name : mention bêta en $code', (tester) async {
        final db = openTestDatabase();
        await tester.runAsync(() => insertProfile(db));
        await pumpProviderScreen(
          tester,
          testOverrides(db),
          screen,
          locale: Locale(code),
        );
        final notice = find.byKey(const Key('pilot_notice'));
        await tester.scrollUntilVisible(notice, 200,
            scrollable: find.byType(Scrollable).first);
        expect(
          find.descendant(of: notice, matching: find.text(text)),
          findsOneWidget,
        );
        expect(find.bySemanticsLabel(text), findsOneWidget);
        await unmountScreen(tester);
        await tester.runAsync(db.close);
      });
    }
  }
}
