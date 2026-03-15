import 'package:flutter/material.dart';
import 'package:sawa/core/utils/functions/format_phone_number.dart';
import 'package:sawa/features/conversation/presentation/widgets/conversation_profile_widgets/conversation_app_bar_delegate.dart';
import 'package:sawa/features/conversation/presentation/widgets/conversation_profile_widgets/conversation_quick_tools.dart';
import 'package:sawa/features/conversation/presentation/widgets/conversation_profile_widgets/conversation_settings.dart';
import 'package:sawa/features/conversation/presentation/widgets/conversation_profile_widgets/conversation_shared_content.dart';

import '../args/conversation_profile_args.dart';

class ConversationProfileView extends StatelessWidget {
  final ConversationProfileArgs args;

  const ConversationProfileView({super.key, required this.args});

  @override
  Widget build(BuildContext context) {
    final theme = Theme.of(context);

    return Scaffold(
      backgroundColor: theme.colorScheme.surfaceContainerHigh,
      body: SafeArea(
        child: CustomScrollView(
          slivers: [
            // Header
            SliverPersistentHeader(
              pinned: true,
              delegate: ConversationAppBarDelegate(
                args: args,
                expandedHeight: 140,
              ),
            ),

            // Body
            SliverToBoxAdapter(
              child: Column(
                children: [
                  Text(args.name, style: theme.textTheme.titleLarge),
                  const SizedBox(height: 4),
                  Text(
                    formatPhoneForUI(args.phoneNumber!),
                    style: theme.textTheme.bodyMedium?.copyWith(
                      color: theme.colorScheme.onSurfaceVariant,
                    ),
                  ),
                  const SizedBox(height: 16),
                  RepaintBoundary(
                    child: Column(
                      spacing: 16,
                      children: [
                        const ConversationQuickTools(),
                        const ConversationSharedContent(),
                        ConversationSettings(args: args),
                        const SizedBox(height: 16),
                      ],
                    ),
                  ),
                ],
              ),
            ),
          ],
        ),
      ),
    );
  }
}
