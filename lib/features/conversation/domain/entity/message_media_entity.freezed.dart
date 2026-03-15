// GENERATED CODE - DO NOT MODIFY BY HAND
// coverage:ignore-file
// ignore_for_file: type=lint
// ignore_for_file: unused_element, deprecated_member_use, deprecated_member_use_from_same_package, use_function_type_syntax_for_parameters, unnecessary_const, avoid_init_to_null, invalid_override_different_default_values_named, prefer_expression_function_bodies, annotate_overrides, invalid_annotation_target, unnecessary_question_mark

part of 'message_media_entity.dart';

// **************************************************************************
// FreezedGenerator
// **************************************************************************

// dart format off
T _$identity<T>(T value) => value;
/// @nodoc
mixin _$MessageMediaEntity {

 String get id; String get messageId; String get url; String? get localPath; String get mediaType; int get sortOrder; int? get width; int? get height; int? get durationMs;
/// Create a copy of MessageMediaEntity
/// with the given fields replaced by the non-null parameter values.
@JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
$MessageMediaEntityCopyWith<MessageMediaEntity> get copyWith => _$MessageMediaEntityCopyWithImpl<MessageMediaEntity>(this as MessageMediaEntity, _$identity);



@override
bool operator ==(Object other) {
  return identical(this, other) || (other.runtimeType == runtimeType&&other is MessageMediaEntity&&(identical(other.id, id) || other.id == id)&&(identical(other.messageId, messageId) || other.messageId == messageId)&&(identical(other.url, url) || other.url == url)&&(identical(other.localPath, localPath) || other.localPath == localPath)&&(identical(other.mediaType, mediaType) || other.mediaType == mediaType)&&(identical(other.sortOrder, sortOrder) || other.sortOrder == sortOrder)&&(identical(other.width, width) || other.width == width)&&(identical(other.height, height) || other.height == height)&&(identical(other.durationMs, durationMs) || other.durationMs == durationMs));
}


@override
int get hashCode => Object.hash(runtimeType,id,messageId,url,localPath,mediaType,sortOrder,width,height,durationMs);

@override
String toString() {
  return 'MessageMediaEntity(id: $id, messageId: $messageId, url: $url, localPath: $localPath, mediaType: $mediaType, sortOrder: $sortOrder, width: $width, height: $height, durationMs: $durationMs)';
}


}

/// @nodoc
abstract mixin class $MessageMediaEntityCopyWith<$Res>  {
  factory $MessageMediaEntityCopyWith(MessageMediaEntity value, $Res Function(MessageMediaEntity) _then) = _$MessageMediaEntityCopyWithImpl;
@useResult
$Res call({
 String id, String messageId, String url, String? localPath, String mediaType, int sortOrder, int? width, int? height, int? durationMs
});




}
/// @nodoc
class _$MessageMediaEntityCopyWithImpl<$Res>
    implements $MessageMediaEntityCopyWith<$Res> {
  _$MessageMediaEntityCopyWithImpl(this._self, this._then);

  final MessageMediaEntity _self;
  final $Res Function(MessageMediaEntity) _then;

/// Create a copy of MessageMediaEntity
/// with the given fields replaced by the non-null parameter values.
@pragma('vm:prefer-inline') @override $Res call({Object? id = null,Object? messageId = null,Object? url = null,Object? localPath = freezed,Object? mediaType = null,Object? sortOrder = null,Object? width = freezed,Object? height = freezed,Object? durationMs = freezed,}) {
  return _then(_self.copyWith(
id: null == id ? _self.id : id // ignore: cast_nullable_to_non_nullable
as String,messageId: null == messageId ? _self.messageId : messageId // ignore: cast_nullable_to_non_nullable
as String,url: null == url ? _self.url : url // ignore: cast_nullable_to_non_nullable
as String,localPath: freezed == localPath ? _self.localPath : localPath // ignore: cast_nullable_to_non_nullable
as String?,mediaType: null == mediaType ? _self.mediaType : mediaType // ignore: cast_nullable_to_non_nullable
as String,sortOrder: null == sortOrder ? _self.sortOrder : sortOrder // ignore: cast_nullable_to_non_nullable
as int,width: freezed == width ? _self.width : width // ignore: cast_nullable_to_non_nullable
as int?,height: freezed == height ? _self.height : height // ignore: cast_nullable_to_non_nullable
as int?,durationMs: freezed == durationMs ? _self.durationMs : durationMs // ignore: cast_nullable_to_non_nullable
as int?,
  ));
}

}


/// Adds pattern-matching-related methods to [MessageMediaEntity].
extension MessageMediaEntityPatterns on MessageMediaEntity {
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

@optionalTypeArgs TResult maybeMap<TResult extends Object?>(TResult Function( _MessageMediaEntity value)?  $default,{required TResult orElse(),}){
final _that = this;
switch (_that) {
case _MessageMediaEntity() when $default != null:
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

@optionalTypeArgs TResult map<TResult extends Object?>(TResult Function( _MessageMediaEntity value)  $default,){
final _that = this;
switch (_that) {
case _MessageMediaEntity():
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

@optionalTypeArgs TResult? mapOrNull<TResult extends Object?>(TResult? Function( _MessageMediaEntity value)?  $default,){
final _that = this;
switch (_that) {
case _MessageMediaEntity() when $default != null:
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

@optionalTypeArgs TResult maybeWhen<TResult extends Object?>(TResult Function( String id,  String messageId,  String url,  String? localPath,  String mediaType,  int sortOrder,  int? width,  int? height,  int? durationMs)?  $default,{required TResult orElse(),}) {final _that = this;
switch (_that) {
case _MessageMediaEntity() when $default != null:
return $default(_that.id,_that.messageId,_that.url,_that.localPath,_that.mediaType,_that.sortOrder,_that.width,_that.height,_that.durationMs);case _:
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

@optionalTypeArgs TResult when<TResult extends Object?>(TResult Function( String id,  String messageId,  String url,  String? localPath,  String mediaType,  int sortOrder,  int? width,  int? height,  int? durationMs)  $default,) {final _that = this;
switch (_that) {
case _MessageMediaEntity():
return $default(_that.id,_that.messageId,_that.url,_that.localPath,_that.mediaType,_that.sortOrder,_that.width,_that.height,_that.durationMs);}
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

@optionalTypeArgs TResult? whenOrNull<TResult extends Object?>(TResult? Function( String id,  String messageId,  String url,  String? localPath,  String mediaType,  int sortOrder,  int? width,  int? height,  int? durationMs)?  $default,) {final _that = this;
switch (_that) {
case _MessageMediaEntity() when $default != null:
return $default(_that.id,_that.messageId,_that.url,_that.localPath,_that.mediaType,_that.sortOrder,_that.width,_that.height,_that.durationMs);case _:
  return null;

}
}

}

/// @nodoc


class _MessageMediaEntity extends MessageMediaEntity {
  const _MessageMediaEntity({required this.id, required this.messageId, required this.url, this.localPath, required this.mediaType, required this.sortOrder, this.width, this.height, this.durationMs}): super._();
  

@override final  String id;
@override final  String messageId;
@override final  String url;
@override final  String? localPath;
@override final  String mediaType;
@override final  int sortOrder;
@override final  int? width;
@override final  int? height;
@override final  int? durationMs;

/// Create a copy of MessageMediaEntity
/// with the given fields replaced by the non-null parameter values.
@override @JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
_$MessageMediaEntityCopyWith<_MessageMediaEntity> get copyWith => __$MessageMediaEntityCopyWithImpl<_MessageMediaEntity>(this, _$identity);



@override
bool operator ==(Object other) {
  return identical(this, other) || (other.runtimeType == runtimeType&&other is _MessageMediaEntity&&(identical(other.id, id) || other.id == id)&&(identical(other.messageId, messageId) || other.messageId == messageId)&&(identical(other.url, url) || other.url == url)&&(identical(other.localPath, localPath) || other.localPath == localPath)&&(identical(other.mediaType, mediaType) || other.mediaType == mediaType)&&(identical(other.sortOrder, sortOrder) || other.sortOrder == sortOrder)&&(identical(other.width, width) || other.width == width)&&(identical(other.height, height) || other.height == height)&&(identical(other.durationMs, durationMs) || other.durationMs == durationMs));
}


@override
int get hashCode => Object.hash(runtimeType,id,messageId,url,localPath,mediaType,sortOrder,width,height,durationMs);

@override
String toString() {
  return 'MessageMediaEntity(id: $id, messageId: $messageId, url: $url, localPath: $localPath, mediaType: $mediaType, sortOrder: $sortOrder, width: $width, height: $height, durationMs: $durationMs)';
}


}

/// @nodoc
abstract mixin class _$MessageMediaEntityCopyWith<$Res> implements $MessageMediaEntityCopyWith<$Res> {
  factory _$MessageMediaEntityCopyWith(_MessageMediaEntity value, $Res Function(_MessageMediaEntity) _then) = __$MessageMediaEntityCopyWithImpl;
@override @useResult
$Res call({
 String id, String messageId, String url, String? localPath, String mediaType, int sortOrder, int? width, int? height, int? durationMs
});




}
/// @nodoc
class __$MessageMediaEntityCopyWithImpl<$Res>
    implements _$MessageMediaEntityCopyWith<$Res> {
  __$MessageMediaEntityCopyWithImpl(this._self, this._then);

  final _MessageMediaEntity _self;
  final $Res Function(_MessageMediaEntity) _then;

/// Create a copy of MessageMediaEntity
/// with the given fields replaced by the non-null parameter values.
@override @pragma('vm:prefer-inline') $Res call({Object? id = null,Object? messageId = null,Object? url = null,Object? localPath = freezed,Object? mediaType = null,Object? sortOrder = null,Object? width = freezed,Object? height = freezed,Object? durationMs = freezed,}) {
  return _then(_MessageMediaEntity(
id: null == id ? _self.id : id // ignore: cast_nullable_to_non_nullable
as String,messageId: null == messageId ? _self.messageId : messageId // ignore: cast_nullable_to_non_nullable
as String,url: null == url ? _self.url : url // ignore: cast_nullable_to_non_nullable
as String,localPath: freezed == localPath ? _self.localPath : localPath // ignore: cast_nullable_to_non_nullable
as String?,mediaType: null == mediaType ? _self.mediaType : mediaType // ignore: cast_nullable_to_non_nullable
as String,sortOrder: null == sortOrder ? _self.sortOrder : sortOrder // ignore: cast_nullable_to_non_nullable
as int,width: freezed == width ? _self.width : width // ignore: cast_nullable_to_non_nullable
as int?,height: freezed == height ? _self.height : height // ignore: cast_nullable_to_non_nullable
as int?,durationMs: freezed == durationMs ? _self.durationMs : durationMs // ignore: cast_nullable_to_non_nullable
as int?,
  ));
}


}

// dart format on
