import 'package:flutter/material.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:omnilearn_engine/core/database/enums.dart';
import 'package:omnilearn_engine/core/theme/omni_feedback.dart';
import 'package:omnilearn_engine/features/dynamic_balancer/presentation/balance_painter.dart';
import 'package:omnilearn_engine/features/dynamic_balancer/presentation/balancer_view.dart';
import 'package:omnilearn_engine/features/family_club/presentation/family_club_section.dart';
import 'package:omnilearn_engine/features/step_solver/presentation/step_solver_view.dart';

import '../helpers/widget_helpers.dart';
import 'dynamic_balancer/balance_domain_test.dart' show water;
import 'step_solver/step_solver_domain_test.dart' show threeXPlusFive;

/// T7.3 : animations courtes, ponctuelles, désactivées si l'utilisateur
/// réduit les animations ; retour haptique léger uniquement sur réussite.
void main() {
  /// Application de test ; [reduced] simule « Supprimer les animations ».
  Widget app(Widget child, {bool reduced = false}) => localizedApp(
        Builder(
          builder: (context) => MediaQuery(
            data: MediaQuery.of(context).copyWith(disableAnimations: reduced),
            child: child,
          ),
        ),
      );

  Future<void> pump(
    WidgetTester tester,
    Widget child, {
    bool reduced = false,
  }) async {
    tester.view.physicalSize = const Size(1080, 2600);
    tester.view.devicePixelRatio = 2.5;
    addTearDown(tester.view.reset);
    await tester.pumpWidget(app(child, reduced: reduced));
    await tester.pumpAndSettle();
  }

  group('validation d’une étape (STEP_SOLVER)', () {
    testWidgets('haptique sur une étape juste, jamais sur une erreur',
        (tester) async {
      await pump(
        tester,
        StepSolverView(
          task: threeXPlusFive(),
          separator: DecimalSeparator.comma,
          onAttempt: (_) {},
        ),
      );
      final haptics = recordHaptics(tester);
      // Erreur : + 5 au lieu de − 5.
      await tapKey(tester, 'ss_op_add');
      await typeNumber(tester, '5');
      await tapKey(tester, 'ss_apply');
      expect(haptics, isEmpty);

      await tapKey(tester, 'kp_clear');
      await tapKey(tester, 'ss_op_sub');
      await typeNumber(tester, '5');
      await tapKey(tester, 'ss_apply');
      expect(haptics, ['HapticFeedbackType.lightImpact']);
    });

    testWidgets('la ligne validée apparaît en 250 ms, une seule fois',
        (tester) async {
      await pump(
        tester,
        StepSolverView(
          task: threeXPlusFive(),
          separator: DecimalSeparator.comma,
          onAttempt: (_) {},
        ),
      );
      await tapKey(tester, 'ss_op_sub');
      await typeNumber(tester, '5');
      await tapKey(tester, 'ss_apply');
      await typeNumber(tester, '15');
      await tapKey(tester, 'ss_check');
      final row = find.byKey(const ValueKey('ss_row_0'));
      expect(row, findsOneWidget);
      double opacity() => tester
          .widget<Opacity>(
            find.descendant(of: row, matching: find.byType(Opacity)).first,
          )
          .opacity;
      expect(opacity(), lessThan(1));
      await tester.pump(const Duration(milliseconds: 260));
      expect(opacity(), 1);
      expect(tester.hasRunningAnimations, isFalse);
    });
  });

  group('balance chimique (DYNAMIC_BALANCER)', () {
    BalancePainter painter(WidgetTester tester) =>
        tester.widget<CustomPaint>(find.byKey(const Key('db_balance'))).painter!
            as BalancePainter;

    testWidgets('le fléau bascule progressivement, haptique à l’équilibre',
        (tester) async {
      await pump(
        tester,
        BalancerView(task: water, onAttempt: (_) {}),
      );
      final haptics = recordHaptics(tester);
      final start = painter(tester).angle!;
      expect(start, isNot(0));

      await tester.tap(find.byKey(const Key('db_plus_2')));
      await tester.tap(find.byKey(const Key('db_plus_0')));
      await tester.pump();
      expect(painter(tester).balanced, isTrue);
      expect(haptics, ['HapticFeedbackType.lightImpact']);
      await tester.pump(const Duration(milliseconds: 150));
      final mid = painter(tester).angle!;
      expect(mid.abs(), lessThan(start.abs()));
      expect(mid, isNot(0));
      await tester.pumpAndSettle();
      expect(painter(tester).angle, 0);
    });

    testWidgets('animations réduites : position finale immédiate',
        (tester) async {
      await pump(
        tester,
        BalancerView(task: water, onAttempt: (_) {}),
        reduced: true,
      );
      await tester.tap(find.byKey(const Key('db_plus_2')));
      await tester.tap(find.byKey(const Key('db_plus_0')));
      await tester.pump();
      await tester.pump();
      expect(painter(tester).angle, 0);
    });
  });

  group('palier de série', () {
    Widget badge(int streak) => OnceCelebration(
          trigger: [3, 7, 14].lastWhere((m) => m <= streak, orElse: () => 0),
          child: OmniStreakChip(days: streak),
        );

    double scale(WidgetTester tester) => tester
        .widget<ScaleTransition>(
          find.descendant(
            of: find.byType(OnceCelebration),
            matching: find.byType(ScaleTransition),
          ),
        )
        .scale
        .value;

    testWidgets('célébration unique au franchissement, rien sinon',
        (tester) async {
      await pump(tester, badge(6));
      final haptics = recordHaptics(tester);
      expect(scale(tester), 1, reason: 'aucune célébration à l’affichage');

      await pump(tester, badge(6));
      expect(haptics, isEmpty);

      // 6 → 7 jours : palier franchi.
      await tester.pumpWidget(app(badge(7)));
      await tester.pump(const Duration(milliseconds: 150));
      expect(scale(tester), greaterThan(1));
      expect(haptics, ['HapticFeedbackType.lightImpact']);
      await tester.pumpAndSettle();
      expect(scale(tester), 1);
      expect(tester.hasRunningAnimations, isFalse, reason: 'jamais en boucle');

      // 7 → 8 jours : pas de nouveau palier.
      await tester.pumpWidget(app(badge(8)));
      await tester.pump(const Duration(milliseconds: 150));
      expect(scale(tester), 1);
      expect(haptics, hasLength(1));
      expect(find.text('🌱 8'), findsOneWidget);
    });
  });

  testWidgets('PopIn : instantané si les animations sont réduites',
      (tester) async {
    await pump(tester, const PopIn(child: Text('ok')), reduced: true);
    expect(find.byType(TweenAnimationBuilder<double>), findsNothing);
    await pump(tester, const PopIn(child: Text('ok')));
    expect(find.byType(TweenAnimationBuilder<double>), findsOneWidget);
  });
}
