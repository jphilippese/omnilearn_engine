import 'dart:math';

import 'package:flutter/material.dart';

import '../../../core/theme/omni_palette.dart';
import '../domain/early_activity.dart';

/// Dessine [count] objets (pommes, étoiles, cubes) en grille, sans image
/// embarquée : tout est généré par code.
class EarlyObjectsPainter extends CustomPainter {
  const EarlyObjectsPainter({
    required this.palette,
    required this.count,
    required this.shape,
    this.color = EarlyColor.red,
    this.objectSize = EarlySize.big,
    this.columns = 5,
  });

  /// Couleurs d'illustration du thème (T7.1).
  final OmniPalette palette;
  final int count;
  final EarlyShape shape;
  final EarlyColor color;
  final EarlySize objectSize;
  final int columns;

  static Color colorOf(EarlyColor c, OmniPalette palette) => switch (c) {
        EarlyColor.red => palette.illustrationRed,
        EarlyColor.blue => palette.illustrationBlue,
      };

  @override
  void paint(Canvas canvas, Size size) {
    if (count <= 0) return;
    final cols = min(columns, count);
    final rows = (count / cols).ceil();
    final cell = min(size.width / cols, size.height / rows);
    final scale = objectSize == EarlySize.big ? 0.8 : 0.45;
    final offsetX = (size.width - cell * cols) / 2;
    final offsetY = (size.height - cell * rows) / 2;
    for (var i = 0; i < count; i++) {
      final center = Offset(
        offsetX + cell * (i % cols + 0.5),
        offsetY + cell * (i ~/ cols + 0.5),
      );
      _drawOne(canvas, center, cell * scale / 2);
    }
  }

  void _drawOne(Canvas canvas, Offset c, double r) {
    final fill = Paint()..color = colorOf(color, palette);
    final outline = Paint()
      ..color = palette.text.withValues(alpha: 0.6)
      ..style = PaintingStyle.stroke
      ..strokeWidth = max(1.5, r * 0.08);
    switch (shape) {
      case EarlyShape.apple:
        canvas
          ..drawCircle(c, r, fill)
          ..drawCircle(c, r, outline)
          ..drawLine(
            c.translate(0, -r),
            c.translate(r * 0.15, -r * 1.35),
            Paint()
              ..color = palette.illustrationBrown
              ..strokeWidth = max(2, r * 0.12)
              ..strokeCap = StrokeCap.round,
          )
          ..drawOval(
            Rect.fromCenter(
              center: c.translate(r * 0.45, -r * 1.15),
              width: r * 0.6,
              height: r * 0.3,
            ),
            Paint()..color = palette.illustrationGreen,
          );
      case EarlyShape.star:
        final path = Path();
        for (var k = 0; k < 10; k++) {
          final radius = k.isEven ? r : r * 0.45;
          final angle = -pi / 2 + k * pi / 5;
          final p = c + Offset(cos(angle), sin(angle)) * radius;
          k == 0 ? path.moveTo(p.dx, p.dy) : path.lineTo(p.dx, p.dy);
        }
        path.close();
        canvas
          ..drawPath(path, fill)
          ..drawPath(path, outline);
      case EarlyShape.block:
        final rect = RRect.fromRectAndRadius(
          Rect.fromCenter(center: c, width: r * 1.8, height: r * 1.8),
          Radius.circular(r * 0.2),
        );
        canvas
          ..drawRRect(rect, fill)
          ..drawRRect(rect, outline);
    }
  }

  @override
  bool shouldRepaint(EarlyObjectsPainter oldDelegate) =>
      oldDelegate.palette != palette ||
      oldDelegate.count != count ||
      oldDelegate.shape != shape ||
      oldDelegate.color != color ||
      oldDelegate.objectSize != objectSize ||
      oldDelegate.columns != columns;
}
