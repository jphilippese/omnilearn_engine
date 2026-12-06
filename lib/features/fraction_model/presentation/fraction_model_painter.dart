import 'dart:math' as math;

import 'package:flutter/material.dart';

import '../domain/fraction.dart';
import '../domain/fraction_model_state.dart';
import '../domain/fraction_model_task.dart';

/// Calque superposé sur un modèle : traits de découpe et zones hachurées,
/// exprimés en proportion `[0, 1]` de la forme.
@immutable
class FractionOverlay {
  const FractionOverlay({required this.cuts, required this.intervals});

  /// Une fraction coloriée depuis le début de la forme.
  factory FractionOverlay.of(Fraction fraction) =>
      FractionOverlay.sequence([fraction]);

  /// Fractions mises bout à bout (visualisation d'une somme).
  factory FractionOverlay.sequence(List<Fraction> fractions) {
    final cuts = <double>[];
    final intervals = <(double, double)>[];
    var start = 0.0;
    for (final f in fractions) {
      final step = 1 / f.denominator;
      for (var i = 0; i <= f.numerator; i++) {
        cuts.add(start + i * step);
      }
      intervals.add((start, start + f.value));
      start += f.value;
    }
    return FractionOverlay(cuts: cuts, intervals: intervals);
  }

  final List<double> cuts;
  final List<(double, double)> intervals;
}

/// Dessine un modèle de fraction (barre ou disque) par code.
class FractionModelPainter extends CustomPainter {
  FractionModelPainter({
    required this.shape,
    required this.model,
    required this.fillColor,
    required this.lineColor,
    this.overlay,
    this.overlayColor,
  });

  final FractionShape shape;
  final FractionModelState model;
  final Color fillColor;
  final Color lineColor;
  final FractionOverlay? overlay;
  final Color? overlayColor;

  static const _inset = 4.0;

  /// Index de la part sous [position], ou `null` hors de la forme.
  static int? partIndexAt(
    FractionShape shape,
    int parts,
    Size size,
    Offset position,
  ) {
    switch (shape) {
      case FractionShape.bar:
        final rect = _barRect(size);
        if (!rect.contains(position)) return null;
        final t = (position.dx - rect.left) / rect.width;
        return math.min((t * parts).floor(), parts - 1);
      case FractionShape.circle:
        final (center, radius) = _circle(size);
        final delta = position - center;
        if (delta.distance > radius) return null;
        // Angle depuis midi, dans le sens horaire, ramené dans [0, 1).
        var turn =
            (math.atan2(delta.dy, delta.dx) + math.pi / 2) / (2 * math.pi);
        if (turn < 0) turn += 1;
        return math.min((turn * parts).floor(), parts - 1);
    }
  }

  static Rect _barRect(Size size) => Rect.fromLTWH(
      _inset, _inset, size.width - 2 * _inset, size.height - 2 * _inset);

  static (Offset, double) _circle(Size size) => (
        size.center(Offset.zero),
        math.max(0, size.shortestSide / 2 - _inset),
      );

  @override
  void paint(Canvas canvas, Size size) {
    final fill = Paint()..color = fillColor;
    final stroke = Paint()
      ..color = lineColor
      ..style = PaintingStyle.stroke
      ..strokeWidth = 2;

    for (final i in model.shaded) {
      canvas.drawPath(
          _segment(size, i / model.parts, (i + 1) / model.parts), fill);
    }
    for (var i = 0; i <= model.parts; i++) {
      _drawCut(canvas, size, i / model.parts, stroke);
    }
    canvas.drawPath(_segment(size, 0, 1), stroke);

    final overlay = this.overlay;
    if (overlay != null) _paintOverlay(canvas, size, overlay);
  }

  void _paintOverlay(Canvas canvas, Size size, FractionOverlay overlay) {
    final color = overlayColor ?? lineColor;
    final hatch = Paint()
      ..color = color.withValues(alpha: 0.7)
      ..strokeWidth = 1.5;
    final dashed = Paint()
      ..color = color
      ..style = PaintingStyle.stroke
      ..strokeWidth = 3;

    final bounds = Offset.zero & size;
    for (final (start, end) in overlay.intervals) {
      canvas.save();
      canvas.clipPath(_segment(size, start, end));
      for (var x = -size.height; x < size.width; x += 10) {
        canvas.drawLine(
          Offset(x, bounds.bottom),
          Offset(x + size.height, bounds.top),
          hatch,
        );
      }
      canvas.restore();
    }
    for (final cut in overlay.cuts) {
      _drawCut(canvas, size, cut, dashed);
    }
  }

  /// Contour d'une portion `[start, end]` de la forme.
  Path _segment(Size size, double start, double end) {
    switch (shape) {
      case FractionShape.bar:
        final rect = _barRect(size);
        return Path()
          ..addRect(Rect.fromLTRB(
            rect.left + start * rect.width,
            rect.top,
            rect.left + end * rect.width,
            rect.bottom,
          ));
      case FractionShape.circle:
        final (center, radius) = _circle(size);
        if (end - start >= 1) {
          return Path()
            ..addOval(Rect.fromCircle(center: center, radius: radius));
        }
        return Path()
          ..moveTo(center.dx, center.dy)
          ..arcTo(
            Rect.fromCircle(center: center, radius: radius),
            -math.pi / 2 + start * 2 * math.pi,
            (end - start) * 2 * math.pi,
            false,
          )
          ..close();
    }
  }

  void _drawCut(Canvas canvas, Size size, double at, Paint paint) {
    switch (shape) {
      case FractionShape.bar:
        final rect = _barRect(size);
        final x = rect.left + at * rect.width;
        canvas.drawLine(Offset(x, rect.top), Offset(x, rect.bottom), paint);
      case FractionShape.circle:
        final (center, radius) = _circle(size);
        final angle = -math.pi / 2 + at * 2 * math.pi;
        canvas.drawLine(
          center,
          center + Offset(math.cos(angle), math.sin(angle)) * radius,
          paint,
        );
    }
  }

  @override
  bool shouldRepaint(FractionModelPainter oldDelegate) =>
      oldDelegate.shape != shape ||
      oldDelegate.model != model ||
      oldDelegate.fillColor != fillColor ||
      oldDelegate.lineColor != lineColor ||
      oldDelegate.overlay != overlay ||
      oldDelegate.overlayColor != overlayColor;
}
