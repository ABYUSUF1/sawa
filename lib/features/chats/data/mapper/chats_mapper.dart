import '../../../../../core/utils/enums/chat_room_type.dart';
import '../../../../../core/utils/enums/message_status_type.dart';
import '../../../../../core/utils/enums/message_type.dart';
import '../../domain/entity/chat_list_item_entity.dart';
import '../models/chat_list_item_model/chat_list_item_model.dart';
import '../models/chat_list_item_model/chat_list_item_obx.dart';

// ── Model → Entity ────────────────────────────────────────────────────────────

extension ChatListItemModelToEntity on ChatListItemModel {
  ChatListItemEntity toEntity() => ChatListItemEntity(
    userId: userId,
    roomId: roomId,
    roomType: roomType,
    updatedAt: updatedAt,
    chatName: chatName,
    chatAvatar: chatAvatar,
    otherUserId: otherUserId,
    isPinned: isPinned,
    isArchived: isArchived,
    isMuted: isMuted,
    unreadCount: unreadCount,
    lastReadMessageId: lastReadMessageId,
    lastMessageId: lastMessageId,
    lastMessageContent: lastMessageContent,
    lastMessageType: lastMessageType,
    lastMessageAt: lastMessageAt,
    lastMessageSenderId: lastMessageSenderId,
    lastMessageDeleted: lastMessageDeleted,
    lastMessageSenderName: lastMessageSenderName,
    lastMessageStatus: lastMessageStatus,
  );
}

// ── Model → Obx ───────────────────────────────────────────────────────────────

extension ChatListItemModelToObx on ChatListItemModel {
  ChatListItemObx toObx() => ChatListItemObx(
    uniqueKey: '${userId}_$roomId',
    userId: userId,
    roomId: roomId,
    roomTypeIndex: roomType.index,
    updatedAt: updatedAt,
    chatName: chatName,
    chatAvatar: chatAvatar,
    otherUserId: otherUserId,
    isPinned: isPinned,
    isArchived: isArchived,
    isMuted: isMuted,
    unreadCount: unreadCount,
    lastReadMessageId: lastReadMessageId,
    lastMessageId: lastMessageId,
    lastMessageContent: lastMessageContent,
    lastMessageTypeIndex: lastMessageType?.index,
    lastMessageAt: lastMessageAt,
    lastMessageSenderId: lastMessageSenderId,
    lastMessageDeleted: lastMessageDeleted,
    lastMessageSenderName: lastMessageSenderName,
    lastMessageStatusIndex: lastMessageStatus?.index,
  );
}

// ── Obx → Entity ──────────────────────────────────────────────────────────────
//
// Goes directly to Entity — skipping Model avoids an unnecessary allocation.

extension ChatListItemObxToEntity on ChatListItemObx {
  ChatListItemEntity toEntity() => ChatListItemEntity(
    userId: userId,
    roomId: roomId,
    roomType: _enumFromIndex(
      ChatRoomType.values,
      roomTypeIndex,
      ChatRoomType.direct,
    ),
    updatedAt: updatedAt,
    chatName: chatName,
    chatAvatar: chatAvatar,
    otherUserId: otherUserId,
    isPinned: isPinned,
    isArchived: isArchived,
    isMuted: isMuted,
    unreadCount: unreadCount,
    lastReadMessageId: lastReadMessageId,
    lastMessageId: lastMessageId,
    lastMessageContent: lastMessageContent,
    lastMessageType: lastMessageTypeIndex != null
        ? _enumFromIndex(
            MessageType.values,
            lastMessageTypeIndex!,
            MessageType.text,
          )
        : null,
    lastMessageAt: lastMessageAt,
    lastMessageSenderId: lastMessageSenderId,
    lastMessageDeleted: lastMessageDeleted,
    lastMessageSenderName: lastMessageSenderName,
    // Client-only states (sending / failed) are preserved across restarts
    // because we store the index, not the name.
    lastMessageStatus: lastMessageStatusIndex != null
        ? _enumFromIndex(
            MessageStatusType.values,
            lastMessageStatusIndex!,
            MessageStatusType.sent,
          )
        : null,
  );
}

// ── Entity → Obx ─────────────────────────────────────────────────────────────
//
// Used by the local data source's optimistic update helpers after copyWith.

extension ChatListItemEntityToObx on ChatListItemEntity {
  ChatListItemObx toObx() => ChatListItemObx(
    uniqueKey: '${userId}_$roomId',
    userId: userId,
    roomId: roomId,
    roomTypeIndex: roomType.index,
    updatedAt: updatedAt,
    chatName: chatName,
    chatAvatar: chatAvatar,
    otherUserId: otherUserId,
    isPinned: isPinned,
    isArchived: isArchived,
    isMuted: isMuted,
    unreadCount: unreadCount,
    lastReadMessageId: lastReadMessageId,
    lastMessageId: lastMessageId,
    lastMessageContent: lastMessageContent,
    lastMessageTypeIndex: lastMessageType?.index,
    lastMessageAt: lastMessageAt,
    lastMessageSenderId: lastMessageSenderId,
    lastMessageDeleted: lastMessageDeleted,
    lastMessageSenderName: lastMessageSenderName,
    lastMessageStatusIndex: lastMessageStatus?.index,
  );

  ChatListItemModel toModel() => ChatListItemModel(
    userId: userId,
    roomId: roomId,
    roomType: roomType,
    updatedAt: updatedAt,
    chatName: chatName,
    chatAvatar: chatAvatar,
    otherUserId: otherUserId,
    isPinned: isPinned,
    isArchived: isArchived,
    isMuted: isMuted,
    unreadCount: unreadCount,
    lastReadMessageId: lastReadMessageId,
    lastMessageId: lastMessageId,
    lastMessageContent: lastMessageContent,
    lastMessageType: lastMessageType,
    lastMessageAt: lastMessageAt,
    lastMessageSenderId: lastMessageSenderId,
    lastMessageDeleted: lastMessageDeleted,
    lastMessageSenderName: lastMessageSenderName,
    lastMessageStatus: lastMessageStatus,
  );
}

// ── Private helpers ───────────────────────────────────────────────────────────

/// Safe enum lookup by index with a fallback.
///
/// ⚠  Never reorder enum values — the stored index would silently mismatch.
///    If a reorder is unavoidable, write a migration that clears the
///    ChatListItemObx box and re-syncs from the server.
T _enumFromIndex<T extends Enum>(List<T> values, int index, T fallback) {
  if (index >= 0 && index < values.length) return values[index];
  assert(false, '_enumFromIndex: index $index out of range for $T');
  return fallback;
}
