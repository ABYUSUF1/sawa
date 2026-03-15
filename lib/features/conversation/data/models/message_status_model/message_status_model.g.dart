// GENERATED CODE - DO NOT MODIFY BY HAND

part of 'message_status_model.dart';

// **************************************************************************
// JsonSerializableGenerator
// **************************************************************************

_MessageStatusModel _$MessageStatusModelFromJson(Map<String, dynamic> json) =>
    _MessageStatusModel(
      messageId: json['message_id'] as String,
      userId: json['user_id'] as String,
      roomId: json['room_id'] as String,
      status: $enumDecode(_$MessageStatusTypeEnumMap, json['status']),
      updatedAt: DateTime.parse(json['updated_at'] as String),
    );

Map<String, dynamic> _$MessageStatusModelToJson(_MessageStatusModel instance) =>
    <String, dynamic>{
      'message_id': instance.messageId,
      'user_id': instance.userId,
      'room_id': instance.roomId,
      'status': _$MessageStatusTypeEnumMap[instance.status]!,
      'updated_at': instance.updatedAt.toIso8601String(),
    };

const _$MessageStatusTypeEnumMap = {
  MessageStatusType.sending: 'sending',
  MessageStatusType.sent: 'sent',
  MessageStatusType.delivered: 'delivered',
  MessageStatusType.read: 'read',
  MessageStatusType.failed: 'failed',
};
