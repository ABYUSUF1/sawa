import 'dart:math';

import 'package:flutter/material.dart';

class StatusRing extends StatelessWidget {
  final int total;
  final int viewed;
  final double size;
  final Widget child;

  const StatusRing({
    super.key,
    required this.total,
    required this.viewed,
    required this.child,
    this.size = 64, // Slightly larger to breathe
  });

  @override
  Widget build(BuildContext context) {
    final theme = Theme.of(context);

    return SizedBox(
      width: size,
      height: size,
      child: AspectRatio(
        aspectRatio: 1.0, // Forces the painter's area to be square
        child: CustomPaint(
          painter: _StatusRingPainter(
            total: total,
            viewed: viewed,
            activeColor: theme.colorScheme.primary,
            viewedColor: theme.colorScheme.outlineVariant,
            strokeWidth: 3.0,
          ),
          child: Center(
            child: SizedBox(
              // Scale the inner child to fit inside the ring's stroke
              width: size * 0.8,
              height: size * 0.8,
              child: child,
            ),
          ),
        ),
      ),
    );
  }
}

class _StatusRingPainter extends CustomPainter {
  final int total;
  final int viewed;
  final Color activeColor;
  final Color viewedColor;
  final double strokeWidth;

  _StatusRingPainter({
    required this.total,
    required this.viewed,
    required this.activeColor,
    required this.viewedColor,
    required this.strokeWidth,
  });

  @override
  void paint(Canvas canvas, Size size) {
    if (total <= 0) return;

    // 1. FORCE CIRCULARITY: Find the shortest side to determine the diameter
    final double side = min(size.width, size.height);
    final double radius = (side / 2) - (strokeWidth / 2);
    final Offset center = Offset(size.width / 2, size.height / 2);

    // 2. Define the bounding box as a perfect square centered in the space
    final Rect rect = Rect.fromCircle(center: center, radius: radius);

    final paint = Paint()
      ..style = PaintingStyle.stroke
      ..strokeWidth = strokeWidth
      ..strokeCap = StrokeCap.round;

    // Case: Only one status segment (Full Circle)
    if (total == 1) {
      paint.color = viewed > 0 ? viewedColor : activeColor;
      canvas.drawArc(rect, 0, 2 * pi, false, paint);
      return;
    }

    // Adjust gap size based on total segments
    final double gap = total > 20 ? 0.05 : 0.2;
    final double totalGapAngle = gap * total;
    final double sweep = (2 * pi - totalGapAngle) / total;

    for (int i = 0; i < total; i++) {
      // If ALL statuses are viewed (viewed == total), make everything grey
      paint.color = (i < viewed || viewed == total) ? viewedColor : activeColor;

      final start = (-pi / 2) + (i * (sweep + gap));

      canvas.drawArc(rect, start, sweep, false, paint);
    }
  }

  @override
  bool shouldRepaint(covariant _StatusRingPainter oldDelegate) {
    return oldDelegate.total != total ||
        oldDelegate.viewed != viewed ||
        oldDelegate.activeColor != activeColor;
  }
}
