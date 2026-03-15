// GENERATED CODE - DO NOT MODIFY BY HAND

part of 'message_media_model.dart';

// **************************************************************************
// JsonSerializableGenerator
// **************************************************************************

_MessageMediaModel _$MessageMediaModelFromJson(Map<String, dynamic> json) =>
    _MessageMediaModel(
      id: json['id'] as String,
      messageId: json['message_id'] as String,
      url: json['url'] as String,
      mediaType: json['media_type'] as String,
      sortOrder: (json['sort_order'] as num).toInt(),
      width: (json['width'] as num?)?.toInt(),
      height: (json['height'] as num?)?.toInt(),
      durationMs: (json['duration_ms'] as num?)?.toInt(),
    );

Map<String, dynamic> _$MessageMediaModelToJson(_MessageMediaModel instance) =>
    <String, dynamic>{
      'id': instance.id,
      'message_id': instance.messageId,
      'url': instance.url,
      'media_type': instance.mediaType,
      'sort_order': instance.sortOrder,
      'width': instance.width,
      'height': instance.height,
      'duration_ms': instance.durationMs,
    };
