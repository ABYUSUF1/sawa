// GENERATED CODE - DO NOT MODIFY BY HAND

part of 'status_model.dart';

// **************************************************************************
// JsonSerializableGenerator
// **************************************************************************

_StatusModel _$StatusModelFromJson(Map<String, dynamic> json) => _StatusModel(
  id: json['id'] as String,
  userId: json['user_id'] as String,
  mediaUrl: json['media_url'] as String?,
  mediaType: $enumDecode(_$StatusMediaTypeEnumMap, json['media_type']),
  textContent: json['text_content'] as String?,
  backgroundColor: json['background_color'] as String?,
  createdAt: DateTime.parse(json['created_at'] as String),
  expiresAt: DateTime.parse(json['expires_at'] as String),
  metadata: json['metadata'] as Map<String, dynamic>? ?? const {},
  contactName: json['contact_name'] as String?,
  profileImage: json['profile_image'] as String?,
);

Map<String, dynamic> _$StatusModelToJson(_StatusModel instance) =>
    <String, dynamic>{
      'id': instance.id,
      'user_id': instance.userId,
      'media_url': instance.mediaUrl,
      'media_type': _$StatusMediaTypeEnumMap[instance.mediaType]!,
      'text_content': instance.textContent,
      'background_color': instance.backgroundColor,
      'created_at': instance.createdAt.toIso8601String(),
      'expires_at': instance.expiresAt.toIso8601String(),
      'metadata': instance.metadata,
      'contact_name': instance.contactName,
      'profile_image': instance.profileImage,
    };

const _$StatusMediaTypeEnumMap = {
  StatusMediaType.image: 'image',
  StatusMediaType.video: 'video',
  StatusMediaType.text: 'text',
};
