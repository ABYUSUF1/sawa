// GENERATED CODE - DO NOT MODIFY BY HAND

part of 'message_reaction_model.dart';

// **************************************************************************
// JsonSerializableGenerator
// **************************************************************************

_MessageReactionModel _$MessageReactionModelFromJson(
  Map<String, dynamic> json,
) => _MessageReactionModel(
  id: json['id'] as String,
  messageId: json['message_id'] as String,
  userId: json['user_id'] as String,
  emoji: json['emoji'] as String,
  createdAt: DateTime.parse(json['created_at'] as String),
);

Map<String, dynamic> _$MessageReactionModelToJson(
  _MessageReactionModel instance,
) => <String, dynamic>{
  'id': instance.id,
  'message_id': instance.messageId,
  'user_id': instance.userId,
  'emoji': instance.emoji,
  'created_at': instance.createdAt.toIso8601String(),
};
