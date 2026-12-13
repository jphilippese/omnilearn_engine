import 'package:flutter/foundation.dart';

import '../database/enums.dart';

/// Drapeaux de fonctionnalités compilés (aucune configuration distante).
abstract final class FeatureFlags {
  static const _spanishCompiled = bool.fromEnvironment('OMNI_ENABLE_ES');
  static bool? _spanishOverride;
  static const _asvabCompiled = bool.fromEnvironment('OMNI_ENABLE_ASVAB');
  static bool? _asvabOverride;

  /// Espagnol (Should) : structure prête, activé à la compilation
  /// (`--dart-define=OMNI_ENABLE_ES=true`) dès confirmation du relecteur
  /// hispanophone.
  static bool get spanishEnabled => _spanishOverride ?? _spanishCompiled;

  /// Réservé aux tests : simule un build compilé avec `OMNI_ENABLE_ES`.
  @visibleForTesting
  static set debugSpanishEnabled(bool? value) => _spanishOverride = value;

  /// Module ASVAB / AFCT (Sprint A) : activé à la compilation
  /// (`--dart-define=OMNI_ENABLE_ASVAB=true`). Désactivé par défaut, en
  /// particulier dans l'APK du pilote familles, tant que son contenu est en
  /// `draft`.
  static bool get asvabEnabled => _asvabOverride ?? _asvabCompiled;

  /// Réservé aux tests : simule un build compilé avec `OMNI_ENABLE_ASVAB`.
  @visibleForTesting
  static set debugAsvabEnabled(bool? value) => _asvabOverride = value;

  /// Parcours proposés à la création d'un profil : le fil principal seul
  /// sans l'interrupteur.
  static List<LearningTrack> get selectableTracks => [
        LearningTrack.core,
        if (asvabEnabled) ...LearningTrack.dedicated,
      ];

  /// Parcours réellement suivi : un profil `ASVAB` restauré dans un build
  /// sans l'interrupteur suit le fil principal.
  static LearningTrack effectiveTrack(LearningTrack stored) =>
      asvabEnabled ? stored : LearningTrack.core;

  /// Langues proposées dans l'interface.
  static List<AppLocale> get selectableLocales => [
        AppLocale.en,
        AppLocale.fr,
        if (spanishEnabled) AppLocale.es,
      ];
}
