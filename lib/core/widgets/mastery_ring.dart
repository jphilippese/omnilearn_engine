import 'dart:math';

import 'package:flutter/material.dart';

import '../theme/omni_theme_data.dart';

/// Anneau de maîtrise (T7.2) : arc proportionnel au pourcentage, en couleur
/// primaire puis succès une fois [masteredPct] atteint. Le pourcentage est
/// écrit au centre (jamais d'information portée par la seule couleur) ; la
/// lecture d'écran reçoit [semanticLabel].
class MasteryRing extends StatelessWidget {
  const MasteryRing({
    super.key,
    required this.percent,
    required this.semanticLabel,
    this.size,
    this.masteredPct = 80,
  });

  /// 0–100.
  final double percent;
  final String semanticLabel;

  /// Diamètre de base (dp), agrandi avec le texte ; défaut : avatar moyen.
  final double? size;
  final double masteredPct;

  @override
  Widget build(BuildContext context) {
    final omni = context.omni;
    final p = omni.palette;
    final scale = MediaQuery.textScalerOf(context).scale(1).clamp(1.0, 1.6);
    final diameter = (size ?? omni.avatarMedium + 16) * scale;
    final value = (percent / 100).clamp(0.0, 1.0);
    final mastered = percent >= masteredPct;
    final color = mastered ? p.success : p.primary;
    return Semantics(
      label: semanticLabel,
      excludeSemantics: true,
      child: SizedBox.square(
        dimension: diameter,
        child: CustomPaint(
          painter: _RingPainter(
            value: value,
            color: color,
            track: p.ringTrack,
            stroke: max(4, diameter * 0.1),
          ),
          child: Center(
            child: Padding(
              padding: EdgeInsets.all(diameter * 0.18),
              child: FittedBox(
                child: mastered
                    ? Icon(Icons.check_rounded, color: color)
                    : Text(
                        '${percent.round()}%',
                        style: Theme.of(context).textTheme.labelLarge,
                      ),
              ),
            ),
          ),
        ),
      ),
    );
  }
}

class _RingPainter extends CustomPainter {
  const _RingPainter({
    required this.value,
    required this.color,
    required this.track,
    required this.stroke,
  });

  final double value;
  final Color color;
  final Color track;
  final double stroke;

  @override
  void paint(Canvas canvas, Size size) {
    final rect = (Offset.zero & size).deflate(stroke / 2);
    final base = Paint()
      ..style = PaintingStyle.stroke
      ..strokeWidth = stroke
      ..strokeCap = StrokeCap.round;
    canvas.drawArc(rect, 0, 2 * pi, false, base..color = track);
    if (value > 0) {
      canvas.drawArc(rect, -pi / 2, 2 * pi * value, false, base..color = color);
    }
  }

  @override
  bool shouldRepaint(_RingPainter old) =>
      old.value != value ||
      old.color != color ||
      old.track != track ||
      old.stroke != stroke;
}
