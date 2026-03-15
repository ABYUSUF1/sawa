import 'package:flutter/material.dart';

/// Horizontal colour swatch list with cancel/done actions.
/// Stateless — selection state lives in the Riverpod notifier.
class ColorPickerPanel extends StatelessWidget {
  final List<Color> colors;
  final Color selectedColor;
  final ValueChanged<Color> onColorTap;
  final VoidCallback onCancel;
  final VoidCallback onDone;

  const ColorPickerPanel({
    super.key,
    required this.colors,
    required this.selectedColor,
    required this.onColorTap,
    required this.onCancel,
    required this.onDone,
  });

  @override
  Widget build(BuildContext context) {
    return DecoratedBox(
      decoration: BoxDecoration(
        color: Colors.black.withOpacity(0.28),
        borderRadius: BorderRadius.circular(20),
      ),
      child: Padding(
        padding: const EdgeInsets.fromLTRB(0, 0, 0, 8),
        child: Column(
          mainAxisSize: MainAxisSize.min,
          children: [
            _ActionRow(onCancel: onCancel, onDone: onDone),
            _ColorSwatchList(
              colors: colors,
              selectedColor: selectedColor,
              onColorTap: onColorTap,
            ),
          ],
        ),
      ),
    );
  }
}

// ── Cancel / Done row ─────────────────────────────────────────────────────────

class _ActionRow extends StatelessWidget {
  final VoidCallback onCancel;
  final VoidCallback onDone;

  const _ActionRow({required this.onCancel, required this.onDone});

  @override
  Widget build(BuildContext context) {
    return Padding(
      padding: const EdgeInsets.fromLTRB(8, 4, 8, 0),
      child: Row(
        mainAxisAlignment: MainAxisAlignment.spaceBetween,
        children: [
          TextButton(
            onPressed: onCancel,
            child: const Text(
              'Cancel',
              style: TextStyle(color: Colors.white60, fontSize: 15),
            ),
          ),
          const Text(
            'Background',
            style: TextStyle(
              color: Colors.white,
              fontSize: 14,
              fontWeight: FontWeight.w600,
              letterSpacing: 0.2,
            ),
          ),
          TextButton(
            onPressed: onDone,
            child: const Text(
              'Done',
              style: TextStyle(
                color: Colors.white,
                fontSize: 15,
                fontWeight: FontWeight.w700,
              ),
            ),
          ),
        ],
      ),
    );
  }
}

// ── Horizontal swatch list ────────────────────────────────────────────────────

class _ColorSwatchList extends StatelessWidget {
  final List<Color> colors;
  final Color selectedColor;
  final ValueChanged<Color> onColorTap;

  const _ColorSwatchList({
    required this.colors,
    required this.selectedColor,
    required this.onColorTap,
  });

  @override
  Widget build(BuildContext context) {
    return SizedBox(
      height: 64,
      child: ListView.separated(
        scrollDirection: Axis.horizontal,
        padding: const EdgeInsets.fromLTRB(16, 4, 16, 8),
        itemCount: colors.length,
        separatorBuilder: (_, __) => const SizedBox(width: 12),
        itemBuilder: (_, index) {
          final color = colors[index];
          final isSelected = selectedColor.value == color.value;
          return _ColorSwatch(
            // Stable key prevents unnecessary AnimatedContainer resets
            key: ValueKey(color.value),
            color: color,
            isSelected: isSelected,
            onTap: () => onColorTap(color),
          );
        },
      ),
    );
  }
}

// ── Single swatch ─────────────────────────────────────────────────────────────

class _ColorSwatch extends StatelessWidget {
  final Color color;
  final bool isSelected;
  final VoidCallback onTap;

  const _ColorSwatch({
    super.key,
    required this.color,
    required this.isSelected,
    required this.onTap,
  });

  @override
  Widget build(BuildContext context) {
    return GestureDetector(
      onTap: onTap,
      child: AnimatedContainer(
        duration: const Duration(milliseconds: 180),
        curve: Curves.easeOut,
        width: isSelected ? 52 : 44,
        height: isSelected ? 52 : 44,
        decoration: BoxDecoration(
          color: color,
          shape: BoxShape.circle,
          border: Border.all(
            color: isSelected ? Colors.white : Colors.white.withOpacity(0.15),
            width: isSelected ? 3 : 1.5,
          ),
          boxShadow: isSelected
              ? [
                  BoxShadow(
                    color: color.withOpacity(0.6),
                    blurRadius: 12,
                    spreadRadius: 2,
                  ),
                ]
              : null,
        ),
        child: isSelected
            ? const Icon(Icons.check_rounded, color: Colors.white, size: 20)
            : null,
      ),
    );
  }
}
