import 'package:flutter/material.dart';
import 'package:flutter_localizations/flutter_localizations.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:omnilearn_engine/core/l10n/l10n.dart';
import 'package:omnilearn_engine/core/theme/age_style.dart';
import 'package:omnilearn_engine/core/theme/omni_theme_data.dart';

/// Monte un écran isolé dans un `ProviderScope` localisé.
Future<void> pumpProviderScreen(
  WidgetTester tester,
  List<Override> overrides,
  Widget home, {
  Locale locale = const Locale('fr'),
  bool settle = true,
  ThemeData? theme,
  Size viewSize = const Size(432, 1040),
  double devicePixelRatio = 2.5,
}) async {
  tester.view.physicalSize = viewSize * devicePixelRatio;
  tester.view.devicePixelRatio = devicePixelRatio;
  addTearDown(tester.view.reset);
  await tester.pumpWidget(
    ProviderScope(
      overrides: overrides,
      child: MaterialApp(
        locale: locale,
        debugShowCheckedModeBanner: false,
        // Design system (T7.1) : ambiance Mature claire par défaut.
        theme: theme ?? buildOmniTheme(AgeStyle.mature, Brightness.light),
        supportedLocales: AppLocalizations.supportedLocales,
        localizationsDelegates: const [
          AppLocalizations.delegate,
          GlobalMaterialLocalizations.delegate,
          GlobalWidgetsLocalizations.delegate,
          GlobalCupertinoLocalizations.delegate,
        ],
        home: home,
      ),
    ),
  );
  if (settle) await tester.pumpAndSettle();
}

/// Démonte l'arbre (timers Drift écoulés) sans fermer la base.
Future<void> unmountScreen(WidgetTester tester) async {
  await tester.pumpWidget(const SizedBox.shrink());
  await tester.pump(const Duration(seconds: 1));
}
