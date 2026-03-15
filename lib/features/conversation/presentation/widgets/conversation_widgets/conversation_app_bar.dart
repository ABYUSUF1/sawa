import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:go_router/go_router.dart';
import 'package:iconsax_plus/iconsax_plus.dart';
import 'package:sawa/core/router/app_route_name.dart';
import 'package:sawa/features/conversation/presentation/args/conversation_profile_args.dart';
import '../../../../../core/utils/functions/format_date_time.dart';
import '../../../../../core/riverpod/presence_provider.dart';
import '../../../../contacts/presentation/riverpod/app_contacts_providers.dart';
import '../../args/conversation_args.dart';

class ConversationAppBar extends ConsumerWidget implements PreferredSizeWidget {
  final ConversationArgs args;

  const ConversationAppBar({super.key, required this.args});

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final theme = Theme.of(context);

    // Only watch presence for direct chats with a known room
    final isOnline = args.roomId != null
        ? ref
                  .watch(roomStatusProvider(args.roomId!))
                  .whenData((s) => s.onlineUserIds.contains(args.otherUserId))
                  .value ??
              false
        : false;

    return AppBar(
      backgroundColor: theme.colorScheme.surfaceContainerHigh,
      leadingWidth: 28,
      titleSpacing: 0,
      title: InkWell(
        onTap: () async {
          final fullInfo = await ref
              .read(appContactsNotifierProvider.notifier)
              .getContactByUserId(args.otherUserId);
          if (!context.mounted || fullInfo == null) return;

          context.pushNamed(
            AppRouteNames.conversationProfile,
            extra: ConversationProfileArgs(
              chatRoomId: args.roomId,
              fullUserInfo: fullInfo,
            ),
          );
        },
        child: Row(
          children: [
            const SizedBox(width: 10),
            _Avatar(args: args, isOnline: isOnline, theme: theme),
            const SizedBox(width: 10),
            Expanded(
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Text(
                    args.chatName,
                    style: const TextStyle(
                      fontWeight: FontWeight.w600,
                      fontSize: 16,
                    ),
                    maxLines: 1,
                    overflow: TextOverflow.ellipsis,
                  ),
                  _statusText(theme, isOnline),
                ],
              ),
            ),
          ],
        ),
      ),
      actions: [
        IconButton(
          onPressed: () {},
          icon: const Icon(IconsaxPlusLinear.video),
          tooltip: 'Video call',
        ),
        IconButton(
          onPressed: () {},
          icon: const Icon(IconsaxPlusLinear.call),
          tooltip: 'Voice call',
        ),
        _AppBarMenu(),
      ],
    );
  }

  Widget _statusText(ThemeData theme, bool isOnline) {
    if (isOnline) {
      return const Text(
        'Online',
        style: TextStyle(fontSize: 12, color: Colors.green),
      );
    }

    // TODO: implement last seen
    final lastSeen = null;
    if (lastSeen == null) return const SizedBox.shrink();

    return Text(
      'last seen ${formatDateTime(lastSeen)}',
      style: TextStyle(fontSize: 12, color: theme.colorScheme.onSurfaceVariant),
      maxLines: 1,
      overflow: TextOverflow.ellipsis,
    );
  }

  @override
  Size get preferredSize => const Size.fromHeight(60);
}

class _Avatar extends StatelessWidget {
  final ConversationArgs args;
  final bool isOnline;
  final ThemeData theme;

  const _Avatar({
    required this.args,
    required this.isOnline,
    required this.theme,
  });

  @override
  Widget build(BuildContext context) {
    return Stack(
      children: [
        CircleAvatar(
          radius: 20,
          backgroundColor: theme.colorScheme.primaryContainer,
          backgroundImage: args.chatAvatarUrl != null
              ? NetworkImage(args.chatAvatarUrl!)
              : null,
          child: args.chatAvatarUrl == null
              ? Icon(
                  args.isGroup
                      ? IconsaxPlusLinear.people
                      : IconsaxPlusLinear.user,
                  color: theme.colorScheme.onPrimaryContainer,
                  size: 20,
                )
              : null,
        ),
        if (isOnline)
          Positioned(
            right: 0,
            bottom: 0,
            child: Container(
              width: 12,
              height: 12,
              decoration: BoxDecoration(
                color: Colors.green,
                shape: BoxShape.circle,
                border: Border.all(
                  color: theme.colorScheme.surfaceContainerHigh,
                  width: 2,
                ),
              ),
            ),
          ),
      ],
    );
  }
}

class _AppBarMenu extends StatelessWidget {
  @override
  Widget build(BuildContext context) {
    return PopupMenuButton<String>(
      itemBuilder: (_) => const [
        PopupMenuItem(
          value: 'search',
          child: ListTile(
            leading: Icon(Icons.search),
            title: Text('Search'),
            dense: true,
          ),
        ),
        PopupMenuItem(
          value: 'mute',
          child: ListTile(
            leading: Icon(Icons.notifications_off_outlined),
            title: Text('Mute'),
            dense: true,
          ),
        ),
        PopupMenuItem(
          value: 'clear',
          child: ListTile(
            leading: Icon(Icons.delete_outline),
            title: Text('Clear chat'),
            dense: true,
          ),
        ),
      ],
    );
  }
}
