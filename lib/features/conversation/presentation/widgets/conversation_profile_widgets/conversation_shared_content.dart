import 'package:flutter/material.dart';

class ConversationSharedContent extends StatelessWidget {
  const ConversationSharedContent({super.key});

  @override
  Widget build(BuildContext context) {
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        // 1. Header Section
        _SharedContentHeader(
          count: 117,
          onTap: () => print("Open full gallery"),
        ),

        const SizedBox(height: 4),

        // 2. Horizontal Preview List
        SizedBox(
          height: 100, // Fixed height for the preview items
          child: ListView.separated(
            scrollDirection: Axis.horizontal,
            padding: const EdgeInsets.symmetric(horizontal: 16),
            itemCount: 11, // 10 items + 1 "More" button
            separatorBuilder: (context, index) => const SizedBox(width: 8),
            itemBuilder: (context, index) {
              if (index == 10) {
                return const _MoreButton();
              }
              return const _MediaPreviewItem();
            },
          ),
        ),
      ],
    );
  }
}

/// Separated Header Widget
class _SharedContentHeader extends StatelessWidget {
  final int count;
  final VoidCallback onTap;

  const _SharedContentHeader({required this.count, required this.onTap});

  @override
  Widget build(BuildContext context) {
    final theme = Theme.of(context);
    return InkWell(
      onTap: onTap,
      child: Padding(
        padding: const EdgeInsets.symmetric(horizontal: 16, vertical: 8),
        child: Row(
          children: [
            Text(
              "Media, links and docs",
              style: theme.textTheme.titleSmall?.copyWith(
                color: theme.colorScheme.onSurfaceVariant,
              ),
            ),
            const Spacer(),
            Text(
              "$count",
              style: theme.textTheme.bodyMedium?.copyWith(
                color: theme.colorScheme.onSurfaceVariant,
              ),
            ),
            const SizedBox(width: 4),
            Icon(
              Icons.arrow_forward_ios_rounded,
              color: theme.colorScheme.onSurfaceVariant,
              size: 14,
            ),
          ],
        ),
      ),
    );
  }
}

/// Individual Media Item
class _MediaPreviewItem extends StatelessWidget {
  const _MediaPreviewItem();

  @override
  Widget build(BuildContext context) {
    final theme = Theme.of(context);
    return Container(
      width: 100,
      decoration: BoxDecoration(
        color: theme.colorScheme.surfaceContainerHighest,
        borderRadius: BorderRadius.circular(8),
        // Adding a placeholder icon or image logic here
      ),
      child: Icon(Icons.image, color: theme.colorScheme.onSurfaceVariant),
    );
  }
}

/// The "More" button at the end of the list
class _MoreButton extends StatelessWidget {
  const _MoreButton();

  @override
  Widget build(BuildContext context) {
    final theme = Theme.of(context);
    return Container(
      width: 100,
      decoration: BoxDecoration(
        border: Border.all(color: theme.colorScheme.outlineVariant),
        borderRadius: BorderRadius.circular(8),
      ),
      child: Column(
        mainAxisAlignment: MainAxisAlignment.center,
        children: [
          Icon(Icons.add, color: theme.colorScheme.primary),
          Text(
            "More",
            style: theme.textTheme.labelMedium?.copyWith(
              color: theme.colorScheme.primary,
            ),
          ),
        ],
      ),
    );
  }
}
