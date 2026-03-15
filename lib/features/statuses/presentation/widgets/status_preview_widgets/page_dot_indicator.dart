import 'package:flutter/material.dart';

/// Animated pill-dot indicator for a [PageView].
/// Stateless — driven entirely by [currentIndex] from a [ValueNotifier]
/// in the parent, so no internal state is needed here.
class PageDotIndicator extends StatelessWidget {
  final int total;
  final int currentIndex;

  const PageDotIndicator({
    super.key,
    required this.total,
    required this.currentIndex,
  });

  @override
  Widget build(BuildContext context) {
    return Padding(
      padding: const EdgeInsets.symmetric(vertical: 12),
      child: Row(
        mainAxisAlignment: MainAxisAlignment.center,
        children: List.generate(total, (i) {
          final active = i == currentIndex;
          return AnimatedContainer(
            duration: const Duration(milliseconds: 200),
            curve: Curves.easeOut,
            margin: const EdgeInsets.symmetric(horizontal: 3),
            width: active ? 20 : 6,
            height: 6,
            decoration: BoxDecoration(
              color: active ? Colors.white : Colors.white.withOpacity(0.4),
              borderRadius: BorderRadius.circular(3),
            ),
          );
        }),
      ),
    );
  }
}
