// GENERATED CODE - DO NOT MODIFY BY HAND
// coverage:ignore-file
// ignore_for_file: type=lint
// ignore_for_file: unused_element, deprecated_member_use, deprecated_member_use_from_same_package, use_function_type_syntax_for_parameters, unnecessary_const, avoid_init_to_null, invalid_override_different_default_values_named, prefer_expression_function_bodies, annotate_overrides, invalid_annotation_target, unnecessary_question_mark

part of 'status_entity.dart';

// **************************************************************************
// FreezedGenerator
// **************************************************************************

// dart format off
T _$identity<T>(T value) => value;
/// @nodoc
mixin _$StatusEntity {

 String get id; String get userId; StatusMediaType get mediaType; DateTime get createdAt; DateTime get expiresAt; String? get mediaUrl; String? get textContent; String? get backgroundColor; Map<String, dynamic> get metadata;// Resolved by status_feed_view
 String? get contactName; String? get profileImage;// Populated separately from status_viewer_view
 List<StatusViewEntity> get views;
/// Create a copy of StatusEntity
/// with the given fields replaced by the non-null parameter values.
@JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
$StatusEntityCopyWith<StatusEntity> get copyWith => _$StatusEntityCopyWithImpl<StatusEntity>(this as StatusEntity, _$identity);



@override
bool operator ==(Object other) {
  return identical(this, other) || (other.runtimeType == runtimeType&&other is StatusEntity&&(identical(other.id, id) || other.id == id)&&(identical(other.userId, userId) || other.userId == userId)&&(identical(other.mediaType, mediaType) || other.mediaType == mediaType)&&(identical(other.createdAt, createdAt) || other.createdAt == createdAt)&&(identical(other.expiresAt, expiresAt) || other.expiresAt == expiresAt)&&(identical(other.mediaUrl, mediaUrl) || other.mediaUrl == mediaUrl)&&(identical(other.textContent, textContent) || other.textContent == textContent)&&(identical(other.backgroundColor, backgroundColor) || other.backgroundColor == backgroundColor)&&const DeepCollectionEquality().equals(other.metadata, metadata)&&(identical(other.contactName, contactName) || other.contactName == contactName)&&(identical(other.profileImage, profileImage) || other.profileImage == profileImage)&&const DeepCollectionEquality().equals(other.views, views));
}


@override
int get hashCode => Object.hash(runtimeType,id,userId,mediaType,createdAt,expiresAt,mediaUrl,textContent,backgroundColor,const DeepCollectionEquality().hash(metadata),contactName,profileImage,const DeepCollectionEquality().hash(views));

@override
String toString() {
  return 'StatusEntity(id: $id, userId: $userId, mediaType: $mediaType, createdAt: $createdAt, expiresAt: $expiresAt, mediaUrl: $mediaUrl, textContent: $textContent, backgroundColor: $backgroundColor, metadata: $metadata, contactName: $contactName, profileImage: $profileImage, views: $views)';
}


}

/// @nodoc
abstract mixin class $StatusEntityCopyWith<$Res>  {
  factory $StatusEntityCopyWith(StatusEntity value, $Res Function(StatusEntity) _then) = _$StatusEntityCopyWithImpl;
@useResult
$Res call({
 String id, String userId, StatusMediaType mediaType, DateTime createdAt, DateTime expiresAt, String? mediaUrl, String? textContent, String? backgroundColor, Map<String, dynamic> metadata, String? contactName, String? profileImage, List<StatusViewEntity> views
});




}
/// @nodoc
class _$StatusEntityCopyWithImpl<$Res>
    implements $StatusEntityCopyWith<$Res> {
  _$StatusEntityCopyWithImpl(this._self, this._then);

  final StatusEntity _self;
  final $Res Function(StatusEntity) _then;

/// Create a copy of StatusEntity
/// with the given fields replaced by the non-null parameter values.
@pragma('vm:prefer-inline') @override $Res call({Object? id = null,Object? userId = null,Object? mediaType = null,Object? createdAt = null,Object? expiresAt = null,Object? mediaUrl = freezed,Object? textContent = freezed,Object? backgroundColor = freezed,Object? metadata = null,Object? contactName = freezed,Object? profileImage = freezed,Object? views = null,}) {
  return _then(_self.copyWith(
id: null == id ? _self.id : id // ignore: cast_nullable_to_non_nullable
as String,userId: null == userId ? _self.userId : userId // ignore: cast_nullable_to_non_nullable
as String,mediaType: null == mediaType ? _self.mediaType : mediaType // ignore: cast_nullable_to_non_nullable
as StatusMediaType,createdAt: null == createdAt ? _self.createdAt : createdAt // ignore: cast_nullable_to_non_nullable
as DateTime,expiresAt: null == expiresAt ? _self.expiresAt : expiresAt // ignore: cast_nullable_to_non_nullable
as DateTime,mediaUrl: freezed == mediaUrl ? _self.mediaUrl : mediaUrl // ignore: cast_nullable_to_non_nullable
as String?,textContent: freezed == textContent ? _self.textContent : textContent // ignore: cast_nullable_to_non_nullable
as String?,backgroundColor: freezed == backgroundColor ? _self.backgroundColor : backgroundColor // ignore: cast_nullable_to_non_nullable
as String?,metadata: null == metadata ? _self.metadata : metadata // ignore: cast_nullable_to_non_nullable
as Map<String, dynamic>,contactName: freezed == contactName ? _self.contactName : contactName // ignore: cast_nullable_to_non_nullable
as String?,profileImage: freezed == profileImage ? _self.profileImage : profileImage // ignore: cast_nullable_to_non_nullable
as String?,views: null == views ? _self.views : views // ignore: cast_nullable_to_non_nullable
as List<StatusViewEntity>,
  ));
}

}


/// Adds pattern-matching-related methods to [StatusEntity].
extension StatusEntityPatterns on StatusEntity {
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

@optionalTypeArgs TResult maybeMap<TResult extends Object?>(TResult Function( _StatusEntity value)?  $default,{required TResult orElse(),}){
final _that = this;
switch (_that) {
case _StatusEntity() when $default != null:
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

@optionalTypeArgs TResult map<TResult extends Object?>(TResult Function( _StatusEntity value)  $default,){
final _that = this;
switch (_that) {
case _StatusEntity():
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

@optionalTypeArgs TResult? mapOrNull<TResult extends Object?>(TResult? Function( _StatusEntity value)?  $default,){
final _that = this;
switch (_that) {
case _StatusEntity() when $default != null:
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

@optionalTypeArgs TResult maybeWhen<TResult extends Object?>(TResult Function( String id,  String userId,  StatusMediaType mediaType,  DateTime createdAt,  DateTime expiresAt,  String? mediaUrl,  String? textContent,  String? backgroundColor,  Map<String, dynamic> metadata,  String? contactName,  String? profileImage,  List<StatusViewEntity> views)?  $default,{required TResult orElse(),}) {final _that = this;
switch (_that) {
case _StatusEntity() when $default != null:
return $default(_that.id,_that.userId,_that.mediaType,_that.createdAt,_that.expiresAt,_that.mediaUrl,_that.textContent,_that.backgroundColor,_that.metadata,_that.contactName,_that.profileImage,_that.views);case _:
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

@optionalTypeArgs TResult when<TResult extends Object?>(TResult Function( String id,  String userId,  StatusMediaType mediaType,  DateTime createdAt,  DateTime expiresAt,  String? mediaUrl,  String? textContent,  String? backgroundColor,  Map<String, dynamic> metadata,  String? contactName,  String? profileImage,  List<StatusViewEntity> views)  $default,) {final _that = this;
switch (_that) {
case _StatusEntity():
return $default(_that.id,_that.userId,_that.mediaType,_that.createdAt,_that.expiresAt,_that.mediaUrl,_that.textContent,_that.backgroundColor,_that.metadata,_that.contactName,_that.profileImage,_that.views);}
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

@optionalTypeArgs TResult? whenOrNull<TResult extends Object?>(TResult? Function( String id,  String userId,  StatusMediaType mediaType,  DateTime createdAt,  DateTime expiresAt,  String? mediaUrl,  String? textContent,  String? backgroundColor,  Map<String, dynamic> metadata,  String? contactName,  String? profileImage,  List<StatusViewEntity> views)?  $default,) {final _that = this;
switch (_that) {
case _StatusEntity() when $default != null:
return $default(_that.id,_that.userId,_that.mediaType,_that.createdAt,_that.expiresAt,_that.mediaUrl,_that.textContent,_that.backgroundColor,_that.metadata,_that.contactName,_that.profileImage,_that.views);case _:
  return null;

}
}

}

/// @nodoc


class _StatusEntity extends StatusEntity {
  const _StatusEntity({required this.id, required this.userId, required this.mediaType, required this.createdAt, required this.expiresAt, this.mediaUrl, this.textContent, this.backgroundColor, final  Map<String, dynamic> metadata = const {}, this.contactName, this.profileImage, final  List<StatusViewEntity> views = const []}): _metadata = metadata,_views = views,super._();
  

@override final  String id;
@override final  String userId;
@override final  StatusMediaType mediaType;
@override final  DateTime createdAt;
@override final  DateTime expiresAt;
@override final  String? mediaUrl;
@override final  String? textContent;
@override final  String? backgroundColor;
 final  Map<String, dynamic> _metadata;
@override@JsonKey() Map<String, dynamic> get metadata {
  if (_metadata is EqualUnmodifiableMapView) return _metadata;
  // ignore: implicit_dynamic_type
  return EqualUnmodifiableMapView(_metadata);
}

// Resolved by status_feed_view
@override final  String? contactName;
@override final  String? profileImage;
// Populated separately from status_viewer_view
 final  List<StatusViewEntity> _views;
// Populated separately from status_viewer_view
@override@JsonKey() List<StatusViewEntity> get views {
  if (_views is EqualUnmodifiableListView) return _views;
  // ignore: implicit_dynamic_type
  return EqualUnmodifiableListView(_views);
}


/// Create a copy of StatusEntity
/// with the given fields replaced by the non-null parameter values.
@override @JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
_$StatusEntityCopyWith<_StatusEntity> get copyWith => __$StatusEntityCopyWithImpl<_StatusEntity>(this, _$identity);



@override
bool operator ==(Object other) {
  return identical(this, other) || (other.runtimeType == runtimeType&&other is _StatusEntity&&(identical(other.id, id) || other.id == id)&&(identical(other.userId, userId) || other.userId == userId)&&(identical(other.mediaType, mediaType) || other.mediaType == mediaType)&&(identical(other.createdAt, createdAt) || other.createdAt == createdAt)&&(identical(other.expiresAt, expiresAt) || other.expiresAt == expiresAt)&&(identical(other.mediaUrl, mediaUrl) || other.mediaUrl == mediaUrl)&&(identical(other.textContent, textContent) || other.textContent == textContent)&&(identical(other.backgroundColor, backgroundColor) || other.backgroundColor == backgroundColor)&&const DeepCollectionEquality().equals(other._metadata, _metadata)&&(identical(other.contactName, contactName) || other.contactName == contactName)&&(identical(other.profileImage, profileImage) || other.profileImage == profileImage)&&const DeepCollectionEquality().equals(other._views, _views));
}


@override
int get hashCode => Object.hash(runtimeType,id,userId,mediaType,createdAt,expiresAt,mediaUrl,textContent,backgroundColor,const DeepCollectionEquality().hash(_metadata),contactName,profileImage,const DeepCollectionEquality().hash(_views));

@override
String toString() {
  return 'StatusEntity(id: $id, userId: $userId, mediaType: $mediaType, createdAt: $createdAt, expiresAt: $expiresAt, mediaUrl: $mediaUrl, textContent: $textContent, backgroundColor: $backgroundColor, metadata: $metadata, contactName: $contactName, profileImage: $profileImage, views: $views)';
}


}

/// @nodoc
abstract mixin class _$StatusEntityCopyWith<$Res> implements $StatusEntityCopyWith<$Res> {
  factory _$StatusEntityCopyWith(_StatusEntity value, $Res Function(_StatusEntity) _then) = __$StatusEntityCopyWithImpl;
@override @useResult
$Res call({
 String id, String userId, StatusMediaType mediaType, DateTime createdAt, DateTime expiresAt, String? mediaUrl, String? textContent, String? backgroundColor, Map<String, dynamic> metadata, String? contactName, String? profileImage, List<StatusViewEntity> views
});




}
/// @nodoc
class __$StatusEntityCopyWithImpl<$Res>
    implements _$StatusEntityCopyWith<$Res> {
  __$StatusEntityCopyWithImpl(this._self, this._then);

  final _StatusEntity _self;
  final $Res Function(_StatusEntity) _then;

/// Create a copy of StatusEntity
/// with the given fields replaced by the non-null parameter values.
@override @pragma('vm:prefer-inline') $Res call({Object? id = null,Object? userId = null,Object? mediaType = null,Object? createdAt = null,Object? expiresAt = null,Object? mediaUrl = freezed,Object? textContent = freezed,Object? backgroundColor = freezed,Object? metadata = null,Object? contactName = freezed,Object? profileImage = freezed,Object? views = null,}) {
  return _then(_StatusEntity(
id: null == id ? _self.id : id // ignore: cast_nullable_to_non_nullable
as String,userId: null == userId ? _self.userId : userId // ignore: cast_nullable_to_non_nullable
as String,mediaType: null == mediaType ? _self.mediaType : mediaType // ignore: cast_nullable_to_non_nullable
as StatusMediaType,createdAt: null == createdAt ? _self.createdAt : createdAt // ignore: cast_nullable_to_non_nullable
as DateTime,expiresAt: null == expiresAt ? _self.expiresAt : expiresAt // ignore: cast_nullable_to_non_nullable
as DateTime,mediaUrl: freezed == mediaUrl ? _self.mediaUrl : mediaUrl // ignore: cast_nullable_to_non_nullable
as String?,textContent: freezed == textContent ? _self.textContent : textContent // ignore: cast_nullable_to_non_nullable
as String?,backgroundColor: freezed == backgroundColor ? _self.backgroundColor : backgroundColor // ignore: cast_nullable_to_non_nullable
as String?,metadata: null == metadata ? _self._metadata : metadata // ignore: cast_nullable_to_non_nullable
as Map<String, dynamic>,contactName: freezed == contactName ? _self.contactName : contactName // ignore: cast_nullable_to_non_nullable
as String?,profileImage: freezed == profileImage ? _self.profileImage : profileImage // ignore: cast_nullable_to_non_nullable
as String?,views: null == views ? _self._views : views // ignore: cast_nullable_to_non_nullable
as List<StatusViewEntity>,
  ));
}


}

// dart format on
