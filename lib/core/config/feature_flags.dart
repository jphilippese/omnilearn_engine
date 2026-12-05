import '../database/enums.dart';

/// Drapeaux de fonctionnalités compilés (aucune configuration distante).
abstract final class FeatureFlags {
  /// Espagnol (Should) : structure prête, activé dès confirmation du
  /// relecteur hispanophone.
  static const spanishEnabled = bool.fromEnvironment('OMNI_ENABLE_ES');

  /// Langues proposées dans l'interface.
  static List<AppLocale> get selectableLocales => [
        AppLocale.en,
        AppLocale.fr,
        if (spanishEnabled) AppLocale.es,
      ];
}
