// GENERATED CODE - DO NOT MODIFY BY HAND

part of 'chat_room_member_model.dart';

// **************************************************************************
// JsonSerializableGenerator
// **************************************************************************

_ChatRoomMemberModel _$ChatRoomMemberModelFromJson(Map<String, dynamic> json) =>
    _ChatRoomMemberModel(
      roomId: json['room_id'] as String,
      userId: json['user_id'] as String,
      isAdmin: json['is_admin'] as bool? ?? false,
      joinedAt: DateTime.parse(json['joined_at'] as String),
      leftAt: json['left_at'] == null
          ? null
          : DateTime.parse(json['left_at'] as String),
    );

Map<String, dynamic> _$ChatRoomMemberModelToJson(
  _ChatRoomMemberModel instance,
) => <String, dynamic>{
  'room_id': instance.roomId,
  'user_id': instance.userId,
  'is_admin': instance.isAdmin,
  'joined_at': instance.joinedAt.toIso8601String(),
  'left_at': instance.leftAt?.toIso8601String(),
};
