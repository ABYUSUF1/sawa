// GENERATED CODE - DO NOT MODIFY BY HAND

part of 'chat_room_model.dart';

// **************************************************************************
// JsonSerializableGenerator
// **************************************************************************

_ChatRoomModel _$ChatRoomModelFromJson(Map<String, dynamic> json) =>
    _ChatRoomModel(
      id: json['id'] as String,
      type: $enumDecode(_$ChatRoomTypeEnumMap, json['type']),
      groupName: json['group_name'] as String?,
      groupAvatar: json['group_avatar'] as String?,
      groupDescription: json['group_description'] as String?,
      groupCreatedBy: json['group_created_by'] as String?,
      createdAt: DateTime.parse(json['created_at'] as String),
      updatedAt: DateTime.parse(json['updated_at'] as String),
    );

Map<String, dynamic> _$ChatRoomModelToJson(_ChatRoomModel instance) =>
    <String, dynamic>{
      'id': instance.id,
      'type': _$ChatRoomTypeEnumMap[instance.type]!,
      'group_name': instance.groupName,
      'group_avatar': instance.groupAvatar,
      'group_description': instance.groupDescription,
      'group_created_by': instance.groupCreatedBy,
      'created_at': instance.createdAt.toIso8601String(),
      'updated_at': instance.updatedAt.toIso8601String(),
    };

const _$ChatRoomTypeEnumMap = {
  ChatRoomType.direct: 'direct',
  ChatRoomType.group: 'group',
};
