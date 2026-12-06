import 'package:flutter/material.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:omnilearn_engine/core/database/enums.dart';
import 'package:omnilearn_engine/core/theme/age_style.dart';
import 'package:omnilearn_engine/core/theme/omni_palette.dart';
import 'package:omnilearn_engine/core/theme/omni_theme.dart';
import 'package:omnilearn_engine/core/theme/omni_theme_data.dart';

/// Ratio de contraste WCAG 2.x entre deux couleurs opaques.
double contrast(Color a, Color b) {
  final la = a.computeLuminance();
  final lb = b.computeLuminance();
  final hi = la > lb ? la : lb;
  final lo = la > lb ? lb : la;
  return (hi + 0.05) / (lo + 0.05);
}

void main() {
  group('AgeStyle', () {
    test('chaque tranche a son ambiance ; lycée et adulte sont sobres', () {
      expect(AgeStyle.fromBand(AgeBand.early3to5), AgeStyle.eveil);
      expect(AgeStyle.fromBand(AgeBand.primary6to10), AgeStyle.primary);
      expect(AgeStyle.fromBand(AgeBand.middle11to14), AgeStyle.middle);
      expect(AgeStyle.fromBand(AgeBand.high15to18), AgeStyle.mature);
      expect(AgeStyle.fromBand(AgeBand.adult), AgeStyle.mature);
    });

    test('un tuteur reste en ambiance Mature, quelle que soit sa tranche', () {
      for (final band in AgeBand.values) {
        expect(AgeStyle.forProfile(LearnerRole.tutor, band), AgeStyle.mature);
      }
      expect(
        AgeStyle.forProfile(LearnerRole.learner, AgeBand.primary6to10),
        AgeStyle.primary,
      );
    });
  });

  for (final style in AgeStyle.values) {
    for (final brightness in Brightness.values) {
      group('${style.name} ${brightness.name}', () {
        final p = OmniPalette.of(style, brightness);

        test('tout texte atteint WCAG AA (≥ 4,5:1)', () {
          final pairs = <String, (Color, Color)>{
            'text/background': (p.text, p.background),
            'text/card': (p.text, p.card),
            'text/cardHigh': (p.text, p.cardHigh),
            'textMuted/background': (p.textMuted, p.background),
            'textMuted/card': (p.textMuted, p.card),
            'textMuted/cardHigh': (p.textMuted, p.cardHigh),
            'success/card': (p.success, p.card),
            'error/card': (p.error, p.card),
            'warning/card': (p.warning, p.card),
            'onSuccess/success': (p.onSuccess, p.success),
            'onError/error': (p.onError, p.error),
            'onSuccessContainer/successContainer': (
              p.onSuccessContainer,
              p.successContainer
            ),
            'onErrorContainer/errorContainer': (
              p.onErrorContainer,
              p.errorContainer
            ),
            'onPrimary/primary': (p.onPrimary, p.primary),
            'onPrimaryContainer/primaryContainer': (
              p.onPrimaryContainer,
              p.primaryContainer
            ),
            'primary/card': (p.primary, p.card),
            'primary/background': (p.primary, p.background),
            'onAccent/accent': (p.onAccent, p.accent),
            'onAccentContainer/accentContainer': (
              p.onAccentContainer,
              p.accentContainer
            ),
            'accent/card': (p.accent, p.card),
            'onBadge/badge': (p.onBadge, p.badge),
            'onBadgeContainer/badgeContainer': (
              p.onBadgeContainer,
              p.badgeContainer
            ),
            'background/text (snackbar)': (p.background, p.text),
          };
          pairs.forEach((name, pair) {
            expect(
              contrast(pair.$1, pair.$2),
              greaterThanOrEqualTo(4.5),
              reason: name,
            );
          });
        });

        test('contours et éléments d’interface ≥ 3:1', () {
          expect(contrast(p.outline, p.card), greaterThanOrEqualTo(3));
          expect(contrast(p.outline, p.background), greaterThanOrEqualTo(3));
          expect(contrast(p.outline, p.cardHigh), greaterThanOrEqualTo(3));
          expect(contrast(p.primary, p.ringTrack), greaterThanOrEqualTo(3));
        });

        test('le thème expose les jetons et la police embarquée', () {
          final theme = buildOmniTheme(style, brightness);
          final omni = theme.extension<OmniTheme>()!;
          expect(omni.style, style);
          expect(theme.brightness, brightness);
          expect(theme.colorScheme.primary, p.primary);
          expect(theme.textTheme.bodyMedium!.fontFamily, omniFontFamily);
          expect(omni.minTarget, greaterThanOrEqualTo(48));
          expect(omni.mathFontSize, greaterThanOrEqualTo(18));
          expect(
            theme.textTheme.titleLarge!.fontSize,
            greaterThanOrEqualTo(18),
            reason: 'les formules utilisent titleLarge',
          );
          expect(omni.playful,
              style == AgeStyle.eveil || style == AgeStyle.primary);
        });
      });
    }
  }

  test('Éveil : cibles 64 dp et espacements élargis', () {
    final omni = OmniTheme.forStyle(AgeStyle.eveil, Brightness.light);
    expect(omni.minTarget, 64);
    expect(omni.spacing.l, 20);
  });

  test('Collège : palette Junior, rayons et élévation sobres', () {
    final middle = OmniTheme.forStyle(AgeStyle.middle, Brightness.light);
    final primary = OmniTheme.forStyle(AgeStyle.primary, Brightness.light);
    final mature = OmniTheme.forStyle(AgeStyle.mature, Brightness.light);
    expect(middle.palette.primary, primary.palette.primary);
    expect(middle.radiusCard, mature.radiusCard);
    expect(middle.cardElevation, mature.cardElevation);
    expect(middle.cardOutlined, isTrue);
  });

  testWidgets('OmniMotion : durée nulle si animations réduites', (t) async {
    late Duration normal;
    late Duration reduced;
    await t.pumpWidget(
      Builder(
        builder: (c) {
          normal = OmniMotion.of(c, OmniMotion.standard);
          return MediaQuery(
            data: const MediaQueryData(disableAnimations: true),
            child: Builder(
              builder: (c2) {
                reduced = OmniMotion.of(c2, OmniMotion.standard);
                return const SizedBox();
              },
            ),
          );
        },
      ),
    );
    expect(normal, OmniMotion.standard);
    expect(reduced, Duration.zero);
  });
}
