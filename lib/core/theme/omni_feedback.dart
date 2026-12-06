import 'dart:async';

import 'package:flutter/material.dart';
import 'package:flutter/services.dart';

import 'omni_theme.dart';

/// Retours haptiques (T7.3) : un seul, léger, et uniquement pour confirmer
/// une réussite ou un envoi. Jamais sur une erreur : on ne sanctionne pas
/// physiquement. Android applique le réglage système « Vibration au toucher ».
abstract final class OmniHaptics {
  /// Sans attente : l'interface ne dépend jamais du moteur de vibration.
  static void success() => unawaited(HapticFeedback.lightImpact());
}

/// Apparition ponctuelle (fondu + léger rebond d'échelle), jouée une seule
/// fois à l'insertion ; instantanée si les animations sont réduites.
class PopIn extends StatelessWidget {
  const PopIn({
    super.key,
    required this.child,
    this.duration = OmniMotion.standard,
    this.fromScale = 0.85,
    this.slide = Offset.zero,
  });

  final Widget child;
  final Duration duration;
  final double fromScale;

  /// Décalage de départ (en fraction de la taille), ex. `Offset(0, 0.3)`.
  final Offset slide;

  @override
  Widget build(BuildContext context) {
    final d = OmniMotion.of(context, duration);
    if (d == Duration.zero) return child;
    return TweenAnimationBuilder<double>(
      tween: Tween(begin: 0, end: 1),
      duration: d,
      curve: OmniMotion.curve,
      child: child,
      builder: (context, t, child) => Opacity(
        opacity: t,
        child: FractionalTranslation(
          translation: slide * (1 - t),
          child: Transform.scale(
            scale: fromScale + (1 - fromScale) * t,
            child: child,
          ),
        ),
      ),
    );
  }
}

/// Célébration unique : « pop » d'échelle joué quand [trigger] change, une
/// fois, sans boucle (WCAG 2.2.2) ; rien si les animations sont réduites.
class OnceCelebration extends StatefulWidget {
  const OnceCelebration({
    super.key,
    required this.trigger,
    required this.child,
  });

  /// Change de valeur pour (re)déclencher ; `null` = rien à célébrer.
  final Object? trigger;
  final Widget child;

  @override
  State<OnceCelebration> createState() => _OnceCelebrationState();
}

class _OnceCelebrationState extends State<OnceCelebration>
    with SingleTickerProviderStateMixin {
  late final _controller = AnimationController(
    vsync: this,
    duration: OmniMotion.emphasis,
  );
  late final _scale = TweenSequence<double>([
    TweenSequenceItem(tween: Tween(begin: 1, end: 1.25), weight: 40),
    TweenSequenceItem(tween: Tween(begin: 1.25, end: 1), weight: 60),
  ]).animate(CurvedAnimation(parent: _controller, curve: OmniMotion.curve));

  @override
  void didUpdateWidget(OnceCelebration old) {
    super.didUpdateWidget(old);
    if (widget.trigger != null && widget.trigger != old.trigger) {
      OmniHaptics.success();
      if (!OmniMotion.reduced(context)) _controller.forward(from: 0);
    }
  }

  @override
  void dispose() {
    _controller.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) =>
      ScaleTransition(scale: _scale, child: widget.child);
}
