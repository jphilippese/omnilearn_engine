import 'package:flutter/material.dart';

/// Rayure d'une unité simplifiée, dessinée par code et animée de gauche à
/// droite (`progress` de 0 à 1).
class UnitStrikePainter extends CustomPainter {
  const UnitStrikePainter({
    required this.struck,
    required this.progress,
    required this.color,
  });

  final bool struck;
  final double progress;
  final Color color;

  @override
  void paint(Canvas canvas, Size size) {
    if (!struck || progress <= 0) return;
    final paint = Paint()
      ..color = color
      ..strokeWidth = 2.5
      ..strokeCap = StrokeCap.round;
    final start = Offset(0, size.height * 0.8);
    final end = Offset(size.width, size.height * 0.2);
    canvas.drawLine(start, Offset.lerp(start, end, progress)!, paint);
  }

  @override
  bool shouldRepaint(UnitStrikePainter oldDelegate) =>
      oldDelegate.struck != struck ||
      oldDelegate.progress != progress ||
      oldDelegate.color != color;
}

/// Libellé d'unité rayé automatiquement lorsqu'il est simplifié.
class StrikableUnit extends StatelessWidget {
  const StrikableUnit({
    super.key,
    required this.unit,
    required this.struck,
    this.style,
  });

  final String unit;
  final bool struck;
  final TextStyle? style;

  @override
  Widget build(BuildContext context) {
    final color = Theme.of(context).colorScheme.error;
    return Semantics(
      label: unit,
      value: struck ? '✕' : null,
      child: TweenAnimationBuilder<double>(
        tween: Tween(end: struck ? 1 : 0),
        duration: const Duration(milliseconds: 250),
        builder: (context, progress, child) => CustomPaint(
          foregroundPainter: UnitStrikePainter(
            struck: struck,
            progress: progress,
            color: color,
          ),
          child: child,
        ),
        child: Padding(
          padding: const EdgeInsets.symmetric(horizontal: 2),
          child: Text(
            unit,
            style: (style ?? const TextStyle()).copyWith(
              color: struck
                  ? Theme.of(context).colorScheme.onSurfaceVariant
                  : null,
            ),
          ),
        ),
      ),
    );
  }
}
