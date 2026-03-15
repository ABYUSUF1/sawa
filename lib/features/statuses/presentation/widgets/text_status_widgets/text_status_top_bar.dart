import 'package:flutter/material.dart';

/// Top bar with close button, character count badge, and colour picker toggle.
/// Stateless — all state is owned by the parent via callbacks.
class TextStatusTopBar extends StatelessWidget {
  final int charCount;
  final VoidCallback onClose;
  final VoidCallback onColorPicker;

  const TextStatusTopBar({
    super.key,
    required this.charCount,
    required this.onClose,
    required this.onColorPicker,
  });

  @override
  Widget build(BuildContext context) {
    return Padding(
      padding: const EdgeInsets.symmetric(horizontal: 12, vertical: 8),
      child: Row(
        children: [
          PillButton(icon: Icons.close_rounded, onPressed: onClose),
          const Spacer(),

          // AnimatedOpacity: badge fades in as soon as text is entered
          AnimatedOpacity(
            opacity: charCount > 0 ? 1.0 : 0.0,
            duration: const Duration(milliseconds: 200),
            child: DecoratedBox(
              decoration: BoxDecoration(
                color: Colors.black26,
                borderRadius: BorderRadius.circular(20),
              ),
              child: Padding(
                padding: const EdgeInsets.symmetric(
                  horizontal: 10,
                  vertical: 4,
                ),
                child: Text(
                  '$charCount',
                  style: const TextStyle(
                    color: Colors.white70,
                    fontSize: 13,
                    fontWeight: FontWeight.w500,
                  ),
                ),
              ),
            ),
          ),

          const Spacer(),
          PillButton(icon: Icons.palette_outlined, onPressed: onColorPicker),
        ],
      ),
    );
  }
}

/// Reusable semi-transparent circular icon button used in the top bar.
class PillButton extends StatelessWidget {
  final IconData icon;
  final VoidCallback onPressed;

  const PillButton({super.key, required this.icon, required this.onPressed});

  @override
  Widget build(BuildContext context) {
    return Material(
      color: Colors.black26,
      borderRadius: BorderRadius.circular(50),
      child: InkWell(
        borderRadius: BorderRadius.circular(50),
        onTap: onPressed,
        child: Padding(
          padding: const EdgeInsets.all(10),
          child: Icon(icon, color: Colors.white, size: 22),
        ),
      ),
    );
  }
}
