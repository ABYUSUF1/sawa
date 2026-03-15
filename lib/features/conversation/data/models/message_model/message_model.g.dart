// GENERATED CODE - DO NOT MODIFY BY HAND

part of 'message_model.dart';

// **************************************************************************
// JsonSerializableGenerator
// **************************************************************************

_MessageModel _$MessageModelFromJson(
  Map<String, dynamic> json,
) => _MessageModel(
  id: json['id'] as String,
  roomId: json['room_id'] as String,
  senderId: json['sender_id'] as String,
  content: json['content'] as String,
  type: $enumDecode(_$MessageTypeEnumMap, json['type']),
  replyToId: json['reply_to_id'] as String?,
  metadata: json['metadata'] as Map<String, dynamic>?,
  isDeleted: json['is_deleted'] as bool? ?? false,
  createdAt: DateTime.parse(json['created_at'] as String),
  messageStatus:
      (json['message_status'] as List<dynamic>?)
          ?.map((e) => MessageStatusModel.fromJson(e as Map<String, dynamic>))
          .toList() ??
      const [],
  messageReactions:
      (json['message_reactions'] as List<dynamic>?)
          ?.map((e) => MessageReactionModel.fromJson(e as Map<String, dynamic>))
          .toList() ??
      const [],
  mediaItems:
      (json['media'] as List<dynamic>?)
          ?.map((e) => MessageMediaModel.fromJson(e as Map<String, dynamic>))
          .toList() ??
      const [],
);

Map<String, dynamic> _$MessageModelToJson(_MessageModel instance) =>
    <String, dynamic>{
      'id': instance.id,
      'room_id': instance.roomId,
      'sender_id': instance.senderId,
      'content': instance.content,
      'type': _$MessageTypeEnumMap[instance.type]!,
      'reply_to_id': instance.replyToId,
      'metadata': instance.metadata,
      'is_deleted': instance.isDeleted,
      'created_at': instance.createdAt.toIso8601String(),
    };

const _$MessageTypeEnumMap = {
  MessageType.text: 'text',
  MessageType.audio: 'audio',
  MessageType.media: 'media',
  MessageType.file: 'file',
  MessageType.sticker: 'sticker',
};
