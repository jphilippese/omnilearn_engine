import 'package:flutter/painting.dart';
import 'package:flutter/services.dart' show Brightness;

import 'age_style.dart';

/// Jetons de couleur d'une ambiance (T7.1). Tous les couples texte/fond
/// respectent WCAG 2.2 AA (≥ 4,5:1 ; ≥ 3:1 pour les contours) : ratios
/// calculés dans `docs/DESIGN_SYSTEM.md`.
class OmniPalette {
  const OmniPalette({
    required this.brightness,
    required this.background,
    required this.card,
    required this.cardHigh,
    required this.text,
    required this.textMuted,
    required this.outline,
    required this.ringTrack,
    required this.success,
    required this.onSuccess,
    required this.successContainer,
    required this.onSuccessContainer,
    required this.error,
    required this.onError,
    required this.errorContainer,
    required this.onErrorContainer,
    required this.warning,
    required this.primary,
    required this.onPrimary,
    required this.primaryContainer,
    required this.onPrimaryContainer,
    required this.accent,
    required this.onAccent,
    required this.accentContainer,
    required this.onAccentContainer,
    required this.badge,
    required this.onBadge,
    required this.badgeContainer,
    required this.onBadgeContainer,
    required this.illustrationRed,
    required this.illustrationBlue,
    required this.illustrationBrown,
    required this.illustrationGreen,
  });

  final Brightness brightness;
  final Color background;
  final Color card;

  /// Surface légèrement contrastée (puces, champs, pistes).
  final Color cardHigh;
  final Color text;
  final Color textMuted;

  /// Contours et éléments d'interface (≥ 3:1 sur fond et carte).
  final Color outline;

  /// Piste décorative des anneaux et barres (la valeur est toujours écrite).
  final Color ringTrack;
  final Color success;
  final Color onSuccess;
  final Color successContainer;
  final Color onSuccessContainer;
  final Color error;
  final Color onError;
  final Color errorContainer;
  final Color onErrorContainer;

  /// Texte d'avertissement (pas de fond dédié).
  final Color warning;
  final Color primary;
  final Color onPrimary;
  final Color primaryContainer;
  final Color onPrimaryContainer;
  final Color accent;
  final Color onAccent;
  final Color accentContainer;
  final Color onAccentContainer;

  /// Badge plein (devoirs, palier atteint).
  final Color badge;
  final Color onBadge;
  final Color badgeContainer;
  final Color onBadgeContainer;

  /// Dessins des activités Éveil (contenu illustratif, non textuel).
  final Color illustrationRed;
  final Color illustrationBlue;
  final Color illustrationBrown;
  final Color illustrationGreen;

  static OmniPalette of(AgeStyle style, Brightness brightness) {
    final light = brightness == Brightness.light;
    final accent = switch (style) {
      AgeStyle.eveil => light ? _eveilLight : _eveilDark,
      AgeStyle.primary || AgeStyle.middle => light ? _juniorLight : _juniorDark,
      AgeStyle.mature => light ? _matureLight : _matureDark,
    };
    return light ? _neutralLight(accent) : _neutralDark(accent);
  }

  static OmniPalette _neutralLight(_Accent a) => OmniPalette(
        brightness: Brightness.light,
        background: const Color(0xFFFFFBF5),
        card: const Color(0xFFFFFFFF),
        cardHigh: const Color(0xFFF1E9DF),
        text: const Color(0xFF1F1B16),
        textMuted: const Color(0xFF51463B),
        outline: const Color(0xFF8A7B6E),
        ringTrack: const Color(0xFFD9CFC4),
        success: const Color(0xFF1B7A3E),
        onSuccess: const Color(0xFFFFFFFF),
        successContainer: const Color(0xFFDFF3E5),
        onSuccessContainer: const Color(0xFF0E2A18),
        error: const Color(0xFFB42318),
        onError: const Color(0xFFFFFFFF),
        errorContainer: const Color(0xFFFDE3DF),
        onErrorContainer: const Color(0xFF5C0F08),
        warning: const Color(0xFF8A4B08),
        primary: a.primary,
        onPrimary: a.onPrimary,
        primaryContainer: a.primaryContainer,
        onPrimaryContainer: a.onPrimaryContainer,
        accent: a.accent,
        onAccent: a.onAccent,
        accentContainer: a.accentContainer,
        onAccentContainer: a.onAccentContainer,
        badge: const Color(0xFFFBBF24),
        onBadge: const Color(0xFF1F1B16),
        badgeContainer: const Color(0xFFFFF1C7),
        onBadgeContainer: const Color(0xFF5A3A00),
        illustrationRed: const Color(0xFFE53935),
        illustrationBlue: const Color(0xFF1E88E5),
        illustrationBrown: const Color(0xFF6D4C41),
        illustrationGreen: const Color(0xFF43A047),
      );

  static OmniPalette _neutralDark(_Accent a) => OmniPalette(
        brightness: Brightness.dark,
        background: const Color(0xFF15120F),
        card: const Color(0xFF221E1A),
        cardHigh: const Color(0xFF332D27),
        text: const Color(0xFFF4EEE6),
        textMuted: const Color(0xFFD2C6B8),
        outline: const Color(0xFF9C8F82),
        ringTrack: const Color(0xFF3F3832),
        success: const Color(0xFF6FD49A),
        onSuccess: const Color(0xFF0E2A18),
        successContainer: const Color(0xFF123D24),
        onSuccessContainer: const Color(0xFFCDEFD8),
        error: const Color(0xFFFF9C8F),
        onError: const Color(0xFF3B0A05),
        errorContainer: const Color(0xFF5C1A12),
        onErrorContainer: const Color(0xFFFFDAD4),
        warning: const Color(0xFFF5C26B),
        primary: a.primary,
        onPrimary: a.onPrimary,
        primaryContainer: a.primaryContainer,
        onPrimaryContainer: a.onPrimaryContainer,
        accent: a.accent,
        onAccent: a.onAccent,
        accentContainer: a.accentContainer,
        onAccentContainer: a.onAccentContainer,
        badge: const Color(0xFF7A4D00),
        onBadge: const Color(0xFFFFE9B8),
        badgeContainer: const Color(0xFF5A3A00),
        onBadgeContainer: const Color(0xFFFFE9B8),
        illustrationRed: const Color(0xFFEF6C62),
        illustrationBlue: const Color(0xFF64A8EE),
        illustrationBrown: const Color(0xFFB08A7E),
        illustrationGreen: const Color(0xFF7BC67E),
      );

  static const _eveilLight = _Accent(
    primary: Color(0xFFC2410C),
    onPrimary: Color(0xFFFFFFFF),
    primaryContainer: Color(0xFFFFE4CC),
    onPrimaryContainer: Color(0xFF5A1F05),
    accent: Color(0xFF0E7490),
    onAccent: Color(0xFFFFFFFF),
    accentContainer: Color(0xFFD3F1F7),
    onAccentContainer: Color(0xFF0A3540),
  );
  static const _eveilDark = _Accent(
    primary: Color(0xFFFDBA74),
    onPrimary: Color(0xFF3B1503),
    primaryContainer: Color(0xFF6B2A0A),
    onPrimaryContainer: Color(0xFFFFE4CC),
    accent: Color(0xFF67D3E8),
    onAccent: Color(0xFF15120F),
    accentContainer: Color(0xFF0E4A57),
    onAccentContainer: Color(0xFFD3F1F7),
  );
  static const _juniorLight = _Accent(
    primary: Color(0xFF4F46E5),
    onPrimary: Color(0xFFFFFFFF),
    primaryContainer: Color(0xFFE3E1FF),
    onPrimaryContainer: Color(0xFF231C7A),
    accent: Color(0xFF0F766E),
    onAccent: Color(0xFFFFFFFF),
    accentContainer: Color(0xFFCCF1EC),
    onAccentContainer: Color(0xFF073B36),
  );
  static const _juniorDark = _Accent(
    primary: Color(0xFFAAB2FF),
    onPrimary: Color(0xFF1B1466),
    primaryContainer: Color(0xFF33298F),
    onPrimaryContainer: Color(0xFFE3E1FF),
    accent: Color(0xFF5EEAD4),
    onAccent: Color(0xFF15120F),
    accentContainer: Color(0xFF0B4A44),
    onAccentContainer: Color(0xFFCCF1EC),
  );
  static const _matureLight = _Accent(
    primary: Color(0xFF24548F),
    onPrimary: Color(0xFFFFFFFF),
    primaryContainer: Color(0xFFE1EAF5),
    onPrimaryContainer: Color(0xFF0F2A4D),
    accent: Color(0xFF3F5F5A),
    onAccent: Color(0xFFFFFFFF),
    accentContainer: Color(0xFFDDE8E5),
    onAccentContainer: Color(0xFF1D302D),
  );
  static const _matureDark = _Accent(
    primary: Color(0xFFA7C5EC),
    onPrimary: Color(0xFF0B2240),
    primaryContainer: Color(0xFF1E3A5F),
    onPrimaryContainer: Color(0xFFE1EAF5),
    accent: Color(0xFFA8C7C1),
    onAccent: Color(0xFF15120F),
    accentContainer: Color(0xFF2C403C),
    onAccentContainer: Color(0xFFDDE8E5),
  );
}

class _Accent {
  const _Accent({
    required this.primary,
    required this.onPrimary,
    required this.primaryContainer,
    required this.onPrimaryContainer,
    required this.accent,
    required this.onAccent,
    required this.accentContainer,
    required this.onAccentContainer,
  });

  final Color primary;
  final Color onPrimary;
  final Color primaryContainer;
  final Color onPrimaryContainer;
  final Color accent;
  final Color onAccent;
  final Color accentContainer;
  final Color onAccentContainer;
}
