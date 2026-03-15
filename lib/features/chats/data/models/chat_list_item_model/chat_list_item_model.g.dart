// GENERATED CODE - DO NOT MODIFY BY HAND

part of 'chat_list_item_model.dart';

// **************************************************************************
// JsonSerializableGenerator
// **************************************************************************

_ChatListItemModel _$ChatListItemModelFromJson(Map<String, dynamic> json) =>
    _ChatListItemModel(
      userId: json['user_id'] as String,
      roomId: json['room_id'] as String,
      roomType: $enumDecode(_$ChatRoomTypeEnumMap, json['room_type']),
      chatName: json['chat_name'] as String,
      chatAvatar: json['chat_avatar'] as String?,
      otherUserId: json['other_user_id'] as String?,
      isPinned: json['is_pinned'] as bool? ?? false,
      isArchived: json['is_archived'] as bool? ?? false,
      isMuted: json['is_muted'] as bool? ?? false,
      unreadCount: (json['unread_count'] as num?)?.toInt() ?? 0,
      lastReadMessageId: json['last_read_message_id'] as String?,
      lastMessageId: json['last_message_id'] as String?,
      lastMessageContent: json['last_message_content'] as String?,
      lastMessageType: $enumDecodeNullable(
        _$MessageTypeEnumMap,
        json['last_message_type'],
      ),
      lastMessageAt: json['last_message_at'] == null
          ? null
          : DateTime.parse(json['last_message_at'] as String),
      lastMessageSenderId: json['last_message_sender_id'] as String?,
      lastMessageDeleted: json['last_message_deleted'] as bool? ?? false,
      lastMessageSenderName: json['last_message_sender_name'] as String?,
      lastMessageStatus: $enumDecodeNullable(
        _$MessageStatusTypeEnumMap,
        json['last_message_status'],
      ),
      updatedAt: DateTime.parse(json['updated_at'] as String),
    );

Map<String, dynamic> _$ChatListItemModelToJson(
  _ChatListItemModel instance,
) => <String, dynamic>{
  'user_id': instance.userId,
  'room_id': instance.roomId,
  'room_type': _$ChatRoomTypeEnumMap[instance.roomType]!,
  'chat_name': instance.chatName,
  'chat_avatar': instance.chatAvatar,
  'other_user_id': instance.otherUserId,
  'is_pinned': instance.isPinned,
  'is_archived': instance.isArchived,
  'is_muted': instance.isMuted,
  'unread_count': instance.unreadCount,
  'last_read_message_id': instance.lastReadMessageId,
  'last_message_id': instance.lastMessageId,
  'last_message_content': instance.lastMessageContent,
  'last_message_type': _$MessageTypeEnumMap[instance.lastMessageType],
  'last_message_at': instance.lastMessageAt?.toIso8601String(),
  'last_message_sender_id': instance.lastMessageSenderId,
  'last_message_deleted': instance.lastMessageDeleted,
  'last_message_sender_name': instance.lastMessageSenderName,
  'last_message_status': _$MessageStatusTypeEnumMap[instance.lastMessageStatus],
  'updated_at': instance.updatedAt.toIso8601String(),
};

const _$ChatRoomTypeEnumMap = {
  ChatRoomType.direct: 'direct',
  ChatRoomType.group: 'group',
};

const _$MessageTypeEnumMap = {
  MessageType.text: 'text',
  MessageType.audio: 'audio',
  MessageType.media: 'media',
  MessageType.file: 'file',
  MessageType.sticker: 'sticker',
};

const _$MessageStatusTypeEnumMap = {
  MessageStatusType.sending: 'sending',
  MessageStatusType.sent: 'sent',
  MessageStatusType.delivered: 'delivered',
  MessageStatusType.read: 'read',
  MessageStatusType.failed: 'failed',
};
