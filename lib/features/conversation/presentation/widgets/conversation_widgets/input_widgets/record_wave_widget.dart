import 'dart:async';
import 'dart:math';
import 'package:flutter/material.dart';

class RecordWaveWidget extends StatefulWidget {
  final Stream<double> amplitudeStream;
  final int sampleCount;
  final double height;
  final Color color;
  final double barWidth;
  final double gap;
  final double smoothing;

  const RecordWaveWidget({
    super.key,
    required this.amplitudeStream,
    this.sampleCount = 45, // Slightly more samples looks better
    this.height = 40,
    this.color = const Color(0xFF25D366), // WhatsApp Green
    this.barWidth = 3,
    this.gap = 2,
    this.smoothing = 0.3,
  });

  @override
  State<RecordWaveWidget> createState() => _RecordWaveWidgetState();
}

class _RecordWaveWidgetState extends State<RecordWaveWidget> {
  late List<double> _samples;
  StreamSubscription<double>? _sub;

  @override
  void initState() {
    super.initState();
    _samples = List<double>.filled(widget.sampleCount, 0.0);
    _subscribe();
  }

  void _subscribe() {
    _sub = widget.amplitudeStream.listen((rawValue) {
      if (!mounted) return;

      setState(() {
        // Normalize
        double v = rawValue.clamp(0.0, 1.0);

        // Exponential smoothing
        final s = widget.smoothing.clamp(0.0, 0.99);
        final previous = _samples.last;
        v = (previous * s) + (v * (1 - s));

        // Shift samples left (oldest out, newest in)
        for (var i = 0; i < _samples.length - 1; i++) {
          _samples[i] = _samples[i + 1];
        }
        _samples[_samples.length - 1] = v;
      });
    });
  }

  @override
  void didUpdateWidget(RecordWaveWidget oldWidget) {
    super.didUpdateWidget(oldWidget);
    if (oldWidget.amplitudeStream != widget.amplitudeStream) {
      _sub?.cancel();
      _subscribe();
    }
  }

  @override
  void dispose() {
    _sub?.cancel();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    return SizedBox(
      height: widget.height,
      width: double.infinity,
      child: RepaintBoundary(
        child: CustomPaint(
          painter: _WavePainter(
            samples: _samples,
            color: widget.color,
            barWidth: widget.barWidth,
            gap: widget.gap,
          ),
        ),
      ),
    );
  }
}

class _WavePainter extends CustomPainter {
  final List<double> samples;
  final Color color;
  final double barWidth;
  final double gap;

  _WavePainter({
    required this.samples,
    required this.color,
    required this.barWidth,
    required this.gap,
  });

  @override
  void paint(Canvas canvas, Size size) {
    final paint = Paint()
      ..color = color
      ..style = PaintingStyle.fill;

    final centerY = size.height / 2;
    final totalBarWidth = barWidth + gap;

    // We start drawing from the right to the left (WhatsApp style)
    // or center it if the container is wide.
    final totalContentWidth = samples.length * totalBarWidth - gap;
    double x = (size.width + totalContentWidth) / 2 - barWidth;

    // Minimum bar height (the "dot" look when silent)
    final minBarHeight = barWidth;

    for (var i = samples.length - 1; i >= 0; i--) {
      // Calculate height with a slight non-linear boost for visual pop
      double amplitudeHeight = pow(samples[i], 0.7) * size.height;

      // Ensure the bar is never shorter than its width (rounded dot)
      double finalHeight = max(minBarHeight, amplitudeHeight);

      // Create a single centered rectangle
      final rect = Rect.fromCenter(
        center: Offset(x, centerY),
        width: barWidth,
        height: finalHeight,
      );

      // Draw as a rounded rectangle
      canvas.drawRRect(
        RRect.fromRectAndRadius(rect, Radius.circular(barWidth / 2)),
        paint,
      );

      x -= totalBarWidth;

      // Stop drawing if we go off-screen to the left
      if (x < -barWidth) break;
    }
  }

  @override
  bool shouldRepaint(covariant _WavePainter oldDelegate) => true;
}
