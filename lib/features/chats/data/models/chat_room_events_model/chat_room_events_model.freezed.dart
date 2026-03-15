// GENERATED CODE - DO NOT MODIFY BY HAND
// coverage:ignore-file
// ignore_for_file: type=lint
// ignore_for_file: unused_element, deprecated_member_use, deprecated_member_use_from_same_package, use_function_type_syntax_for_parameters, unnecessary_const, avoid_init_to_null, invalid_override_different_default_values_named, prefer_expression_function_bodies, annotate_overrides, invalid_annotation_target, unnecessary_question_mark

part of 'chat_room_events_model.dart';

// **************************************************************************
// FreezedGenerator
// **************************************************************************

// dart format off
T _$identity<T>(T value) => value;

/// @nodoc
mixin _$ChatRoomEventModel {

 String get id; String get roomId; String? get actorId; RoomEventType get eventType; String? get targetUserId; String? get oldValue; String? get newValue; Map<String, dynamic>? get metadata; DateTime get createdAt;
/// Create a copy of ChatRoomEventModel
/// with the given fields replaced by the non-null parameter values.
@JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
$ChatRoomEventModelCopyWith<ChatRoomEventModel> get copyWith => _$ChatRoomEventModelCopyWithImpl<ChatRoomEventModel>(this as ChatRoomEventModel, _$identity);

  /// Serializes this ChatRoomEventModel to a JSON map.
  Map<String, dynamic> toJson();


@override
bool operator ==(Object other) {
  return identical(this, other) || (other.runtimeType == runtimeType&&other is ChatRoomEventModel&&(identical(other.id, id) || other.id == id)&&(identical(other.roomId, roomId) || other.roomId == roomId)&&(identical(other.actorId, actorId) || other.actorId == actorId)&&(identical(other.eventType, eventType) || other.eventType == eventType)&&(identical(other.targetUserId, targetUserId) || other.targetUserId == targetUserId)&&(identical(other.oldValue, oldValue) || other.oldValue == oldValue)&&(identical(other.newValue, newValue) || other.newValue == newValue)&&const DeepCollectionEquality().equals(other.metadata, metadata)&&(identical(other.createdAt, createdAt) || other.createdAt == createdAt));
}

@JsonKey(includeFromJson: false, includeToJson: false)
@override
int get hashCode => Object.hash(runtimeType,id,roomId,actorId,eventType,targetUserId,oldValue,newValue,const DeepCollectionEquality().hash(metadata),createdAt);

@override
String toString() {
  return 'ChatRoomEventModel(id: $id, roomId: $roomId, actorId: $actorId, eventType: $eventType, targetUserId: $targetUserId, oldValue: $oldValue, newValue: $newValue, metadata: $metadata, createdAt: $createdAt)';
}


}

/// @nodoc
abstract mixin class $ChatRoomEventModelCopyWith<$Res>  {
  factory $ChatRoomEventModelCopyWith(ChatRoomEventModel value, $Res Function(ChatRoomEventModel) _then) = _$ChatRoomEventModelCopyWithImpl;
@useResult
$Res call({
 String id, String roomId, String? actorId, RoomEventType eventType, String? targetUserId, String? oldValue, String? newValue, Map<String, dynamic>? metadata, DateTime createdAt
});




}
/// @nodoc
class _$ChatRoomEventModelCopyWithImpl<$Res>
    implements $ChatRoomEventModelCopyWith<$Res> {
  _$ChatRoomEventModelCopyWithImpl(this._self, this._then);

  final ChatRoomEventModel _self;
  final $Res Function(ChatRoomEventModel) _then;

/// Create a copy of ChatRoomEventModel
/// with the given fields replaced by the non-null parameter values.
@pragma('vm:prefer-inline') @override $Res call({Object? id = null,Object? roomId = null,Object? actorId = freezed,Object? eventType = null,Object? targetUserId = freezed,Object? oldValue = freezed,Object? newValue = freezed,Object? metadata = freezed,Object? createdAt = null,}) {
  return _then(_self.copyWith(
id: null == id ? _self.id : id // ignore: cast_nullable_to_non_nullable
as String,roomId: null == roomId ? _self.roomId : roomId // ignore: cast_nullable_to_non_nullable
as String,actorId: freezed == actorId ? _self.actorId : actorId // ignore: cast_nullable_to_non_nullable
as String?,eventType: null == eventType ? _self.eventType : eventType // ignore: cast_nullable_to_non_nullable
as RoomEventType,targetUserId: freezed == targetUserId ? _self.targetUserId : targetUserId // ignore: cast_nullable_to_non_nullable
as String?,oldValue: freezed == oldValue ? _self.oldValue : oldValue // ignore: cast_nullable_to_non_nullable
as String?,newValue: freezed == newValue ? _self.newValue : newValue // ignore: cast_nullable_to_non_nullable
as String?,metadata: freezed == metadata ? _self.metadata : metadata // ignore: cast_nullable_to_non_nullable
as Map<String, dynamic>?,createdAt: null == createdAt ? _self.createdAt : createdAt // ignore: cast_nullable_to_non_nullable
as DateTime,
  ));
}

}


/// Adds pattern-matching-related methods to [ChatRoomEventModel].
extension ChatRoomEventModelPatterns on ChatRoomEventModel {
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

@optionalTypeArgs TResult maybeMap<TResult extends Object?>(TResult Function( _ChatRoomEventModel value)?  $default,{required TResult orElse(),}){
final _that = this;
switch (_that) {
case _ChatRoomEventModel() when $default != null:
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

@optionalTypeArgs TResult map<TResult extends Object?>(TResult Function( _ChatRoomEventModel value)  $default,){
final _that = this;
switch (_that) {
case _ChatRoomEventModel():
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

@optionalTypeArgs TResult? mapOrNull<TResult extends Object?>(TResult? Function( _ChatRoomEventModel value)?  $default,){
final _that = this;
switch (_that) {
case _ChatRoomEventModel() when $default != null:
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

@optionalTypeArgs TResult maybeWhen<TResult extends Object?>(TResult Function( String id,  String roomId,  String? actorId,  RoomEventType eventType,  String? targetUserId,  String? oldValue,  String? newValue,  Map<String, dynamic>? metadata,  DateTime createdAt)?  $default,{required TResult orElse(),}) {final _that = this;
switch (_that) {
case _ChatRoomEventModel() when $default != null:
return $default(_that.id,_that.roomId,_that.actorId,_that.eventType,_that.targetUserId,_that.oldValue,_that.newValue,_that.metadata,_that.createdAt);case _:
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

@optionalTypeArgs TResult when<TResult extends Object?>(TResult Function( String id,  String roomId,  String? actorId,  RoomEventType eventType,  String? targetUserId,  String? oldValue,  String? newValue,  Map<String, dynamic>? metadata,  DateTime createdAt)  $default,) {final _that = this;
switch (_that) {
case _ChatRoomEventModel():
return $default(_that.id,_that.roomId,_that.actorId,_that.eventType,_that.targetUserId,_that.oldValue,_that.newValue,_that.metadata,_that.createdAt);}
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

@optionalTypeArgs TResult? whenOrNull<TResult extends Object?>(TResult? Function( String id,  String roomId,  String? actorId,  RoomEventType eventType,  String? targetUserId,  String? oldValue,  String? newValue,  Map<String, dynamic>? metadata,  DateTime createdAt)?  $default,) {final _that = this;
switch (_that) {
case _ChatRoomEventModel() when $default != null:
return $default(_that.id,_that.roomId,_that.actorId,_that.eventType,_that.targetUserId,_that.oldValue,_that.newValue,_that.metadata,_that.createdAt);case _:
  return null;

}
}

}

/// @nodoc
@JsonSerializable()

class _ChatRoomEventModel implements ChatRoomEventModel {
  const _ChatRoomEventModel({required this.id, required this.roomId, this.actorId, required this.eventType, this.targetUserId, this.oldValue, this.newValue, final  Map<String, dynamic>? metadata, required this.createdAt}): _metadata = metadata;
  factory _ChatRoomEventModel.fromJson(Map<String, dynamic> json) => _$ChatRoomEventModelFromJson(json);

@override final  String id;
@override final  String roomId;
@override final  String? actorId;
@override final  RoomEventType eventType;
@override final  String? targetUserId;
@override final  String? oldValue;
@override final  String? newValue;
 final  Map<String, dynamic>? _metadata;
@override Map<String, dynamic>? get metadata {
  final value = _metadata;
  if (value == null) return null;
  if (_metadata is EqualUnmodifiableMapView) return _metadata;
  // ignore: implicit_dynamic_type
  return EqualUnmodifiableMapView(value);
}

@override final  DateTime createdAt;

/// Create a copy of ChatRoomEventModel
/// with the given fields replaced by the non-null parameter values.
@override @JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
_$ChatRoomEventModelCopyWith<_ChatRoomEventModel> get copyWith => __$ChatRoomEventModelCopyWithImpl<_ChatRoomEventModel>(this, _$identity);

@override
Map<String, dynamic> toJson() {
  return _$ChatRoomEventModelToJson(this, );
}

@override
bool operator ==(Object other) {
  return identical(this, other) || (other.runtimeType == runtimeType&&other is _ChatRoomEventModel&&(identical(other.id, id) || other.id == id)&&(identical(other.roomId, roomId) || other.roomId == roomId)&&(identical(other.actorId, actorId) || other.actorId == actorId)&&(identical(other.eventType, eventType) || other.eventType == eventType)&&(identical(other.targetUserId, targetUserId) || other.targetUserId == targetUserId)&&(identical(other.oldValue, oldValue) || other.oldValue == oldValue)&&(identical(other.newValue, newValue) || other.newValue == newValue)&&const DeepCollectionEquality().equals(other._metadata, _metadata)&&(identical(other.createdAt, createdAt) || other.createdAt == createdAt));
}

@JsonKey(includeFromJson: false, includeToJson: false)
@override
int get hashCode => Object.hash(runtimeType,id,roomId,actorId,eventType,targetUserId,oldValue,newValue,const DeepCollectionEquality().hash(_metadata),createdAt);

@override
String toString() {
  return 'ChatRoomEventModel(id: $id, roomId: $roomId, actorId: $actorId, eventType: $eventType, targetUserId: $targetUserId, oldValue: $oldValue, newValue: $newValue, metadata: $metadata, createdAt: $createdAt)';
}


}

/// @nodoc
abstract mixin class _$ChatRoomEventModelCopyWith<$Res> implements $ChatRoomEventModelCopyWith<$Res> {
  factory _$ChatRoomEventModelCopyWith(_ChatRoomEventModel value, $Res Function(_ChatRoomEventModel) _then) = __$ChatRoomEventModelCopyWithImpl;
@override @useResult
$Res call({
 String id, String roomId, String? actorId, RoomEventType eventType, String? targetUserId, String? oldValue, String? newValue, Map<String, dynamic>? metadata, DateTime createdAt
});




}
/// @nodoc
class __$ChatRoomEventModelCopyWithImpl<$Res>
    implements _$ChatRoomEventModelCopyWith<$Res> {
  __$ChatRoomEventModelCopyWithImpl(this._self, this._then);

  final _ChatRoomEventModel _self;
  final $Res Function(_ChatRoomEventModel) _then;

/// Create a copy of ChatRoomEventModel
/// with the given fields replaced by the non-null parameter values.
@override @pragma('vm:prefer-inline') $Res call({Object? id = null,Object? roomId = null,Object? actorId = freezed,Object? eventType = null,Object? targetUserId = freezed,Object? oldValue = freezed,Object? newValue = freezed,Object? metadata = freezed,Object? createdAt = null,}) {
  return _then(_ChatRoomEventModel(
id: null == id ? _self.id : id // ignore: cast_nullable_to_non_nullable
as String,roomId: null == roomId ? _self.roomId : roomId // ignore: cast_nullable_to_non_nullable
as String,actorId: freezed == actorId ? _self.actorId : actorId // ignore: cast_nullable_to_non_nullable
as String?,eventType: null == eventType ? _self.eventType : eventType // ignore: cast_nullable_to_non_nullable
as RoomEventType,targetUserId: freezed == targetUserId ? _self.targetUserId : targetUserId // ignore: cast_nullable_to_non_nullable
as String?,oldValue: freezed == oldValue ? _self.oldValue : oldValue // ignore: cast_nullable_to_non_nullable
as String?,newValue: freezed == newValue ? _self.newValue : newValue // ignore: cast_nullable_to_non_nullable
as String?,metadata: freezed == metadata ? _self._metadata : metadata // ignore: cast_nullable_to_non_nullable
as Map<String, dynamic>?,createdAt: null == createdAt ? _self.createdAt : createdAt // ignore: cast_nullable_to_non_nullable
as DateTime,
  ));
}


}

// dart format on
