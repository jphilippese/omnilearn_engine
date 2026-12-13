import 'dart:math' as math;

import 'package:flutter/material.dart';

import '../domain/numeric_figure.dart';

/// Dessine une [NumericFigure] (formes simples, étiquettes courtes). Les
/// marges s'adaptent à la taille des étiquettes : avec un texte agrandi,
/// la forme rétrécit au lieu de rogner les étiquettes.
class NumericFigurePainter extends CustomPainter {
  NumericFigurePainter({
    required this.figure,
    required this.stroke,
    required this.fill,
    required this.labelStyle,
    required this.textScaler,
    required this.textDirection,
  });

  final NumericFigure figure;
  final Color stroke;
  final Color fill;
  final TextStyle labelStyle;
  final TextScaler textScaler;
  final TextDirection textDirection;

  TextPainter _label(String text) => TextPainter(
        text: TextSpan(text: text, style: labelStyle),
        textDirection: textDirection,
        textScaler: textScaler,
        maxLines: 1,
      )..layout();

  @override
  void paint(Canvas canvas, Size size) {
    final labels = {
      for (final MapEntry(:key, :value) in figure.labels.entries)
        key: _label(value),
    };
    var margin = 8.0;
    for (final l in labels.values) {
      margin = math.max(margin, math.max(l.width, l.height) + 8);
    }
    final area = Rect.fromLTRB(
      margin,
      margin,
      math.max(margin + 1, size.width - margin),
      math.max(margin + 1, size.height - margin),
    );
    final line = Paint()
      ..color = stroke
      ..style = PaintingStyle.stroke
      ..strokeWidth = 2.5
      ..strokeJoin = StrokeJoin.round;
    final surface = Paint()..color = fill;

    void put(String slot, Offset anchor, {Alignment align = Alignment.center}) {
      final l = labels[slot];
      if (l == null) return;
      final dx = anchor.dx - l.width * (align.x + 1) / 2;
      final dy = anchor.dy - l.height * (align.y + 1) / 2;
      l.paint(canvas, Offset(dx, dy));
    }

    switch (figure.kind) {
      case NumericFigureKind.rectangle:
        final r = _fit(area, 1.6);
        canvas
          ..drawRect(r, surface)
          ..drawRect(r, line);
        put('width', r.bottomCenter + const Offset(0, 4),
            align: Alignment.topCenter);
        put('height', r.centerRight + const Offset(4, 0),
            align: Alignment.centerLeft);
      case NumericFigureKind.rightTriangle:
        final r = _fit(area, 1.4);
        final a = r.bottomLeft, b = r.bottomRight, c = r.topLeft;
        final path = Path()
          ..moveTo(a.dx, a.dy)
          ..lineTo(b.dx, b.dy)
          ..lineTo(c.dx, c.dy)
          ..close();
        canvas
          ..drawPath(path, surface)
          ..drawPath(path, line);
        final s = math.min(16.0, r.shortestSide / 6);
        canvas.drawRect(Rect.fromLTWH(a.dx, a.dy - s, s, s), line);
        put('leg_a', Offset(a.dx - 4, (a.dy + c.dy) / 2),
            align: Alignment.centerRight);
        put('leg_b', Offset((a.dx + b.dx) / 2, a.dy + 4),
            align: Alignment.topCenter);
        put('hypotenuse', Offset((b.dx + c.dx) / 2 + 6, (b.dy + c.dy) / 2 - 6),
            align: Alignment.bottomLeft);
      case NumericFigureKind.triangle:
        final r = _fit(area, 1.3);
        final a = r.bottomLeft, b = r.bottomRight;
        final c = Offset(r.left + r.width * 0.4, r.top);
        final path = Path()
          ..moveTo(a.dx, a.dy)
          ..lineTo(b.dx, b.dy)
          ..lineTo(c.dx, c.dy)
          ..close();
        canvas
          ..drawPath(path, surface)
          ..drawPath(path, line);
        put('angle_a', a + const Offset(-4, 4), align: Alignment.topRight);
        put('angle_b', b + const Offset(4, 4), align: Alignment.topLeft);
        put('angle_c', c + const Offset(0, -4), align: Alignment.bottomCenter);
      case NumericFigureKind.circle:
        final radius = area.shortestSide / 2;
        final center = area.center;
        canvas
          ..drawCircle(center, radius, surface)
          ..drawCircle(center, radius, line)
          ..drawCircle(center, 3, Paint()..color = stroke);
        if (labels.containsKey('diameter')) {
          final left = center - Offset(radius, 0);
          canvas.drawLine(left, center + Offset(radius, 0), line);
          put('diameter', center + const Offset(0, -6),
              align: Alignment.bottomCenter);
        } else {
          canvas.drawLine(center, center + Offset(radius, 0), line);
          put('radius', center + Offset(radius / 2, -6),
              align: Alignment.bottomCenter);
        }
      case NumericFigureKind.box:
        final r = _fit(area, 1.5);
        final depth = Offset(r.width * 0.22, -r.height * 0.22);
        final front = Rect.fromLTRB(
            r.left, r.top - depth.dy, r.right - depth.dx, r.bottom);
        final back = front.shift(depth);
        canvas
          ..drawRect(front, surface)
          ..drawRect(front, line)
          ..drawLine(back.topLeft, back.topRight, line)
          ..drawLine(back.topRight, back.bottomRight, line)
          ..drawLine(front.topLeft, back.topLeft, line)
          ..drawLine(front.topRight, back.topRight, line)
          ..drawLine(front.bottomRight, back.bottomRight, line);
        put('length', front.bottomCenter + const Offset(0, 4),
            align: Alignment.topCenter);
        put('height', front.centerLeft + const Offset(-4, 0),
            align: Alignment.centerRight);
        put('width',
            (front.bottomRight + back.bottomRight) / 2 + const Offset(6, 4),
            align: Alignment.topLeft);
      case NumericFigureKind.cylinder:
        final r = _fit(area, 0.9);
        final h = r.height * 0.18;
        final top = Rect.fromLTWH(r.left, r.top, r.width, h);
        final bottom = Rect.fromLTWH(r.left, r.bottom - h, r.width, h);
        canvas
          ..drawRect(
            Rect.fromLTRB(r.left, top.center.dy, r.right, bottom.center.dy),
            surface,
          )
          ..drawOval(bottom, surface)
          ..drawOval(top, surface)
          ..drawOval(top, line)
          ..drawArc(bottom, 0, math.pi, false, line)
          ..drawLine(top.centerLeft, bottom.centerLeft, line)
          ..drawLine(top.centerRight, bottom.centerRight, line)
          ..drawLine(top.center, top.centerRight, line);
        put('radius', Offset(top.center.dx + top.width / 4, top.center.dy - 4),
            align: Alignment.bottomCenter);
        put('height', Offset(r.right + 4, r.center.dy),
            align: Alignment.centerLeft);
      case NumericFigureKind.lineAngles:
        final y = area.center.dy + area.height * 0.25;
        final center = Offset(area.center.dx, y);
        final ray = Offset(math.cos(math.pi / 3), -math.sin(math.pi / 3)) *
            math.min(area.width / 2, area.height * 0.9);
        canvas
          ..drawLine(Offset(area.left, y), Offset(area.right, y), line)
          ..drawLine(center, center + ray, line);
        final arc = math.min(28.0, area.height / 3);
        final box = Rect.fromCircle(center: center, radius: arc);
        canvas
          ..drawArc(box, -math.pi / 3, math.pi / 3, false, line)
          ..drawArc(box, -math.pi, 2 * math.pi / 3, false, line);
        put('right', center + Offset(arc + 6, -arc / 3),
            align: Alignment.bottomLeft);
        put('left', center + Offset(-arc - 6, -arc / 2),
            align: Alignment.bottomRight);
    }
  }

  /// Plus grand rectangle de rapport [ratio] (largeur / hauteur) centré.
  static Rect _fit(Rect area, double ratio) {
    var w = area.width;
    var h = w / ratio;
    if (h > area.height) {
      h = area.height;
      w = h * ratio;
    }
    return Rect.fromCenter(center: area.center, width: w, height: h);
  }

  @override
  bool shouldRepaint(NumericFigurePainter oldDelegate) =>
      oldDelegate.figure != figure ||
      oldDelegate.stroke != stroke ||
      oldDelegate.fill != fill ||
      oldDelegate.labelStyle != labelStyle ||
      oldDelegate.textScaler != textScaler;
}
