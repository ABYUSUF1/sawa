import 'package:flutter/material.dart';
import 'package:iconsax_plus/iconsax_plus.dart';

class StatusAppBar extends StatelessWidget {
  const StatusAppBar({super.key});

  @override
  Widget build(BuildContext context) {
    final colors = Theme.of(context).colorScheme;

    return SliverAppBar(
      pinned: true,
      backgroundColor: colors.surfaceContainerHigh,
      title: const Text("Statuses"),
      actions: [
        IconButton(
          onPressed: () {},
          icon: const Icon(IconsaxPlusLinear.search_normal_1),
        ),
        // ... (PopupMenuButton remains the same)
      ],
    );
  }
}
