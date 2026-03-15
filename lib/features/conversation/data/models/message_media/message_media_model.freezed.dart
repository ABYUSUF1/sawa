// GENERATED CODE - DO NOT MODIFY BY HAND
// coverage:ignore-file
// ignore_for_file: type=lint
// ignore_for_file: unused_element, deprecated_member_use, deprecated_member_use_from_same_package, use_function_type_syntax_for_parameters, unnecessary_const, avoid_init_to_null, invalid_override_different_default_values_named, prefer_expression_function_bodies, annotate_overrides, invalid_annotation_target, unnecessary_question_mark

part of 'message_media_model.dart';

// **************************************************************************
// FreezedGenerator
// **************************************************************************

// dart format off
T _$identity<T>(T value) => value;

/// @nodoc
mixin _$MessageMediaModel {

 String get id; String get messageId; String get url;// remote Supabase Storage URL (confirmed)
@JsonKey(includeToJson: false, includeFromJson: false) String? get localPath;// local file path used during optimistic display
 String get mediaType;// 'image' | 'video'
 int get sortOrder; int? get width; int? get height; int? get durationMs;
/// Create a copy of MessageMediaModel
/// with the given fields replaced by the non-null parameter values.
@JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
$MessageMediaModelCopyWith<MessageMediaModel> get copyWith => _$MessageMediaModelCopyWithImpl<MessageMediaModel>(this as MessageMediaModel, _$identity);

  /// Serializes this MessageMediaModel to a JSON map.
  Map<String, dynamic> toJson();


@override
bool operator ==(Object other) {
  return identical(this, other) || (other.runtimeType == runtimeType&&other is MessageMediaModel&&(identical(other.id, id) || other.id == id)&&(identical(other.messageId, messageId) || other.messageId == messageId)&&(identical(other.url, url) || other.url == url)&&(identical(other.localPath, localPath) || other.localPath == localPath)&&(identical(other.mediaType, mediaType) || other.mediaType == mediaType)&&(identical(other.sortOrder, sortOrder) || other.sortOrder == sortOrder)&&(identical(other.width, width) || other.width == width)&&(identical(other.height, height) || other.height == height)&&(identical(other.durationMs, durationMs) || other.durationMs == durationMs));
}

@JsonKey(includeFromJson: false, includeToJson: false)
@override
int get hashCode => Object.hash(runtimeType,id,messageId,url,localPath,mediaType,sortOrder,width,height,durationMs);

@override
String toString() {
  return 'MessageMediaModel(id: $id, messageId: $messageId, url: $url, localPath: $localPath, mediaType: $mediaType, sortOrder: $sortOrder, width: $width, height: $height, durationMs: $durationMs)';
}


}

/// @nodoc
abstract mixin class $MessageMediaModelCopyWith<$Res>  {
  factory $MessageMediaModelCopyWith(MessageMediaModel value, $Res Function(MessageMediaModel) _then) = _$MessageMediaModelCopyWithImpl;
@useResult
$Res call({
 String id, String messageId, String url,@JsonKey(includeToJson: false, includeFromJson: false) String? localPath, String mediaType, int sortOrder, int? width, int? height, int? durationMs
});




}
/// @nodoc
class _$MessageMediaModelCopyWithImpl<$Res>
    implements $MessageMediaModelCopyWith<$Res> {
  _$MessageMediaModelCopyWithImpl(this._self, this._then);

  final MessageMediaModel _self;
  final $Res Function(MessageMediaModel) _then;

/// Create a copy of MessageMediaModel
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


/// Adds pattern-matching-related methods to [MessageMediaModel].
extension MessageMediaModelPatterns on MessageMediaModel {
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

@optionalTypeArgs TResult maybeMap<TResult extends Object?>(TResult Function( _MessageMediaModel value)?  $default,{required TResult orElse(),}){
final _that = this;
switch (_that) {
case _MessageMediaModel() when $default != null:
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

@optionalTypeArgs TResult map<TResult extends Object?>(TResult Function( _MessageMediaModel value)  $default,){
final _that = this;
switch (_that) {
case _MessageMediaModel():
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

@optionalTypeArgs TResult? mapOrNull<TResult extends Object?>(TResult? Function( _MessageMediaModel value)?  $default,){
final _that = this;
switch (_that) {
case _MessageMediaModel() when $default != null:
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

@optionalTypeArgs TResult maybeWhen<TResult extends Object?>(TResult Function( String id,  String messageId,  String url, @JsonKey(includeToJson: false, includeFromJson: false)  String? localPath,  String mediaType,  int sortOrder,  int? width,  int? height,  int? durationMs)?  $default,{required TResult orElse(),}) {final _that = this;
switch (_that) {
case _MessageMediaModel() when $default != null:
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

@optionalTypeArgs TResult when<TResult extends Object?>(TResult Function( String id,  String messageId,  String url, @JsonKey(includeToJson: false, includeFromJson: false)  String? localPath,  String mediaType,  int sortOrder,  int? width,  int? height,  int? durationMs)  $default,) {final _that = this;
switch (_that) {
case _MessageMediaModel():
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

@optionalTypeArgs TResult? whenOrNull<TResult extends Object?>(TResult? Function( String id,  String messageId,  String url, @JsonKey(includeToJson: false, includeFromJson: false)  String? localPath,  String mediaType,  int sortOrder,  int? width,  int? height,  int? durationMs)?  $default,) {final _that = this;
switch (_that) {
case _MessageMediaModel() when $default != null:
return $default(_that.id,_that.messageId,_that.url,_that.localPath,_that.mediaType,_that.sortOrder,_that.width,_that.height,_that.durationMs);case _:
  return null;

}
}

}

/// @nodoc
@JsonSerializable()

class _MessageMediaModel implements MessageMediaModel {
  const _MessageMediaModel({required this.id, required this.messageId, required this.url, @JsonKey(includeToJson: false, includeFromJson: false) this.localPath, required this.mediaType, required this.sortOrder, this.width, this.height, this.durationMs});
  factory _MessageMediaModel.fromJson(Map<String, dynamic> json) => _$MessageMediaModelFromJson(json);

@override final  String id;
@override final  String messageId;
@override final  String url;
// remote Supabase Storage URL (confirmed)
@override@JsonKey(includeToJson: false, includeFromJson: false) final  String? localPath;
// local file path used during optimistic display
@override final  String mediaType;
// 'image' | 'video'
@override final  int sortOrder;
@override final  int? width;
@override final  int? height;
@override final  int? durationMs;

/// Create a copy of MessageMediaModel
/// with the given fields replaced by the non-null parameter values.
@override @JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
_$MessageMediaModelCopyWith<_MessageMediaModel> get copyWith => __$MessageMediaModelCopyWithImpl<_MessageMediaModel>(this, _$identity);

@override
Map<String, dynamic> toJson() {
  return _$MessageMediaModelToJson(this, );
}

@override
bool operator ==(Object other) {
  return identical(this, other) || (other.runtimeType == runtimeType&&other is _MessageMediaModel&&(identical(other.id, id) || other.id == id)&&(identical(other.messageId, messageId) || other.messageId == messageId)&&(identical(other.url, url) || other.url == url)&&(identical(other.localPath, localPath) || other.localPath == localPath)&&(identical(other.mediaType, mediaType) || other.mediaType == mediaType)&&(identical(other.sortOrder, sortOrder) || other.sortOrder == sortOrder)&&(identical(other.width, width) || other.width == width)&&(identical(other.height, height) || other.height == height)&&(identical(other.durationMs, durationMs) || other.durationMs == durationMs));
}

@JsonKey(includeFromJson: false, includeToJson: false)
@override
int get hashCode => Object.hash(runtimeType,id,messageId,url,localPath,mediaType,sortOrder,width,height,durationMs);

@override
String toString() {
  return 'MessageMediaModel(id: $id, messageId: $messageId, url: $url, localPath: $localPath, mediaType: $mediaType, sortOrder: $sortOrder, width: $width, height: $height, durationMs: $durationMs)';
}


}

/// @nodoc
abstract mixin class _$MessageMediaModelCopyWith<$Res> implements $MessageMediaModelCopyWith<$Res> {
  factory _$MessageMediaModelCopyWith(_MessageMediaModel value, $Res Function(_MessageMediaModel) _then) = __$MessageMediaModelCopyWithImpl;
@override @useResult
$Res call({
 String id, String messageId, String url,@JsonKey(includeToJson: false, includeFromJson: false) String? localPath, String mediaType, int sortOrder, int? width, int? height, int? durationMs
});




}
/// @nodoc
class __$MessageMediaModelCopyWithImpl<$Res>
    implements _$MessageMediaModelCopyWith<$Res> {
  __$MessageMediaModelCopyWithImpl(this._self, this._then);

  final _MessageMediaModel _self;
  final $Res Function(_MessageMediaModel) _then;

/// Create a copy of MessageMediaModel
/// with the given fields replaced by the non-null parameter values.
@override @pragma('vm:prefer-inline') $Res call({Object? id = null,Object? messageId = null,Object? url = null,Object? localPath = freezed,Object? mediaType = null,Object? sortOrder = null,Object? width = freezed,Object? height = freezed,Object? durationMs = freezed,}) {
  return _then(_MessageMediaModel(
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
