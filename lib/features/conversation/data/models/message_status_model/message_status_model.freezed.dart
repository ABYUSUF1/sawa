// GENERATED CODE - DO NOT MODIFY BY HAND
// coverage:ignore-file
// ignore_for_file: type=lint
// ignore_for_file: unused_element, deprecated_member_use, deprecated_member_use_from_same_package, use_function_type_syntax_for_parameters, unnecessary_const, avoid_init_to_null, invalid_override_different_default_values_named, prefer_expression_function_bodies, annotate_overrides, invalid_annotation_target, unnecessary_question_mark

part of 'message_status_model.dart';

// **************************************************************************
// FreezedGenerator
// **************************************************************************

// dart format off
T _$identity<T>(T value) => value;

/// @nodoc
mixin _$MessageStatusModel {

 String get messageId; String get userId; String get roomId; MessageStatusType get status; DateTime get updatedAt;
/// Create a copy of MessageStatusModel
/// with the given fields replaced by the non-null parameter values.
@JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
$MessageStatusModelCopyWith<MessageStatusModel> get copyWith => _$MessageStatusModelCopyWithImpl<MessageStatusModel>(this as MessageStatusModel, _$identity);

  /// Serializes this MessageStatusModel to a JSON map.
  Map<String, dynamic> toJson();


@override
bool operator ==(Object other) {
  return identical(this, other) || (other.runtimeType == runtimeType&&other is MessageStatusModel&&(identical(other.messageId, messageId) || other.messageId == messageId)&&(identical(other.userId, userId) || other.userId == userId)&&(identical(other.roomId, roomId) || other.roomId == roomId)&&(identical(other.status, status) || other.status == status)&&(identical(other.updatedAt, updatedAt) || other.updatedAt == updatedAt));
}

@JsonKey(includeFromJson: false, includeToJson: false)
@override
int get hashCode => Object.hash(runtimeType,messageId,userId,roomId,status,updatedAt);

@override
String toString() {
  return 'MessageStatusModel(messageId: $messageId, userId: $userId, roomId: $roomId, status: $status, updatedAt: $updatedAt)';
}


}

/// @nodoc
abstract mixin class $MessageStatusModelCopyWith<$Res>  {
  factory $MessageStatusModelCopyWith(MessageStatusModel value, $Res Function(MessageStatusModel) _then) = _$MessageStatusModelCopyWithImpl;
@useResult
$Res call({
 String messageId, String userId, String roomId, MessageStatusType status, DateTime updatedAt
});




}
/// @nodoc
class _$MessageStatusModelCopyWithImpl<$Res>
    implements $MessageStatusModelCopyWith<$Res> {
  _$MessageStatusModelCopyWithImpl(this._self, this._then);

  final MessageStatusModel _self;
  final $Res Function(MessageStatusModel) _then;

/// Create a copy of MessageStatusModel
/// with the given fields replaced by the non-null parameter values.
@pragma('vm:prefer-inline') @override $Res call({Object? messageId = null,Object? userId = null,Object? roomId = null,Object? status = null,Object? updatedAt = null,}) {
  return _then(_self.copyWith(
messageId: null == messageId ? _self.messageId : messageId // ignore: cast_nullable_to_non_nullable
as String,userId: null == userId ? _self.userId : userId // ignore: cast_nullable_to_non_nullable
as String,roomId: null == roomId ? _self.roomId : roomId // ignore: cast_nullable_to_non_nullable
as String,status: null == status ? _self.status : status // ignore: cast_nullable_to_non_nullable
as MessageStatusType,updatedAt: null == updatedAt ? _self.updatedAt : updatedAt // ignore: cast_nullable_to_non_nullable
as DateTime,
  ));
}

}


/// Adds pattern-matching-related methods to [MessageStatusModel].
extension MessageStatusModelPatterns on MessageStatusModel {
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

@optionalTypeArgs TResult maybeMap<TResult extends Object?>(TResult Function( _MessageStatusModel value)?  $default,{required TResult orElse(),}){
final _that = this;
switch (_that) {
case _MessageStatusModel() when $default != null:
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

@optionalTypeArgs TResult map<TResult extends Object?>(TResult Function( _MessageStatusModel value)  $default,){
final _that = this;
switch (_that) {
case _MessageStatusModel():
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

@optionalTypeArgs TResult? mapOrNull<TResult extends Object?>(TResult? Function( _MessageStatusModel value)?  $default,){
final _that = this;
switch (_that) {
case _MessageStatusModel() when $default != null:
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

@optionalTypeArgs TResult maybeWhen<TResult extends Object?>(TResult Function( String messageId,  String userId,  String roomId,  MessageStatusType status,  DateTime updatedAt)?  $default,{required TResult orElse(),}) {final _that = this;
switch (_that) {
case _MessageStatusModel() when $default != null:
return $default(_that.messageId,_that.userId,_that.roomId,_that.status,_that.updatedAt);case _:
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

@optionalTypeArgs TResult when<TResult extends Object?>(TResult Function( String messageId,  String userId,  String roomId,  MessageStatusType status,  DateTime updatedAt)  $default,) {final _that = this;
switch (_that) {
case _MessageStatusModel():
return $default(_that.messageId,_that.userId,_that.roomId,_that.status,_that.updatedAt);}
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

@optionalTypeArgs TResult? whenOrNull<TResult extends Object?>(TResult? Function( String messageId,  String userId,  String roomId,  MessageStatusType status,  DateTime updatedAt)?  $default,) {final _that = this;
switch (_that) {
case _MessageStatusModel() when $default != null:
return $default(_that.messageId,_that.userId,_that.roomId,_that.status,_that.updatedAt);case _:
  return null;

}
}

}

/// @nodoc
@JsonSerializable()

class _MessageStatusModel implements MessageStatusModel {
  const _MessageStatusModel({required this.messageId, required this.userId, required this.roomId, required this.status, required this.updatedAt});
  factory _MessageStatusModel.fromJson(Map<String, dynamic> json) => _$MessageStatusModelFromJson(json);

@override final  String messageId;
@override final  String userId;
@override final  String roomId;
@override final  MessageStatusType status;
@override final  DateTime updatedAt;

/// Create a copy of MessageStatusModel
/// with the given fields replaced by the non-null parameter values.
@override @JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
_$MessageStatusModelCopyWith<_MessageStatusModel> get copyWith => __$MessageStatusModelCopyWithImpl<_MessageStatusModel>(this, _$identity);

@override
Map<String, dynamic> toJson() {
  return _$MessageStatusModelToJson(this, );
}

@override
bool operator ==(Object other) {
  return identical(this, other) || (other.runtimeType == runtimeType&&other is _MessageStatusModel&&(identical(other.messageId, messageId) || other.messageId == messageId)&&(identical(other.userId, userId) || other.userId == userId)&&(identical(other.roomId, roomId) || other.roomId == roomId)&&(identical(other.status, status) || other.status == status)&&(identical(other.updatedAt, updatedAt) || other.updatedAt == updatedAt));
}

@JsonKey(includeFromJson: false, includeToJson: false)
@override
int get hashCode => Object.hash(runtimeType,messageId,userId,roomId,status,updatedAt);

@override
String toString() {
  return 'MessageStatusModel(messageId: $messageId, userId: $userId, roomId: $roomId, status: $status, updatedAt: $updatedAt)';
}


}

/// @nodoc
abstract mixin class _$MessageStatusModelCopyWith<$Res> implements $MessageStatusModelCopyWith<$Res> {
  factory _$MessageStatusModelCopyWith(_MessageStatusModel value, $Res Function(_MessageStatusModel) _then) = __$MessageStatusModelCopyWithImpl;
@override @useResult
$Res call({
 String messageId, String userId, String roomId, MessageStatusType status, DateTime updatedAt
});




}
/// @nodoc
class __$MessageStatusModelCopyWithImpl<$Res>
    implements _$MessageStatusModelCopyWith<$Res> {
  __$MessageStatusModelCopyWithImpl(this._self, this._then);

  final _MessageStatusModel _self;
  final $Res Function(_MessageStatusModel) _then;

/// Create a copy of MessageStatusModel
/// with the given fields replaced by the non-null parameter values.
@override @pragma('vm:prefer-inline') $Res call({Object? messageId = null,Object? userId = null,Object? roomId = null,Object? status = null,Object? updatedAt = null,}) {
  return _then(_MessageStatusModel(
messageId: null == messageId ? _self.messageId : messageId // ignore: cast_nullable_to_non_nullable
as String,userId: null == userId ? _self.userId : userId // ignore: cast_nullable_to_non_nullable
as String,roomId: null == roomId ? _self.roomId : roomId // ignore: cast_nullable_to_non_nullable
as String,status: null == status ? _self.status : status // ignore: cast_nullable_to_non_nullable
as MessageStatusType,updatedAt: null == updatedAt ? _self.updatedAt : updatedAt // ignore: cast_nullable_to_non_nullable
as DateTime,
  ));
}


}

// dart format on
