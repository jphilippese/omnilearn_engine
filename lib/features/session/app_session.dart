import 'dart:ui';

import 'package:flutter_riverpod/flutter_riverpod.dart';

import '../../core/config/feature_flags.dart';
import '../../core/database/app_database.dart';
import '../../core/theme/age_style.dart';
import '../parent/data/parent_settings_repository.dart';
import '../profiles/data/profile_repository.dart';

/// Profil apprenant actuellement ouvert (null = écran de sélection/parent).
final activeProfileIdProvider = StateProvider<String?>((ref) => null);

/// Langue de l'appareil, utilisée tant qu'aucun PIN ni profil n'existe.
final deviceLocaleProvider = Provider<AppLocale>((ref) {
  final code = PlatformDispatcher.instance.locale.languageCode;
  return code == 'fr' ? AppLocale.fr : AppLocale.en;
});

/// Langue effective, en respectant l'activation de l'espagnol.
AppLocale effectiveLocale(AppLocale locale) =>
    FeatureFlags.selectableLocales.contains(locale) ? locale : AppLocale.en;

/// Langue de l'interface : celle de l'enfant quand son profil est ouvert,
/// sinon celle du parent (langues indépendantes, FR-1 / FR-12).
final appLocaleProvider = Provider<AppLocale>((ref) {
  final activeId = ref.watch(activeProfileIdProvider);
  if (activeId != null) {
    final profiles = ref.watch(profilesProvider).valueOrNull ?? const [];
    for (final p in profiles) {
      if (p.profileId == activeId) return effectiveLocale(p.learningLocale);
    }
  }
  final settings = ref.watch(parentSettingsProvider).valueOrNull;
  if (settings != null) return effectiveLocale(settings.parentLocale);
  // Sans PIN (modes Autonome et Classe, T6.1) : langue du premier profil
  // créé (l'apprenant autonome ou le tuteur principal), sinon de l'appareil.
  final profiles = ref.watch(profilesProvider).valueOrNull ?? const [];
  return effectiveLocale(
    profiles.isEmpty
        ? ref.watch(deviceLocaleProvider)
        : profiles.first.learningLocale,
  );
});

Locale toFlutterLocale(AppLocale locale) => Locale(locale.code);

/// Ambiance visuelle (T7.1) : celle du profil ouvert (un tuteur reste en
/// ambiance Mature sur « Ma Classe »), sinon Mature (Réglages, espace
/// parent, choix du mode, sélection des profils).
final activeAgeStyleProvider = Provider<AgeStyle>((ref) {
  final activeId = ref.watch(activeProfileIdProvider);
  if (activeId == null) return AgeStyle.mature;
  final profiles = ref.watch(profilesProvider).valueOrNull ?? const [];
  for (final p in profiles) {
    if (p.profileId == activeId) return AgeStyle.forProfile(p.role, p.ageBand);
  }
  return AgeStyle.mature;
});
