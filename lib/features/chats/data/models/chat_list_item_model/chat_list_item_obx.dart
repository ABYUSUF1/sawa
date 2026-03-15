import 'package:objectbox/objectbox.dart';

/// Flat cache of v_chat_list view result.
/// Stored per (userId, roomId) pair — updated on every real-time event.
///
/// ⚠ Enum fields are stored as their index (int), not name (String).
/// Do NOT reorder enum values — it will silently corrupt cached data.
/// If you need to reorder, run a migration that clears this entity's box.
@Entity()
class ChatListItemObx {
  @Id()
  int obId = 0;

  /// Composite logical key: '${userId}_$roomId'.
  /// Used for O(1) lookups since ObjectBox has no composite unique constraint.
  @Unique()
  @Index()
  String uniqueKey;

  @Index()
  String userId;

  @Index()
  String roomId;

  /// ChatRoomType.index — 0: direct, 1: group
  int roomTypeIndex;

  @Property(type: PropertyType.date)
  DateTime updatedAt;

  // Display
  String chatName;
  String? chatAvatar;
  String? otherUserId; // null for group rooms

  // Preferences
  bool isPinned;
  bool isArchived;
  bool isMuted;

  // Read state
  int unreadCount;
  String? lastReadMessageId;

  // Last message preview — denormalized for fast list rendering
  String? lastMessageId;
  String? lastMessageContent;

  /// MessageType.index — nullable (no messages yet)
  int? lastMessageTypeIndex;

  @Property(type: PropertyType.date)
  DateTime? lastMessageAt;

  String? lastMessageSenderId;
  bool lastMessageDeleted;
  String? lastMessageSenderName;

  /// MessageStatusType.index — nullable (no messages yet)
  /// Includes client-only states: sending(0), sent(1), delivered(2), read(3), failed(4)
  int? lastMessageStatusIndex;

  ChatListItemObx({
    this.obId = 0,
    required this.uniqueKey,
    required this.userId,
    required this.roomId,
    required this.roomTypeIndex,
    required this.updatedAt,
    required this.chatName,
    this.chatAvatar,
    this.otherUserId,
    this.isPinned = false,
    this.isArchived = false,
    this.isMuted = false,
    this.unreadCount = 0,
    this.lastReadMessageId,
    this.lastMessageId,
    this.lastMessageContent,
    this.lastMessageTypeIndex,
    this.lastMessageAt,
    this.lastMessageSenderId,
    this.lastMessageDeleted = false,
    this.lastMessageSenderName,
    this.lastMessageStatusIndex,
  });
}
