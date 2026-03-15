import 'package:flutter/material.dart';
import 'package:iconsax_plus/iconsax_plus.dart';
import 'package:sawa/core/theme/app_colors.dart';

class ConversationQuickTools extends StatelessWidget {
  const ConversationQuickTools({super.key});

  @override
  Widget build(BuildContext context) {
    // Row spacing helps manage gaps without manual SizedBoxes
    return Padding(
      padding: const EdgeInsets.symmetric(horizontal: 16.0),
      child: Row(
        children: [
          _QuickToolItem(
            icon: IconsaxPlusLinear.call,
            label: "Call",
            onTap: () {},
          ),
          const SizedBox(width: 12), // Spacing between items
          _QuickToolItem(
            icon: IconsaxPlusLinear.video,
            label: "Video",
            onTap: () {},
          ),
          const SizedBox(width: 12),
          _QuickToolItem(
            icon: IconsaxPlusLinear.message_search,
            label: "Search",
            onTap: () {},
          ),
        ],
      ),
    );
  }
}

class _QuickToolItem extends StatelessWidget {
  final IconData icon;
  final String label;
  final VoidCallback onTap;

  const _QuickToolItem({
    required this.icon,
    required this.label,
    required this.onTap,
  });

  @override
  Widget build(BuildContext context) {
    final theme = Theme.of(context);

    // Expanded here ensures every item takes an equal portion of the Row's width
    return Expanded(
      child: Material(
        color: Colors.transparent,
        child: InkWell(
          onTap: onTap,
          borderRadius: BorderRadius.circular(12),
          child: Container(
            padding: const EdgeInsets.symmetric(vertical: 12),
            decoration: BoxDecoration(
              border: Border.all(color: theme.colorScheme.outline),
              borderRadius: BorderRadius.circular(12),
            ),
            child: Column(
              mainAxisSize: MainAxisSize.min,
              children: [
                Icon(icon, size: 22, color: AppColors.seedColor),
                const SizedBox(height: 8),
                Text(label),
              ],
            ),
          ),
        ),
      ),
    );
  }
}
