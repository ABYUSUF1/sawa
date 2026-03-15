import 'dart:math';

import 'package:flutter/material.dart';

class StaticWavePainter extends CustomPainter {
  final List<double> samples;
  final double progress;
  final Color activeColor;
  final Color inactiveColor;
  final double barWidth;
  final double gap;

  StaticWavePainter({
    required this.samples,
    required this.progress,
    required this.activeColor,
    required this.inactiveColor,
    this.barWidth = 2.5,
    this.gap = 1.5,
  });

  @override
  void paint(Canvas canvas, Size size) {
    final paint = Paint()..style = PaintingStyle.fill;
    final centerY = size.height / 2;

    // Calculate spacing so the bars NEVER exceed the size.width
    // Total Width = (samples.length * barWidth) + ((samples.length - 1) * gap)
    final double totalGapWidth = gap * (samples.length - 1);
    final double availableBarWidth =
        (size.width - totalGapWidth) / samples.length;

    // Use the smaller of our preferred width or the calculated available width
    final double effectiveBarWidth = min(barWidth, availableBarWidth);

    for (var i = 0; i < samples.length; i++) {
      final barProgress = i / samples.length;
      paint.color = barProgress < progress ? activeColor : inactiveColor;

      double amplitudeHeight = pow(samples[i], 0.7) * size.height;
      double finalHeight = max(effectiveBarWidth, amplitudeHeight);

      final rect = Rect.fromCenter(
        // Use i * (effectiveBarWidth + gap) to space them perfectly
        center: Offset(
          i * (effectiveBarWidth + gap) + (effectiveBarWidth / 2),
          centerY,
        ),
        width: effectiveBarWidth,
        height: finalHeight,
      );

      canvas.drawRRect(
        RRect.fromRectAndRadius(rect, Radius.circular(effectiveBarWidth / 2)),
        paint,
      );
    }
  }

  @override
  bool shouldRepaint(StaticWavePainter oldDelegate) =>
      oldDelegate.progress != progress;
}
