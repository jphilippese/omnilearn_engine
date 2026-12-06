import 'package:flutter/material.dart';
import 'package:flutter_localizations/flutter_localizations.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';

import '../core/l10n/l10n.dart';
import '../core/theme/omni_theme_data.dart';
import '../features/session/app_session.dart';
import 'app_entry.dart';

class OmniLearnApp extends ConsumerWidget {
  const OmniLearnApp({super.key});

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final locale = ref.watch(appLocaleProvider);
    final style = ref.watch(activeAgeStyleProvider);
    return MaterialApp(
      onGenerateTitle: (context) => context.l10n.appTitle,
      debugShowCheckedModeBanner: false,
      locale: toFlutterLocale(locale),
      supportedLocales: AppLocalizations.supportedLocales,
      localizationsDelegates: const [
        AppLocalizations.delegate,
        GlobalMaterialLocalizations.delegate,
        GlobalWidgetsLocalizations.delegate,
        GlobalCupertinoLocalizations.delegate,
      ],
      // Design system (T7.1) : ambiance du profil actif, clair ou sombre
      // selon le réglage du système.
      theme: buildOmniTheme(style, Brightness.light),
      darkTheme: buildOmniTheme(style, Brightness.dark),
      home: const AppEntry(),
    );
  }
}
