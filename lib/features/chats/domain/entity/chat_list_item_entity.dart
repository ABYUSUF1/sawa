import 'package:freezed_annotation/freezed_annotation.dart';
import 'package:sawa/core/utils/enums/chat_room_type.dart';
import 'package:sawa/core/utils/enums/message_status_type.dart';
import 'package:sawa/core/utils/enums/message_type.dart';
import 'package:sawa/core/utils/functions/format_phone_number.dart';
import 'package:sawa/features/chats/domain/repo/chat_rooms_repo.dart';

part 'chat_list_item_entity.freezed.dart';

@freezed
sealed class ChatListItemEntity with _$ChatListItemEntity {
  // This internal constructor is required to allow adding custom getters/methods
  const ChatListItemEntity._();

  // ── Constructor ────────────────────────────────────────────────────────────
  const factory ChatListItemEntity({
    required String userId,
    required String roomId,
    required ChatRoomType roomType,
    required DateTime updatedAt,

    // Unified display — resolved server-side for both direct and group
    required String chatName,
    String? chatAvatar,

    // Only set for direct chats, null for groups
    String? otherUserId,

    // Preferences
    @Default(false) bool isPinned,
    @Default(false) bool isArchived,
    @Default(false) bool isMuted,

    // Read state
    @Default(0) int unreadCount,
    String? lastReadMessageId,

    // Last message preview
    String? lastMessageId,
    String? lastMessageContent,
    MessageType? lastMessageType,
    DateTime? lastMessageAt,
    String? lastMessageSenderId,
    @Default(false) bool lastMessageDeleted,
    String? lastMessageSenderName,
    MessageStatusType? lastMessageStatus,
  }) = _ChatListItemEntity;

  // ── Convenience getters ───────────────────────────────────────────────────

  bool get isDirect => roomType == ChatRoomType.direct;
  bool get isGroup => roomType == ChatRoomType.group;
  bool get hasUnread => unreadCount > 0;
  bool get hasLastMessage => lastMessageId != null;

  /// True when the current user sent the last message.
  /// Used to show status ticks in the chat list tile.
  bool get lastMessageIsFromMe => lastMessageSenderId == userId;

  // display name
  String get displayChatName {
    if (chatName.startsWith("+")) {
      return formatPhoneForUI(chatName);
    } else {
      return chatName;
    }
  }

  /// Creates a pagination cursor from this item's position.
  /// Used by [ChatListNotifier.loadMore] to fetch the next page.
  ChatListCursor toCursor() =>
      ChatListCursor(updatedAt: updatedAt, roomId: roomId);
}
