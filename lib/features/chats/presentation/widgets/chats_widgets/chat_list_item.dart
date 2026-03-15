import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:iconsax_plus/iconsax_plus.dart';
import '../../../../../core/layout/main_layout/panel_navigator.dart';
import '../../../../../core/router/app_route_name.dart';
import '../../../../../core/utils/enums/message_type.dart';
import '../../../../../core/utils/functions/format_date_time.dart';
import '../../../../../core/widgets/message_status_icon.dart';
import '../../../../conversation/presentation/args/conversation_args.dart';
import '../../../../conversation/presentation/views/conversation_view.dart';
import '../../../domain/entity/chat_list_item_entity.dart';

class ChatListItem extends ConsumerWidget {
  final ChatListItemEntity chatListItem;
  final int index;
  final VoidCallback onPin;
  final VoidCallback onArchive;
  final VoidCallback onMute;

  // onDelete intentionally removed — deleteChat requires a server-side RPC
  // that is not yet implemented. Add back when that feature is built.

  const ChatListItem({
    super.key,
    required this.chatListItem,
    required this.index,
    required this.onPin,
    required this.onArchive,
    required this.onMute,
  });

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final theme = Theme.of(context);

    return Dismissible(
      key: ValueKey('dismiss_${chatListItem.roomId}'),
      background: _SwipeBackground(
        color: theme.colorScheme.primaryContainer,
        // Use a pin icon for the pin action, not archive_tick
        icon: chatListItem.isPinned
            ? IconsaxPlusLinear.slash
            : IconsaxPlusLinear.archive_tick,
        label: chatListItem.isPinned ? 'Unpin' : 'Pin',
        alignment: Alignment.centerLeft,
      ),
      secondaryBackground: _SwipeBackground(
        color: theme.colorScheme.secondaryContainer,
        icon: chatListItem.isArchived
            ? IconsaxPlusLinear.archive_minus
            : IconsaxPlusLinear.archive_add,
        label: chatListItem.isArchived ? 'Unarchive' : 'Archive',
        alignment: Alignment.centerRight,
      ),
      confirmDismiss: (direction) async {
        if (direction == DismissDirection.startToEnd) {
          onPin();
        } else {
          onArchive();
        }
        // Never actually dismiss — the item stays in the list.
        return false;
      },
      child: InkWell(
        onLongPress: () => _showContextMenu(context),
        child: ListTile(
          leading: _Avatar(item: chatListItem, index: index),
          title: _TitleRow(item: chatListItem),
          subtitle: _SubtitleRow(item: chatListItem),
          onTap: () => _onTap(context, ref),
        ),
      ),
    );
  }

  // ── Navigation ─────────────────────────────────────────────────────────────

  void _onTap(BuildContext context, WidgetRef ref) {
    final args = ConversationArgs(
      roomId: chatListItem.roomId,
      otherUserId: chatListItem.otherUserId!,
      chatName: chatListItem.chatName,
      chatAvatarUrl: chatListItem.chatAvatar,
      unreadCount: chatListItem.unreadCount,
      lastMessageId: chatListItem.lastMessageId,
    );

    PanelNavigator.push(
      context: context,
      ref: ref,
      widget: ConversationView(args: args), // tablet right panel
      routeName: AppRouteNames.conversation, // mobile full-screen push
      extra: args,
    );
  }

  // ── Long-press context menu ────────────────────────────────────────────────

  void _showContextMenu(BuildContext context) {
    final item = chatListItem;
    showModalBottomSheet<void>(
      context: context,
      builder: (_) => SafeArea(
        child: Column(
          mainAxisSize: MainAxisSize.min,
          children: [
            ListTile(
              leading: Icon(
                item.isPinned
                    ? IconsaxPlusLinear.slash
                    : IconsaxPlusLinear.archive_tick,
              ),
              title: Text(item.isPinned ? 'Unpin' : 'Pin'),
              onTap: () {
                Navigator.pop(context);
                onPin();
              },
            ),
            ListTile(
              leading: Icon(
                item.isMuted
                    ? IconsaxPlusLinear.volume_high
                    : IconsaxPlusLinear.volume_slash,
              ),
              title: Text(item.isMuted ? 'Unmute' : 'Mute'),
              onTap: () {
                Navigator.pop(context);
                onMute();
              },
            ),
            ListTile(
              leading: Icon(
                item.isArchived
                    ? IconsaxPlusLinear.archive_minus
                    : IconsaxPlusLinear.archive_add,
              ),
              title: Text(item.isArchived ? 'Unarchive' : 'Archive'),
              onTap: () {
                Navigator.pop(context);
                onArchive();
              },
            ),
            // Delete tile intentionally omitted — requires server-side RPC.
          ],
        ),
      ),
    );
  }
}

// ── Sub-widgets ───────────────────────────────────────────────────────────────

class _Avatar extends StatelessWidget {
  final ChatListItemEntity item;
  final int index;

  const _Avatar({required this.item, required this.index});

  @override
  Widget build(BuildContext context) {
    final color = Colors.primaries[index % Colors.primaries.length];
    final avatar = item.chatAvatar;
    final initial = (item.chatName.isNotEmpty == true)
        ? item.chatName[0].toUpperCase()
        : '?';

    return GestureDetector(
      onTap: () => _showAvatarPreview(context, item),
      child: CircleAvatar(
        radius: 24,
        backgroundColor: color.withValues(alpha: .2),
        backgroundImage: avatar != null ? NetworkImage(avatar) : null,
        child: avatar != null
            ? null
            : item.isGroup
            ? Icon(Icons.group, color: Theme.of(context).colorScheme.onSurface)
            : Text(
                initial,
                style: TextStyle(
                  color: color,
                  fontWeight: FontWeight.w600,
                  fontSize: 18,
                ),
              ),
      ),
    );
  }

  void _showAvatarPreview(BuildContext context, ChatListItemEntity item) {
    final avatar = item.chatAvatar;
    showDialog(
      context: context,
      builder: (_) => Dialog(
        backgroundColor: Colors.transparent,
        child: avatar != null
            ? ClipRRect(
                borderRadius: BorderRadius.circular(12),
                child: Image.network(
                  avatar,
                  fit: BoxFit.cover,
                  errorBuilder: (_, __, ___) => _noImageWidget(context),
                ),
              )
            : _noImageWidget(context),
      ),
    );
  }

  Widget _noImageWidget(BuildContext context) {
    final theme = Theme.of(context);
    return Container(
      width: 200,
      height: 200,
      decoration: BoxDecoration(
        color: theme.colorScheme.surfaceContainerHighest,
        borderRadius: BorderRadius.circular(12),
      ),
      child: Column(
        mainAxisAlignment: MainAxisAlignment.center,
        children: [
          Icon(
            IconsaxPlusLinear.image,
            size: 48,
            color: theme.colorScheme.onSurfaceVariant,
          ),
          const SizedBox(height: 8),
          Text(
            'No image to preview',
            style: TextStyle(
              color: theme.colorScheme.onSurfaceVariant,
              fontSize: 14,
            ),
          ),
        ],
      ),
    );
  }
}

class _TitleRow extends StatelessWidget {
  final ChatListItemEntity item;
  const _TitleRow({required this.item});

  @override
  Widget build(BuildContext context) {
    final theme = Theme.of(context);
    return Row(
      children: [
        if (item.isPinned) ...[
          Icon(
            IconsaxPlusLinear.archive_tick,
            size: 14,
            color: theme.colorScheme.onSurfaceVariant,
          ),
          const SizedBox(width: 4),
        ],
        if (item.isMuted) ...[
          Icon(
            IconsaxPlusLinear.volume_slash,
            size: 14,
            color: theme.colorScheme.onSurfaceVariant,
          ),
          const SizedBox(width: 4),
        ],
        Expanded(
          child: Text(
            // chatName is nullable — show empty string while loading
            item.displayChatName,
            style: const TextStyle(fontWeight: FontWeight.w600),
            maxLines: 1,
            overflow: TextOverflow.ellipsis,
          ),
        ),
        if (item.lastMessageAt != null)
          Text(
            formatDateTime(item.lastMessageAt!),
            style: theme.textTheme.labelSmall?.copyWith(
              color: item.hasUnread
                  ? theme.colorScheme.primary
                  : theme.colorScheme.onSurfaceVariant,
            ),
          ),
      ],
    );
  }
}

class _SubtitleRow extends StatelessWidget {
  final ChatListItemEntity item;
  const _SubtitleRow({required this.item});

  @override
  Widget build(BuildContext context) {
    final theme = Theme.of(context);

    return Row(
      children: [
        if (item.lastMessageIsFromMe && item.lastMessageStatus != null) ...[
          messageStatusIcon(item.lastMessageStatus!),
          const SizedBox(width: 4),
        ],

        Expanded(
          child: Text(
            _messagePreview(item),
            maxLines: 1,
            overflow: TextOverflow.ellipsis,
            style: TextStyle(
              color: item.hasUnread
                  ? theme.colorScheme.onSurface
                  : theme.colorScheme.onSurfaceVariant,
              fontWeight: item.hasUnread ? FontWeight.w500 : FontWeight.normal,
            ),
          ),
        ),

        const SizedBox(width: 8),

        if (item.hasUnread)
          CircleAvatar(
            radius: 10,
            backgroundColor: item.isMuted
                ? theme.colorScheme.surfaceContainerHighest
                : theme.colorScheme.primary,
            child: Text(
              item.unreadCount > 99 ? '99+' : item.unreadCount.toString(),
              style: TextStyle(
                fontSize: 10,
                color: item.isMuted
                    ? theme.colorScheme.onSurfaceVariant
                    : theme.colorScheme.onPrimary,
              ),
            ),
          ),
      ],
    );
  }

  String _messagePreview(ChatListItemEntity item) {
    if (item.lastMessageDeleted) return '🚫 Message deleted';

    final type = item.lastMessageType;
    final content = item.lastMessageContent;

    // Type-aware preview for non-text messages
    String preview;
    switch (type) {
      case MessageType.audio:
        preview = '🎤 Voice message';
        break;
      case MessageType.media:
        preview = '📷 Photo';
        break;
      case MessageType.file:
        // Try to extract filename from content if it's a URL
        preview = '📎 Document';
        break;
      case MessageType.sticker:
        preview = '🏷️ Sticker';
        break;
      case MessageType.text:
      case null:
        if (content == null || content.isEmpty) return '';
        preview = content;
        break;
    }

    // For group chats show "Sender: content" prefix when it's not from us.
    if (item.isGroup && !item.lastMessageIsFromMe) {
      final sender = item.lastMessageSenderName;
      if (sender != null) return '$sender: $preview';
    }

    return preview;
  }
}

class _SwipeBackground extends StatelessWidget {
  final Color color;
  final IconData icon;
  final String label;
  final Alignment alignment;

  const _SwipeBackground({
    required this.color,
    required this.icon,
    required this.label,
    required this.alignment,
  });

  @override
  Widget build(BuildContext context) {
    final isLeft = alignment == Alignment.centerLeft;
    return Container(
      color: color,
      padding: const EdgeInsets.symmetric(horizontal: 20),
      alignment: alignment,
      child: Row(
        mainAxisSize: MainAxisSize.min,
        children: isLeft
            ? [Icon(icon), const SizedBox(width: 8), Text(label)]
            : [Text(label), const SizedBox(width: 8), Icon(icon)],
      ),
    );
  }
}
