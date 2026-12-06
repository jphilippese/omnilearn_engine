import 'package:flutter/material.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:omnilearn_engine/core/theme/age_style.dart';
import 'package:omnilearn_engine/core/widgets/fitted_math.dart';
import 'package:omnilearn_engine/core/theme/omni_theme_data.dart';

import '../helpers/omni_fonts.dart';

/// Spécimen du design system (T7.1) : les composants courants d'un écran,
/// rendus dans l'ambiance demandée.
class _Specimen extends StatelessWidget {
  const _Specimen();

  @override
  Widget build(BuildContext context) {
    final theme = Theme.of(context);
    final omni = context.omni;
    final p = context.palette;
    return Scaffold(
      appBar: AppBar(title: const Text('Mon parcours')),
      body: ListView(
        padding: EdgeInsets.all(omni.spacing.l),
        children: [
          Card(
            child: Padding(
              padding: EdgeInsets.all(omni.spacing.l),
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Text('Fractions équivalentes',
                      style: theme.textTheme.titleLarge),
                  SizedBox(height: omni.spacing.s),
                  Text('Deux fractions égales désignent la même part.',
                      style: theme.textTheme.bodyMedium),
                  SizedBox(height: omni.spacing.m),
                  fittedMath(r'\frac{1}{2} = \frac{2}{4} = 0{,}5',
                      textStyle: theme.textTheme.titleLarge),
                  SizedBox(height: omni.spacing.m),
                  const LinearProgressIndicator(value: 0.6),
                ],
              ),
            ),
          ),
          SizedBox(height: omni.spacing.m),
          Wrap(
            spacing: omni.spacing.s,
            runSpacing: omni.spacing.s,
            children: [
              FilledButton(onPressed: () {}, child: const Text('Continuer')),
              OutlinedButton(onPressed: () {}, child: const Text('Revoir')),
              const Chip(label: Text('Devoir')),
            ],
          ),
          SizedBox(height: omni.spacing.m),
          Container(
            padding: EdgeInsets.all(omni.spacing.m),
            decoration: BoxDecoration(
              color: p.successContainer,
              borderRadius: BorderRadius.circular(omni.radiusControl),
            ),
            child: Text('Bravo, étape validée.',
                style: TextStyle(color: p.onSuccessContainer)),
          ),
          SizedBox(height: omni.spacing.s),
          Container(
            padding: EdgeInsets.all(omni.spacing.m),
            decoration: BoxDecoration(
              color: p.badgeContainer,
              borderRadius: BorderRadius.circular(omni.radiusControl),
            ),
            child: Text('Défi de la semaine : 3 séances sur 5',
                style: TextStyle(color: p.onBadgeContainer)),
          ),
        ],
      ),
    );
  }
}

void main() {
  setUpAll(loadOmniFonts);

  for (final style in AgeStyle.values) {
    for (final brightness in Brightness.values) {
      for (final scale in [1.0, 2.0]) {
        final name = '${style.name}_${brightness.name}_x${scale.toInt()}';
        testWidgets('spécimen $name à 360 dp, sans débordement', (t) async {
          t.view.physicalSize = const Size(360 * 3, 800 * 3);
          t.view.devicePixelRatio = 3;
          addTearDown(t.view.reset);
          await t.pumpWidget(
            MaterialApp(
              debugShowCheckedModeBanner: false,
              theme: buildOmniTheme(style, brightness),
              home: MediaQuery(
                data: MediaQueryData(
                  size: const Size(360, 800),
                  textScaler: TextScaler.linear(scale),
                ),
                child: const _Specimen(),
              ),
            ),
          );
          await t.pumpAndSettle();
          expect(t.takeException(), isNull);
          await expectLater(
            find.byType(_Specimen),
            matchesGoldenFile('goldens/theme_$name.png'),
          );
        });
      }
    }
  }
}
