// GENERATED CODE - DO NOT MODIFY BY HAND

part of 'chat_room_events_model.dart';

// **************************************************************************
// JsonSerializableGenerator
// **************************************************************************

_ChatRoomEventModel _$ChatRoomEventModelFromJson(Map<String, dynamic> json) =>
    _ChatRoomEventModel(
      id: json['id'] as String,
      roomId: json['room_id'] as String,
      actorId: json['actor_id'] as String?,
      eventType: $enumDecode(_$RoomEventTypeEnumMap, json['event_type']),
      targetUserId: json['target_user_id'] as String?,
      oldValue: json['old_value'] as String?,
      newValue: json['new_value'] as String?,
      metadata: json['metadata'] as Map<String, dynamic>?,
      createdAt: DateTime.parse(json['created_at'] as String),
    );

Map<String, dynamic> _$ChatRoomEventModelToJson(_ChatRoomEventModel instance) =>
    <String, dynamic>{
      'id': instance.id,
      'room_id': instance.roomId,
      'actor_id': instance.actorId,
      'event_type': _$RoomEventTypeEnumMap[instance.eventType]!,
      'target_user_id': instance.targetUserId,
      'old_value': instance.oldValue,
      'new_value': instance.newValue,
      'metadata': instance.metadata,
      'created_at': instance.createdAt.toIso8601String(),
    };

const _$RoomEventTypeEnumMap = {
  RoomEventType.memberAdded: 'memberAdded',
  RoomEventType.memberRemoved: 'memberRemoved',
  RoomEventType.nameChanged: 'nameChanged',
  RoomEventType.avatarChanged: 'avatarChanged',
  RoomEventType.descriptionChanged: 'descriptionChanged',
  RoomEventType.adminAdded: 'adminAdded',
  RoomEventType.adminRemoved: 'adminRemoved',
};
