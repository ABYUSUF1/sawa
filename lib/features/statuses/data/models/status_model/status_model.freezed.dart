// GENERATED CODE - DO NOT MODIFY BY HAND
// coverage:ignore-file
// ignore_for_file: type=lint
// ignore_for_file: unused_element, deprecated_member_use, deprecated_member_use_from_same_package, use_function_type_syntax_for_parameters, unnecessary_const, avoid_init_to_null, invalid_override_different_default_values_named, prefer_expression_function_bodies, annotate_overrides, invalid_annotation_target, unnecessary_question_mark

part of 'status_model.dart';

// **************************************************************************
// FreezedGenerator
// **************************************************************************

// dart format off
T _$identity<T>(T value) => value;

/// @nodoc
mixin _$StatusModel {

 String get id; String get userId; String? get mediaUrl; StatusMediaType get mediaType; String? get textContent; String? get backgroundColor; DateTime get createdAt; DateTime get expiresAt; Map<String, dynamic> get metadata;// Resolved by the view — flat columns, no nested object
 String? get contactName; String? get profileImage;
/// Create a copy of StatusModel
/// with the given fields replaced by the non-null parameter values.
@JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
$StatusModelCopyWith<StatusModel> get copyWith => _$StatusModelCopyWithImpl<StatusModel>(this as StatusModel, _$identity);

  /// Serializes this StatusModel to a JSON map.
  Map<String, dynamic> toJson();


@override
bool operator ==(Object other) {
  return identical(this, other) || (other.runtimeType == runtimeType&&other is StatusModel&&(identical(other.id, id) || other.id == id)&&(identical(other.userId, userId) || other.userId == userId)&&(identical(other.mediaUrl, mediaUrl) || other.mediaUrl == mediaUrl)&&(identical(other.mediaType, mediaType) || other.mediaType == mediaType)&&(identical(other.textContent, textContent) || other.textContent == textContent)&&(identical(other.backgroundColor, backgroundColor) || other.backgroundColor == backgroundColor)&&(identical(other.createdAt, createdAt) || other.createdAt == createdAt)&&(identical(other.expiresAt, expiresAt) || other.expiresAt == expiresAt)&&const DeepCollectionEquality().equals(other.metadata, metadata)&&(identical(other.contactName, contactName) || other.contactName == contactName)&&(identical(other.profileImage, profileImage) || other.profileImage == profileImage));
}

@JsonKey(includeFromJson: false, includeToJson: false)
@override
int get hashCode => Object.hash(runtimeType,id,userId,mediaUrl,mediaType,textContent,backgroundColor,createdAt,expiresAt,const DeepCollectionEquality().hash(metadata),contactName,profileImage);

@override
String toString() {
  return 'StatusModel(id: $id, userId: $userId, mediaUrl: $mediaUrl, mediaType: $mediaType, textContent: $textContent, backgroundColor: $backgroundColor, createdAt: $createdAt, expiresAt: $expiresAt, metadata: $metadata, contactName: $contactName, profileImage: $profileImage)';
}


}

/// @nodoc
abstract mixin class $StatusModelCopyWith<$Res>  {
  factory $StatusModelCopyWith(StatusModel value, $Res Function(StatusModel) _then) = _$StatusModelCopyWithImpl;
@useResult
$Res call({
 String id, String userId, String? mediaUrl, StatusMediaType mediaType, String? textContent, String? backgroundColor, DateTime createdAt, DateTime expiresAt, Map<String, dynamic> metadata, String? contactName, String? profileImage
});




}
/// @nodoc
class _$StatusModelCopyWithImpl<$Res>
    implements $StatusModelCopyWith<$Res> {
  _$StatusModelCopyWithImpl(this._self, this._then);

  final StatusModel _self;
  final $Res Function(StatusModel) _then;

/// Create a copy of StatusModel
/// with the given fields replaced by the non-null parameter values.
@pragma('vm:prefer-inline') @override $Res call({Object? id = null,Object? userId = null,Object? mediaUrl = freezed,Object? mediaType = null,Object? textContent = freezed,Object? backgroundColor = freezed,Object? createdAt = null,Object? expiresAt = null,Object? metadata = null,Object? contactName = freezed,Object? profileImage = freezed,}) {
  return _then(_self.copyWith(
id: null == id ? _self.id : id // ignore: cast_nullable_to_non_nullable
as String,userId: null == userId ? _self.userId : userId // ignore: cast_nullable_to_non_nullable
as String,mediaUrl: freezed == mediaUrl ? _self.mediaUrl : mediaUrl // ignore: cast_nullable_to_non_nullable
as String?,mediaType: null == mediaType ? _self.mediaType : mediaType // ignore: cast_nullable_to_non_nullable
as StatusMediaType,textContent: freezed == textContent ? _self.textContent : textContent // ignore: cast_nullable_to_non_nullable
as String?,backgroundColor: freezed == backgroundColor ? _self.backgroundColor : backgroundColor // ignore: cast_nullable_to_non_nullable
as String?,createdAt: null == createdAt ? _self.createdAt : createdAt // ignore: cast_nullable_to_non_nullable
as DateTime,expiresAt: null == expiresAt ? _self.expiresAt : expiresAt // ignore: cast_nullable_to_non_nullable
as DateTime,metadata: null == metadata ? _self.metadata : metadata // ignore: cast_nullable_to_non_nullable
as Map<String, dynamic>,contactName: freezed == contactName ? _self.contactName : contactName // ignore: cast_nullable_to_non_nullable
as String?,profileImage: freezed == profileImage ? _self.profileImage : profileImage // ignore: cast_nullable_to_non_nullable
as String?,
  ));
}

}


/// Adds pattern-matching-related methods to [StatusModel].
extension StatusModelPatterns on StatusModel {
/// A variant of `map` that fallback to returning `orElse`.
///
/// It is equivalent to doing:
/// ```dart
/// switch (sealedClass) {
///   case final Subclass value:
///     return ...;
///   case _:
///     return orElse();
/// }
/// ```

@optionalTypeArgs TResult maybeMap<TResult extends Object?>(TResult Function( _StatusModel value)?  $default,{required TResult orElse(),}){
final _that = this;
switch (_that) {
case _StatusModel() when $default != null:
return $default(_that);case _:
  return orElse();

}
}
/// A `switch`-like method, using callbacks.
///
/// Callbacks receives the raw object, upcasted.
/// It is equivalent to doing:
/// ```dart
/// switch (sealedClass) {
///   case final Subclass value:
///     return ...;
///   case final Subclass2 value:
///     return ...;
/// }
/// ```

@optionalTypeArgs TResult map<TResult extends Object?>(TResult Function( _StatusModel value)  $default,){
final _that = this;
switch (_that) {
case _StatusModel():
return $default(_that);}
}
/// A variant of `map` that fallback to returning `null`.
///
/// It is equivalent to doing:
/// ```dart
/// switch (sealedClass) {
///   case final Subclass value:
///     return ...;
///   case _:
///     return null;
/// }
/// ```

@optionalTypeArgs TResult? mapOrNull<TResult extends Object?>(TResult? Function( _StatusModel value)?  $default,){
final _that = this;
switch (_that) {
case _StatusModel() when $default != null:
return $default(_that);case _:
  return null;

}
}
/// A variant of `when` that fallback to an `orElse` callback.
///
/// It is equivalent to doing:
/// ```dart
/// switch (sealedClass) {
///   case Subclass(:final field):
///     return ...;
///   case _:
///     return orElse();
/// }
/// ```

@optionalTypeArgs TResult maybeWhen<TResult extends Object?>(TResult Function( String id,  String userId,  String? mediaUrl,  StatusMediaType mediaType,  String? textContent,  String? backgroundColor,  DateTime createdAt,  DateTime expiresAt,  Map<String, dynamic> metadata,  String? contactName,  String? profileImage)?  $default,{required TResult orElse(),}) {final _that = this;
switch (_that) {
case _StatusModel() when $default != null:
return $default(_that.id,_that.userId,_that.mediaUrl,_that.mediaType,_that.textContent,_that.backgroundColor,_that.createdAt,_that.expiresAt,_that.metadata,_that.contactName,_that.profileImage);case _:
  return orElse();

}
}
/// A `switch`-like method, using callbacks.
///
/// As opposed to `map`, this offers destructuring.
/// It is equivalent to doing:
/// ```dart
/// switch (sealedClass) {
///   case Subclass(:final field):
///     return ...;
///   case Subclass2(:final field2):
///     return ...;
/// }
/// ```

@optionalTypeArgs TResult when<TResult extends Object?>(TResult Function( String id,  String userId,  String? mediaUrl,  StatusMediaType mediaType,  String? textContent,  String? backgroundColor,  DateTime createdAt,  DateTime expiresAt,  Map<String, dynamic> metadata,  String? contactName,  String? profileImage)  $default,) {final _that = this;
switch (_that) {
case _StatusModel():
return $default(_that.id,_that.userId,_that.mediaUrl,_that.mediaType,_that.textContent,_that.backgroundColor,_that.createdAt,_that.expiresAt,_that.metadata,_that.contactName,_that.profileImage);}
}
/// A variant of `when` that fallback to returning `null`
///
/// It is equivalent to doing:
/// ```dart
/// switch (sealedClass) {
///   case Subclass(:final field):
///     return ...;
///   case _:
///     return null;
/// }
/// ```

@optionalTypeArgs TResult? whenOrNull<TResult extends Object?>(TResult? Function( String id,  String userId,  String? mediaUrl,  StatusMediaType mediaType,  String? textContent,  String? backgroundColor,  DateTime createdAt,  DateTime expiresAt,  Map<String, dynamic> metadata,  String? contactName,  String? profileImage)?  $default,) {final _that = this;
switch (_that) {
case _StatusModel() when $default != null:
return $default(_that.id,_that.userId,_that.mediaUrl,_that.mediaType,_that.textContent,_that.backgroundColor,_that.createdAt,_that.expiresAt,_that.metadata,_that.contactName,_that.profileImage);case _:
  return null;

}
}

}

/// @nodoc
@JsonSerializable()

class _StatusModel implements StatusModel {
  const _StatusModel({required this.id, required this.userId, this.mediaUrl, required this.mediaType, this.textContent, this.backgroundColor, required this.createdAt, required this.expiresAt, final  Map<String, dynamic> metadata = const {}, this.contactName, this.profileImage}): _metadata = metadata;
  factory _StatusModel.fromJson(Map<String, dynamic> json) => _$StatusModelFromJson(json);

@override final  String id;
@override final  String userId;
@override final  String? mediaUrl;
@override final  StatusMediaType mediaType;
@override final  String? textContent;
@override final  String? backgroundColor;
@override final  DateTime createdAt;
@override final  DateTime expiresAt;
 final  Map<String, dynamic> _metadata;
@override@JsonKey() Map<String, dynamic> get metadata {
  if (_metadata is EqualUnmodifiableMapView) return _metadata;
  // ignore: implicit_dynamic_type
  return EqualUnmodifiableMapView(_metadata);
}

// Resolved by the view — flat columns, no nested object
@override final  String? contactName;
@override final  String? profileImage;

/// Create a copy of StatusModel
/// with the given fields replaced by the non-null parameter values.
@override @JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
_$StatusModelCopyWith<_StatusModel> get copyWith => __$StatusModelCopyWithImpl<_StatusModel>(this, _$identity);

@override
Map<String, dynamic> toJson() {
  return _$StatusModelToJson(this, );
}

@override
bool operator ==(Object other) {
  return identical(this, other) || (other.runtimeType == runtimeType&&other is _StatusModel&&(identical(other.id, id) || other.id == id)&&(identical(other.userId, userId) || other.userId == userId)&&(identical(other.mediaUrl, mediaUrl) || other.mediaUrl == mediaUrl)&&(identical(other.mediaType, mediaType) || other.mediaType == mediaType)&&(identical(other.textContent, textContent) || other.textContent == textContent)&&(identical(other.backgroundColor, backgroundColor) || other.backgroundColor == backgroundColor)&&(identical(other.createdAt, createdAt) || other.createdAt == createdAt)&&(identical(other.expiresAt, expiresAt) || other.expiresAt == expiresAt)&&const DeepCollectionEquality().equals(other._metadata, _metadata)&&(identical(other.contactName, contactName) || other.contactName == contactName)&&(identical(other.profileImage, profileImage) || other.profileImage == profileImage));
}

@JsonKey(includeFromJson: false, includeToJson: false)
@override
int get hashCode => Object.hash(runtimeType,id,userId,mediaUrl,mediaType,textContent,backgroundColor,createdAt,expiresAt,const DeepCollectionEquality().hash(_metadata),contactName,profileImage);

@override
String toString() {
  return 'StatusModel(id: $id, userId: $userId, mediaUrl: $mediaUrl, mediaType: $mediaType, textContent: $textContent, backgroundColor: $backgroundColor, createdAt: $createdAt, expiresAt: $expiresAt, metadata: $metadata, contactName: $contactName, profileImage: $profileImage)';
}


}

/// @nodoc
abstract mixin class _$StatusModelCopyWith<$Res> implements $StatusModelCopyWith<$Res> {
  factory _$StatusModelCopyWith(_StatusModel value, $Res Function(_StatusModel) _then) = __$StatusModelCopyWithImpl;
@override @useResult
$Res call({
 String id, String userId, String? mediaUrl, StatusMediaType mediaType, String? textContent, String? backgroundColor, DateTime createdAt, DateTime expiresAt, Map<String, dynamic> metadata, String? contactName, String? profileImage
});




}
/// @nodoc
class __$StatusModelCopyWithImpl<$Res>
    implements _$StatusModelCopyWith<$Res> {
  __$StatusModelCopyWithImpl(this._self, this._then);

  final _StatusModel _self;
  final $Res Function(_StatusModel) _then;

/// Create a copy of StatusModel
/// with the given fields replaced by the non-null parameter values.
@override @pragma('vm:prefer-inline') $Res call({Object? id = null,Object? userId = null,Object? mediaUrl = freezed,Object? mediaType = null,Object? textContent = freezed,Object? backgroundColor = freezed,Object? createdAt = null,Object? expiresAt = null,Object? metadata = null,Object? contactName = freezed,Object? profileImage = freezed,}) {
  return _then(_StatusModel(
id: null == id ? _self.id : id // ignore: cast_nullable_to_non_nullable
as String,userId: null == userId ? _self.userId : userId // ignore: cast_nullable_to_non_nullable
as String,mediaUrl: freezed == mediaUrl ? _self.mediaUrl : mediaUrl // ignore: cast_nullable_to_non_nullable
as String?,mediaType: null == mediaType ? _self.mediaType : mediaType // ignore: cast_nullable_to_non_nullable
as StatusMediaType,textContent: freezed == textContent ? _self.textContent : textContent // ignore: cast_nullable_to_non_nullable
as String?,backgroundColor: freezed == backgroundColor ? _self.backgroundColor : backgroundColor // ignore: cast_nullable_to_non_nullable
as String?,createdAt: null == createdAt ? _self.createdAt : createdAt // ignore: cast_nullable_to_non_nullable
as DateTime,expiresAt: null == expiresAt ? _self.expiresAt : expiresAt // ignore: cast_nullable_to_non_nullable
as DateTime,metadata: null == metadata ? _self._metadata : metadata // ignore: cast_nullable_to_non_nullable
as Map<String, dynamic>,contactName: freezed == contactName ? _self.contactName : contactName // ignore: cast_nullable_to_non_nullable
as String?,profileImage: freezed == profileImage ? _self.profileImage : profileImage // ignore: cast_nullable_to_non_nullable
as String?,
  ));
}


}

// dart format on
