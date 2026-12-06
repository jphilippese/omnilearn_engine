import 'package:flutter/material.dart';

import 'age_style.dart';
import 'omni_palette.dart';

/// Échelle d'espacement (multiples de 4 dp ; ×1,25 en Éveil).
@immutable
class OmniSpacing {
  const OmniSpacing(double scale)
      : xs = 4 * scale,
        s = 8 * scale,
        m = 12 * scale,
        l = 16 * scale,
        xl = 24 * scale,
        xxl = 32 * scale,
        xxxl = 48 * scale;

  final double xs;
  final double s;
  final double m;
  final double l;
  final double xl;
  final double xxl;
  final double xxxl;
}

/// Durées d'animation (150 / 250 / 400 ms), toutes ramenées à zéro quand
/// l'utilisateur demande la réduction des animations.
@immutable
class OmniMotion {
  const OmniMotion();

  static const fast = Duration(milliseconds: 150);
  static const standard = Duration(milliseconds: 250);
  static const emphasis = Duration(milliseconds: 400);
  static const curve = Curves.easeOutCubic;

  /// [duration], ou zéro si `MediaQuery.disableAnimations`.
  static Duration of(BuildContext context, Duration duration) =>
      reduced(context) ? Duration.zero : duration;

  static bool reduced(BuildContext context) =>
      MediaQuery.maybeDisableAnimationsOf(context) ?? false;
}

/// Jetons non couleur du design system (T7.1), exposés au thème.
@immutable
class OmniTheme extends ThemeExtension<OmniTheme> {
  const OmniTheme({
    required this.style,
    required this.palette,
    required this.spacing,
    required this.radiusCard,
    required this.radiusControl,
    required this.cardElevation,
    required this.cardOutlined,
    required this.minTarget,
    required this.mathFontSize,
    required this.keypadFontSize,
    required this.avatarLarge,
    required this.avatarMedium,
    required this.avatarSmall,
    required this.playful,
  });

  factory OmniTheme.forStyle(AgeStyle style, Brightness brightness) {
    final palette = OmniPalette.of(style, brightness);
    return switch (style) {
      AgeStyle.eveil => OmniTheme(
          style: style,
          palette: palette,
          spacing: const OmniSpacing(1.25),
          radiusCard: 28,
          radiusControl: 20,
          cardElevation: 2,
          cardOutlined: false,
          minTarget: 64,
          mathFontSize: 25,
          keypadFontSize: 26,
          avatarLarge: 72,
          avatarMedium: 48,
          avatarSmall: 32,
          playful: true,
        ),
      AgeStyle.primary => OmniTheme(
          style: style,
          palette: palette,
          spacing: const OmniSpacing(1),
          radiusCard: 16,
          radiusControl: 12,
          cardElevation: 1,
          cardOutlined: false,
          minTarget: 48,
          mathFontSize: 21,
          keypadFontSize: 22,
          avatarLarge: 64,
          avatarMedium: 40,
          avatarSmall: 28,
          playful: true,
        ),
      // Collège : palette Junior, rayons et élévation sobres.
      AgeStyle.middle => OmniTheme(
          style: style,
          palette: palette,
          spacing: const OmniSpacing(1),
          radiusCard: 10,
          radiusControl: 8,
          cardElevation: 0,
          cardOutlined: true,
          minTarget: 48,
          mathFontSize: 21,
          keypadFontSize: 22,
          avatarLarge: 56,
          avatarMedium: 36,
          avatarSmall: 28,
          playful: false,
        ),
      AgeStyle.mature => OmniTheme(
          style: style,
          palette: palette,
          spacing: const OmniSpacing(1),
          radiusCard: 10,
          radiusControl: 8,
          cardElevation: 0,
          cardOutlined: true,
          minTarget: 48,
          mathFontSize: 20,
          keypadFontSize: 22,
          avatarLarge: 48,
          avatarMedium: 32,
          avatarSmall: 24,
          playful: false,
        ),
    };
  }

  final AgeStyle style;
  final OmniPalette palette;
  final OmniSpacing spacing;
  final double radiusCard;
  final double radiusControl;
  final double cardElevation;

  /// Cartes à plat avec contour de 1 dp (Collège, Mature).
  final bool cardOutlined;

  /// Cible tactile minimale (dp).
  final double minTarget;

  /// Taille des formules `flutter_math_fork` (≥ 18, corps × 1,25).
  final double mathFontSize;
  final double keypadFontSize;
  final double avatarLarge;
  final double avatarMedium;
  final double avatarSmall;

  /// Décor ludique (Éveil, Primaire) ; jamais en Collège ni Mature.
  final bool playful;

  /// Symbole de la série de régularité : une pousse qui grandit, sans
  /// connotation d'urgence.
  static const streakSymbol = '🌱';

  /// Jetons du thème courant (repli sur l'ambiance Mature claire).
  static OmniTheme of(BuildContext context) =>
      Theme.of(context).extension<OmniTheme>() ??
      OmniTheme.forStyle(AgeStyle.mature, Theme.of(context).brightness);

  @override
  OmniTheme copyWith() => this;

  @override
  OmniTheme lerp(OmniTheme? other, double t) =>
      other == null || t < 0.5 ? this : other;
}
