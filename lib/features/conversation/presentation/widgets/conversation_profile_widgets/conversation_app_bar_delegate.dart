import 'dart:ui';

import 'package:flutter/material.dart';
import 'package:sawa/features/conversation/presentation/widgets/conversation_profile_widgets/conversation_app_bar_actions.dart';

import '../../args/conversation_profile_args.dart';
import 'conversation_profile_avatar.dart';

class ConversationAppBarDelegate extends SliverPersistentHeaderDelegate {
  final ConversationProfileArgs args;
  final double expandedHeight;

  // Constants for layout
  static const double startRadius = 60;
  static const double endRadius = 20;
  static const double endLeftPosition = 56.0;

  const ConversationAppBarDelegate({
    required this.args,
    this.expandedHeight = 250,
  });

  @override
  Widget build(
    BuildContext context,
    double shrinkOffset,
    bool overlapsContent,
  ) {
    final theme = Theme.of(context);
    final media = MediaQuery.of(context);

    // --- 1. Math Section ---
    final totalRange = maxExtent - minExtent;
    final progress = (shrinkOffset / (totalRange > 0 ? totalRange : 1)).clamp(
      0.0,
      1.0,
    );

    // Calculate safe padding (status bar animation)
    final safeTopPadding = lerpDouble(media.padding.top, 0, progress)!;

    // Avatar Math
    const startDiameter = startRadius * 2;
    const endDiameter = endRadius * 2;

    final startLeft = (media.size.width - startDiameter) / 2;
    final startTop = safeTopPadding + 8;
    final endTop = safeTopPadding + (kToolbarHeight - endDiameter) / 2;

    // Linear interpolations for position and size
    final left = lerpDouble(startLeft, endLeftPosition, progress)!;
    final top = lerpDouble(startTop, endTop, progress)!;
    final size = lerpDouble(startDiameter, endDiameter, progress)!;

    // Title Math (Opacity)
    final titleOpacity = (progress - 0.8).clamp(0.0, 0.2) * 5;

    const titleLeft = endLeftPosition + endDiameter + 12.0;
    final titleTop = safeTopPadding + (kToolbarHeight - 20) / 2;

    // --- 2. Render Section ---
    return ColoredBox(
      color: theme.colorScheme.surfaceContainerHigh,
      child: Stack(
        clipBehavior: Clip.none,
        children: [
          // Static Action Buttons (Back & Menu)
          // We pass the top padding, but the buttons themselves are const
          Positioned(
            left: 4,
            right: 4,
            top: safeTopPadding > 0 ? 4 : 0,
            child: const ConversationAppBarActions(),
          ),

          // The Avatar
          Positioned(
            left: left,
            top: top,
            child: ConversationProfileAvatar(
              size: size,
              userImage: args.profileImageUrl,
            ),
          ),

          // The Title
          // Only mount the Positioned widget if opacity > 0 for performance
          if (titleOpacity > 0)
            Positioned(
              left: titleLeft,
              top: titleTop,
              child: Opacity(
                opacity: titleOpacity,
                child: Text(args.name, style: theme.textTheme.titleMedium),
              ),
            ),
        ],
      ),
    );
  }

  @override
  double get maxExtent => expandedHeight;

  @override
  double get minExtent => kToolbarHeight + 8;

  @override
  bool shouldRebuild(covariant ConversationAppBarDelegate oldDelegate) {
    return args != oldDelegate.args ||
        expandedHeight != oldDelegate.expandedHeight;
  }
}
