import 'package:freezed_annotation/freezed_annotation.dart';
import 'package:sawa/core/utils/enums/message_type.dart';

import '../../../../../core/utils/enums/chat_room_type.dart';
import '../../../../../core/utils/enums/message_status_type.dart';

part 'chat_list_item_model.freezed.dart';
part 'chat_list_item_model.g.dart';

/// Maps directly from v_chat_list view response.
@freezed
sealed class ChatListItemModel with _$ChatListItemModel {
  const factory ChatListItemModel({
    required String userId,
    required String roomId,
    required ChatRoomType roomType,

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

    required DateTime updatedAt,
  }) = _ChatListItemModel;

  factory ChatListItemModel.fromJson(Map<String, dynamic> json) =>
      _$ChatListItemModelFromJson(json);
}
