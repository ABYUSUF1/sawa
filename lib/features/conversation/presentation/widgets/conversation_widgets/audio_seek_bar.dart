import 'package:flutter/material.dart';
import 'static_wave_painter.dart';

/// A tappable + draggable waveform seek bar with a draggable thumb circle.
class AudioSeekBar extends StatefulWidget {
  final List<double> samples;
  final double progress; // 0.0 – 1.0, driven by the player
  final Color activeColor;
  final Color inactiveColor;
  final ValueChanged<double> onSeek; // called continuously while dragging
  final ValueChanged<double> onSeekEnd; // called once on finger-up

  const AudioSeekBar({
    super.key,
    required this.samples,
    required this.progress,
    required this.activeColor,
    required this.inactiveColor,
    required this.onSeek,
    required this.onSeekEnd,
  });

  @override
  State<AudioSeekBar> createState() => _AudioSeekBarState();
}

class _AudioSeekBarState extends State<AudioSeekBar> {
  double? _scrubProgress;
  bool _isDragging = false;

  static const double _barHeight = 30.0;
  static const double _thumbRadius = 5.0;
  // Slightly larger hit area so small fingers can grab the thumb easily
  static const double _thumbHitSlop = 12.0;

  double _clamp(double v) => v.clamp(0.0, 1.0);

  double _progressFromDx(double maxWidth, double dx) => _clamp(dx / maxWidth);

  double get _displayProgress => _scrubProgress ?? widget.progress;

  @override
  Widget build(BuildContext context) {
    return LayoutBuilder(
      builder: (context, constraints) {
        final width = constraints.maxWidth;
        final thumbX = _displayProgress * width;

        return GestureDetector(
          behavior: HitTestBehavior.opaque,
          // ── tap ──────────────────────────────────────────────────────────
          onTapDown: (d) {
            final p = _progressFromDx(width, d.localPosition.dx);
            setState(() => _scrubProgress = p);
            widget.onSeek(p);
          },
          onTapUp: (d) {
            final p = _progressFromDx(width, d.localPosition.dx);
            setState(() => _scrubProgress = null);
            widget.onSeekEnd(p);
          },
          onTapCancel: () => setState(() {
            _scrubProgress = null;
            _isDragging = false;
          }),
          // ── drag ─────────────────────────────────────────────────────────
          onHorizontalDragStart: (d) {
            final p = _progressFromDx(width, d.localPosition.dx);
            setState(() {
              _scrubProgress = p;
              _isDragging = true;
            });
            widget.onSeek(p);
          },
          onHorizontalDragUpdate: (d) {
            final p = _progressFromDx(width, d.localPosition.dx);
            setState(() => _scrubProgress = p);
            widget.onSeek(p);
          },
          onHorizontalDragEnd: (_) {
            if (_scrubProgress != null) {
              widget.onSeekEnd(_scrubProgress!);
            }
            setState(() {
              _scrubProgress = null;
              _isDragging = false;
            });
          },
          onHorizontalDragCancel: () => setState(() {
            _scrubProgress = null;
            _isDragging = false;
          }),
          // ── visual ───────────────────────────────────────────────────────
          child: SizedBox(
            height: _barHeight,
            width: double.infinity,
            child: Stack(
              clipBehavior: Clip.none,
              children: [
                // Waveform
                Positioned.fill(
                  child: CustomPaint(
                    painter: StaticWavePainter(
                      samples: widget.samples,
                      progress: _displayProgress,
                      activeColor: widget.activeColor,
                      inactiveColor: widget.inactiveColor,
                    ),
                  ),
                ),

                // Thumb circle — sits on top of the waveform at the seek position
                Positioned(
                  left: thumbX - _thumbHitSlop,
                  top: 0,
                  bottom: 0,
                  width: _thumbHitSlop * 2,
                  child: Center(
                    child: AnimatedContainer(
                      duration: const Duration(milliseconds: 120),
                      curve: Curves.easeOut,
                      width: _isDragging
                          ? (_thumbRadius + 2) *
                                2 // grows slightly on drag
                          : _thumbRadius * 2,
                      height: _isDragging
                          ? (_thumbRadius + 2) * 2
                          : _thumbRadius * 2,
                      decoration: BoxDecoration(
                        shape: BoxShape.circle,
                        color: widget.activeColor,
                        boxShadow: [
                          BoxShadow(
                            color: widget.activeColor.withOpacity(0.35),
                            blurRadius: _isDragging ? 6 : 3,
                            spreadRadius: _isDragging ? 1 : 0,
                          ),
                        ],
                      ),
                    ),
                  ),
                ),
              ],
            ),
          ),
        );
      },
    );
  }
}
