import 'package:flutter/material.dart';

class EmptyPanelWidget extends StatelessWidget {
  final String title;
  final String subtitle;
  final IconData icon;
  const EmptyPanelWidget({
    super.key,
    required this.title,
    required this.subtitle,
    required this.icon,
  });

  @override
  Widget build(BuildContext context) {
    final theme = Theme.of(context);
    final color = theme.colorScheme.onSurfaceVariant;
    return Center(
      child: Column(
        mainAxisSize: MainAxisSize.min,
        spacing: 12,
        children: [
          Icon(icon, size: 64, color: color),
          const SizedBox(height: 12),
          Text(title, style: theme.textTheme.titleLarge),
          Text(
            subtitle,
            style: theme.textTheme.bodyMedium?.copyWith(color: color),
          ),
        ],
      ),
    );
  }
}
