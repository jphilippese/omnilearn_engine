import 'package:flutter/material.dart';
import 'package:flutter/services.dart';
import 'package:flutter_localizations/flutter_localizations.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:omnilearn_engine/core/l10n/l10n.dart';

/// Application minimale localisée pour tester un gabarit isolé.
Widget localizedApp(Widget child, {Locale locale = const Locale('fr')}) =>
    MaterialApp(
      locale: locale,
      supportedLocales: AppLocalizations.supportedLocales,
      localizationsDelegates: const [
        AppLocalizations.delegate,
        GlobalMaterialLocalizations.delegate,
        GlobalWidgetsLocalizations.delegate,
        GlobalCupertinoLocalizations.delegate,
      ],
      home: Scaffold(
        body: SingleChildScrollView(
          padding: const EdgeInsets.all(16),
          child: child,
        ),
      ),
    );

Future<void> tapKey(WidgetTester tester, String key) async {
  await tester.ensureVisible(find.byKey(Key(key)));
  await tester.tap(find.byKey(Key(key)));
  await tester.pump();
}

/// Saisit une écriture canonique au clavier (`.` = séparateur, `-` = signe).
Future<void> typeNumber(WidgetTester tester, String canonical) async {
  for (final c in canonical.split('')) {
    await tapKey(
      tester,
      switch (c) {
        '.' => 'kp_decimal',
        '/' => 'kp_fraction',
        '-' => 'kp_sign',
        _ => 'kp_$c',
      },
    );
  }
}

/// Parcourt la micro-leçon ouverte (3 cartes, exemple entièrement révélé)
/// puis appuie sur le bouton final (« Passer à la pratique »).
Future<void> finishLesson(WidgetTester tester) async {
  Future<void> tap(String key) async {
    await tester.ensureVisible(find.byKey(Key(key)));
    await tester.tap(find.byKey(Key(key)));
    await tester.pumpAndSettle();
  }

  await tap('lesson_next');
  while (find.byKey(const Key('lesson_reveal_step')).evaluate().isNotEmpty) {
    await tap('lesson_reveal_step');
  }
  await tap('lesson_next');
  await tap('lesson_finish');
}

/// Enregistre les retours haptiques demandés pendant le test (T7.3).
List<String> recordHaptics(WidgetTester tester) {
  final calls = <String>[];
  tester.binding.defaultBinaryMessenger.setMockMethodCallHandler(
    SystemChannels.platform,
    (call) async {
      if (call.method == 'HapticFeedback.vibrate') {
        calls.add(call.arguments as String);
      }
      return null;
    },
  );
  addTearDown(
    () => tester.binding.defaultBinaryMessenger
        .setMockMethodCallHandler(SystemChannels.platform, null),
  );
  return calls;
}
