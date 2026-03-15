import 'package:flutter/material.dart';

/// Row of segmented progress bars — one per status.
/// [controller] drives the active segment (0.0 → 1.0).
/// Completed segments are full; future segments are empty.
class StatusProgressBars extends StatelessWidget {
  final int count;
  final int currentIndex;
  final Animation<double> controller; // 0→1 for the active segment

  const StatusProgressBars({
    super.key,
    required this.count,
    required this.currentIndex,
    required this.controller,
  });

  @override
  Widget build(BuildContext context) {
    return Row(
      children: List.generate(count, (i) {
        return Expanded(
          child: Padding(
            padding: EdgeInsets.only(right: i < count - 1 ? 4 : 0),
            child: _Segment(
              state: i < currentIndex
                  ? _SegmentState.complete
                  : i == currentIndex
                  ? _SegmentState.active
                  : _SegmentState.empty,
              controller: controller,
            ),
          ),
        );
      }),
    );
  }
}

enum _SegmentState { complete, active, empty }

class _Segment extends StatelessWidget {
  final _SegmentState state;
  final Animation<double> controller;

  const _Segment({required this.state, required this.controller});

  @override
  Widget build(BuildContext context) {
    return ClipRRect(
      borderRadius: BorderRadius.circular(2),
      child: SizedBox(
        height: 3,
        child: state == _SegmentState.active
            // Only the active segment is animated
            ? AnimatedBuilder(
                animation: controller,
                builder: (_, __) => LinearProgressIndicator(
                  value: controller.value,
                  backgroundColor: Colors.white30,
                  valueColor: const AlwaysStoppedAnimation<Color>(Colors.white),
                ),
              )
            : LinearProgressIndicator(
                value: state == _SegmentState.complete ? 1.0 : 0.0,
                backgroundColor: Colors.white30,
                valueColor: const AlwaysStoppedAnimation<Color>(Colors.white),
              ),
      ),
    );
  }
}
