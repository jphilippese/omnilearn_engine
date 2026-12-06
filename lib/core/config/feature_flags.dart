import 'package:flutter/foundation.dart';

import '../database/enums.dart';

/// Drapeaux de fonctionnalités compilés (aucune configuration distante).
abstract final class FeatureFlags {
  static const _spanishCompiled = bool.fromEnvironment('OMNI_ENABLE_ES');
  static bool? _spanishOverride;

  /// Espagnol (Should) : structure prête, activé à la compilation
  /// (`--dart-define=OMNI_ENABLE_ES=true`) dès confirmation du relecteur
  /// hispanophone.
  static bool get spanishEnabled => _spanishOverride ?? _spanishCompiled;

  /// Réservé aux tests : simule un build compilé avec `OMNI_ENABLE_ES`.
  @visibleForTesting
  static set debugSpanishEnabled(bool? value) => _spanishOverride = value;

  /// Langues proposées dans l'interface.
  static List<AppLocale> get selectableLocales => [
        AppLocale.en,
        AppLocale.fr,
        if (spanishEnabled) AppLocale.es,
      ];
}
