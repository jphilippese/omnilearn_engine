import 'package:flutter/material.dart';

import 'age_style.dart';
import 'omni_palette.dart';
import 'omni_theme.dart';

/// Police embarquée (assets/fonts, licence OFL) : chiffres et lettres
/// sans ambiguïté (1/l/I, 0/O), utile aux mathématiques.
const omniFontFamily = 'AtkinsonHyperlegible';

/// Polices de secours embarquées (TP.7), dans l'ordre : Noto Sans (OFL :
/// ρ, indices ₁₂₃, exposants ⁶ ⁻) puis KaTeX_Main de flutter_math_fork
/// (→). Aucune dépendance à une police système : le test
/// `font_coverage_test.dart` vérifie que tout texte affiché y figure.
const omniFontFallback = ['NotoSans', 'packages/flutter_math_fork/KaTeX_Main'];

/// Thème Material 3 d'une ambiance (T7.1) : seule source des couleurs,
/// tailles, rayons et élévations des écrans.
ThemeData buildOmniTheme(AgeStyle style, Brightness brightness) {
  final omni = OmniTheme.forStyle(style, brightness);
  final p = omni.palette;
  final scheme = ColorScheme(
    brightness: brightness,
    primary: p.primary,
    onPrimary: p.onPrimary,
    primaryContainer: p.primaryContainer,
    onPrimaryContainer: p.onPrimaryContainer,
    secondary: p.accent,
    onSecondary: p.onAccent,
    secondaryContainer: p.accentContainer,
    onSecondaryContainer: p.onAccentContainer,
    tertiary: p.badge,
    onTertiary: p.onBadge,
    tertiaryContainer: p.badgeContainer,
    onTertiaryContainer: p.onBadgeContainer,
    error: p.error,
    onError: p.onError,
    errorContainer: p.errorContainer,
    onErrorContainer: p.onErrorContainer,
    surface: p.background,
    onSurface: p.text,
    onSurfaceVariant: p.textMuted,
    surfaceContainerLowest: p.card,
    surfaceContainerLow: p.card,
    surfaceContainer: p.card,
    surfaceContainerHigh: p.cardHigh,
    surfaceContainerHighest: p.cardHigh,
    outline: p.outline,
    outlineVariant: p.ringTrack,
    inverseSurface: p.text,
    onInverseSurface: p.background,
    inversePrimary: p.primaryContainer,
  );
  final text = _textTheme(style, p.text);
  final controlShape = RoundedRectangleBorder(
    borderRadius: BorderRadius.circular(omni.radiusControl),
  );
  final minSize = Size(omni.minTarget, omni.minTarget);
  return ThemeData(
    useMaterial3: true,
    brightness: brightness,
    colorScheme: scheme,
    fontFamily: omniFontFamily,
    fontFamilyFallback: omniFontFallback,
    textTheme: text,
    scaffoldBackgroundColor: p.background,
    extensions: [omni],
    materialTapTargetSize: MaterialTapTargetSize.padded,
    appBarTheme: AppBarTheme(
      backgroundColor: p.background,
      foregroundColor: p.text,
      surfaceTintColor: Colors.transparent,
      titleTextStyle: text.titleLarge,
    ),
    cardTheme: CardThemeData(
      color: p.card,
      surfaceTintColor: Colors.transparent,
      elevation: omni.cardElevation,
      shadowColor: p.primary.withValues(alpha: 0.25),
      margin: EdgeInsets.symmetric(vertical: omni.spacing.xs),
      shape: RoundedRectangleBorder(
        borderRadius: BorderRadius.circular(omni.radiusCard),
        side: omni.cardOutlined
            ? BorderSide(color: p.ringTrack)
            : BorderSide.none,
      ),
    ),
    filledButtonTheme: FilledButtonThemeData(
      style: FilledButton.styleFrom(
        minimumSize: minSize,
        shape: controlShape,
        textStyle: text.labelLarge,
      ),
    ),
    outlinedButtonTheme: OutlinedButtonThemeData(
      style: OutlinedButton.styleFrom(
        minimumSize: minSize,
        shape: controlShape,
        side: BorderSide(color: p.outline),
        textStyle: text.labelLarge,
      ),
    ),
    textButtonTheme: TextButtonThemeData(
      style: TextButton.styleFrom(
        minimumSize: minSize,
        shape: controlShape,
        textStyle: text.labelLarge,
      ),
    ),
    iconButtonTheme: IconButtonThemeData(
      style: IconButton.styleFrom(minimumSize: minSize),
    ),
    chipTheme: ChipThemeData(
      backgroundColor: p.cardHigh,
      labelStyle: text.labelLarge,
      side: BorderSide(color: p.outline),
      shape: RoundedRectangleBorder(
        borderRadius: BorderRadius.circular(omni.radiusControl),
      ),
    ),
    progressIndicatorTheme: ProgressIndicatorThemeData(
      color: p.primary,
      linearTrackColor: p.ringTrack,
      circularTrackColor: p.ringTrack,
    ),
    snackBarTheme: SnackBarThemeData(
      backgroundColor: p.text,
      contentTextStyle: text.bodyMedium?.copyWith(color: p.background),
      behavior: SnackBarBehavior.floating,
    ),
    dividerTheme: DividerThemeData(color: p.ringTrack),
    listTileTheme: ListTileThemeData(
      minTileHeight: omni.minTarget,
      iconColor: p.textMuted,
    ),
  );
}

/// Tailles (sp, avant le réglage de taille de texte de l'utilisateur) :
/// Éveil 20/26/32, Primaire et Collège 17/22/28, Mature 16/20/24.
TextTheme _textTheme(AgeStyle style, Color color) {
  final (body, title, headline, height) = switch (style) {
    AgeStyle.eveil => (20.0, 26.0, 32.0, 1.4),
    AgeStyle.primary || AgeStyle.middle => (17.0, 22.0, 28.0, 1.45),
    AgeStyle.mature => (16.0, 20.0, 24.0, 1.5),
  };
  TextStyle s(double size, {bool bold = false, double? h}) => TextStyle(
        fontFamily: omniFontFamily,
        fontFamilyFallback: omniFontFallback,
        fontSize: size,
        fontWeight: bold ? FontWeight.w700 : FontWeight.w400,
        height: h ?? height,
        color: color,
      );
  return TextTheme(
    displaySmall: s(headline + 4, bold: true, h: 1.2),
    headlineMedium: s(headline, bold: true, h: 1.25),
    headlineSmall: s(headline - 4, bold: true, h: 1.25),
    titleLarge: s(title, bold: true, h: 1.3),
    titleMedium: s(title - 4, bold: true, h: 1.35),
    titleSmall: s(body - 1, bold: true),
    bodyLarge: s(body + 1),
    bodyMedium: s(body),
    bodySmall: s(body - 2),
    labelLarge: s(body, bold: true, h: 1.2),
    labelMedium: s(body - 2, bold: true, h: 1.2),
    labelSmall: s(body - 3, bold: true, h: 1.2),
  );
}

/// Applique l'ambiance d'une tranche à un sous-arbre (ex. « Guider » : le
/// tuteur bascule dans l'ambiance de l'élève guidé).
class AgeThemeScope extends StatelessWidget {
  const AgeThemeScope({super.key, required this.style, required this.child});

  final AgeStyle style;
  final Widget child;

  @override
  Widget build(BuildContext context) => Theme(
        data: buildOmniTheme(style, Theme.of(context).brightness),
        child: child,
      );
}

/// Palette courante.
extension OmniContext on BuildContext {
  OmniTheme get omni => OmniTheme.of(this);
  OmniPalette get palette => OmniTheme.of(this).palette;
}
