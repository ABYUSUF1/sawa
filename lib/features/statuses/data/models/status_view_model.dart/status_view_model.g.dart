// GENERATED CODE - DO NOT MODIFY BY HAND

part of 'status_view_model.dart';

// **************************************************************************
// JsonSerializableGenerator
// **************************************************************************

_StatusViewModel _$StatusViewModelFromJson(Map<String, dynamic> json) =>
    _StatusViewModel(
      statusId: json['status_id'] as String,
      viewerId: json['viewer_id'] as String,
      viewedAt: DateTime.parse(json['viewed_at'] as String),
      contactName: json['contact_name'] as String?,
      profileImage: json['profile_image'] as String?,
    );

Map<String, dynamic> _$StatusViewModelToJson(_StatusViewModel instance) =>
    <String, dynamic>{
      'status_id': instance.statusId,
      'viewer_id': instance.viewerId,
      'viewed_at': instance.viewedAt.toIso8601String(),
      'contact_name': instance.contactName,
      'profile_image': instance.profileImage,
    };
