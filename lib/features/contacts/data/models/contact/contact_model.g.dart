// GENERATED CODE - DO NOT MODIFY BY HAND

part of 'contact_model.dart';

// **************************************************************************
// JsonSerializableGenerator
// **************************************************************************

_ContactModel _$ContactModelFromJson(Map<String, dynamic> json) =>
    _ContactModel(
      id: json['id'] as String?,
      ownerUserId: json['owner_user_id'] as String,
      contactUserId: json['contact_user_id'] as String,
      contactName: json['contact_name'] as String,
      contactPhone: json['contact_phone'] as String,
      createdAt: DateTime.parse(json['created_at'] as String),
      updatedAt: DateTime.parse(json['updated_at'] as String),
    );

Map<String, dynamic> _$ContactModelToJson(_ContactModel instance) =>
    <String, dynamic>{
      'id': ?instance.id,
      'owner_user_id': instance.ownerUserId,
      'contact_user_id': instance.contactUserId,
      'contact_name': instance.contactName,
      'contact_phone': instance.contactPhone,
      'created_at': instance.createdAt.toIso8601String(),
      'updated_at': instance.updatedAt.toIso8601String(),
    };
