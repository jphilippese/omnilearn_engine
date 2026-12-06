import 'dart:math';

import 'package:flutter/material.dart';

/// Histogramme du temps d'écran sur 7 jours, dessiné par code.
class ScreenTimeChartPainter extends CustomPainter {
  const ScreenTimeChartPainter({
    required this.minutes,
    required this.labels,
    required this.barColor,
    required this.textStyle,
    required this.textScaler,
    this.limitMinutes,
  });

  /// Minutes par jour, du plus ancien à aujourd'hui.
  final List<int> minutes;
  final List<String> labels;
  final Color barColor;

  /// Style des libellés (jeton du thème) ; suit le réglage de taille du
  /// texte via [textScaler] (WCAG 1.4.4).
  final TextStyle textStyle;
  final TextScaler textScaler;

  /// Limite quotidienne du profil (ligne pointillée), si connue.
  final int? limitMinutes;

  /// Hauteur d'une ligne de libellé, une fois le texte mis à l'échelle.
  double get _line =>
      textScaler.scale(textStyle.fontSize ?? 14) * (textStyle.height ?? 1.3);

  @override
  void paint(Canvas canvas, Size size) {
    if (minutes.isEmpty) return;
    final maxValue = [
      ...minutes,
      limitMinutes ?? 0,
      1,
    ].reduce(max).toDouble();
    final line = _line;
    final chartTop = line;
    final chartHeight = max(0.0, size.height - 2 * line);
    final slot = size.width / minutes.length;
    final barWidth = slot * 0.6;
    final bar = Paint()..color = barColor;

    for (var i = 0; i < minutes.length; i++) {
      final h = chartHeight * minutes[i] / maxValue;
      final left = slot * i + (slot - barWidth) / 2;
      final top = chartTop + chartHeight - h;
      canvas.drawRRect(
        RRect.fromRectAndCorners(
          Rect.fromLTWH(left, top, barWidth, h),
          topLeft: const Radius.circular(4),
          topRight: const Radius.circular(4),
        ),
        bar,
      );
      _text(canvas, '${minutes[i]}', Offset(slot * i + slot / 2, top - line));
      _text(
        canvas,
        labels[i],
        Offset(slot * i + slot / 2, size.height - line),
      );
    }

    final limit = limitMinutes;
    if (limit != null && limit > 0) {
      final y = chartTop + chartHeight - chartHeight * limit / maxValue;
      final dash = Paint()
        ..color = (textStyle.color ?? barColor).withValues(alpha: 0.6)
        ..strokeWidth = 1;
      for (var x = 0.0; x < size.width; x += 8) {
        canvas.drawLine(Offset(x, y), Offset(min(x + 4, size.width), y), dash);
      }
    }
  }

  void _text(Canvas canvas, String text, Offset center) {
    final painter = TextPainter(
      text: TextSpan(text: text, style: textStyle),
      textScaler: textScaler,
      textDirection: TextDirection.ltr,
    )..layout();
    painter.paint(canvas, center - Offset(painter.width / 2, 0));
  }

  @override
  bool shouldRepaint(ScreenTimeChartPainter oldDelegate) =>
      oldDelegate.minutes != minutes ||
      oldDelegate.labels != labels ||
      oldDelegate.limitMinutes != limitMinutes ||
      oldDelegate.barColor != barColor ||
      oldDelegate.textStyle != textStyle ||
      oldDelegate.textScaler != textScaler;
}
