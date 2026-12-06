import 'dart:math';

import 'package:flutter/material.dart';

/// Balance à deux plateaux : elle penche du côté qui a le plus d'atomes et
/// reste horizontale quand chaque élément est équilibré.
class BalancePainter extends CustomPainter {
  const BalancePainter({
    required this.left,
    required this.right,
    required this.balanced,
    required this.color,
    required this.okColor,
    this.angle,
  });

  /// Angle affiché (animé par la vue) ; défaut : [tiltFor].
  final double? angle;

  /// Nombre total d'atomes de chaque côté.
  final int left;
  final int right;

  /// Tous les éléments sont équilibrés (le total seul ne suffit pas).
  final bool balanced;
  final Color color;
  final Color okColor;

  static const maxTilt = 0.30;

  /// Angle du fléau (radians, positif : le plateau gauche descend).
  static double tiltFor(int left, int right, bool balanced) {
    if (balanced) return 0;
    final total = max(left + right, 1);
    final diff = (left - right) / total;
    // Totaux égaux mais éléments déséquilibrés : légère inclinaison.
    if (diff == 0) return 0.06;
    return (diff * 1.5).clamp(-maxTilt, maxTilt);
  }

  @override
  void paint(Canvas canvas, Size size) {
    final stroke = Paint()
      ..color = balanced ? okColor : color
      ..strokeWidth = 4
      ..strokeCap = StrokeCap.round
      ..style = PaintingStyle.stroke;
    final fill = Paint()
      ..color = (balanced ? okColor : color).withValues(alpha: 0.25);

    final pivot = Offset(size.width / 2, size.height * 0.25);
    // Pied.
    canvas.drawLine(pivot, Offset(pivot.dx, size.height - 6), stroke);
    canvas.drawLine(
      Offset(pivot.dx - 30, size.height - 6),
      Offset(pivot.dx + 30, size.height - 6),
      stroke,
    );
    canvas.drawCircle(pivot, 6, Paint()..color = stroke.color);

    final angle = this.angle ?? tiltFor(left, right, balanced);
    final arm = size.width * 0.38;
    final dx = cos(angle) * arm;
    final dy = sin(angle) * arm;
    final leftEnd = Offset(pivot.dx - dx, pivot.dy + dy);
    final rightEnd = Offset(pivot.dx + dx, pivot.dy - dy);
    canvas.drawLine(leftEnd, rightEnd, stroke);

    for (final end in [leftEnd, rightEnd]) {
      final panTop = end + Offset(0, size.height * 0.30);
      canvas.drawLine(end, panTop + const Offset(-24, 0), stroke);
      canvas.drawLine(end, panTop + const Offset(24, 0), stroke);
      final pan = Path()
        ..moveTo(panTop.dx - 32, panTop.dy)
        ..quadraticBezierTo(
            panTop.dx, panTop.dy + 22, panTop.dx + 32, panTop.dy)
        ..close();
      canvas.drawPath(pan, fill);
      canvas.drawPath(pan, stroke);
    }
  }

  @override
  bool shouldRepaint(BalancePainter oldDelegate) =>
      oldDelegate.angle != angle ||
      oldDelegate.left != left ||
      oldDelegate.right != right ||
      oldDelegate.balanced != balanced ||
      oldDelegate.color != color;
}
