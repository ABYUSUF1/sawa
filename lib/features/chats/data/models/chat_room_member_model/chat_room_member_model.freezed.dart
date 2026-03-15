// GENERATED CODE - DO NOT MODIFY BY HAND
// coverage:ignore-file
// ignore_for_file: type=lint
// ignore_for_file: unused_element, deprecated_member_use, deprecated_member_use_from_same_package, use_function_type_syntax_for_parameters, unnecessary_const, avoid_init_to_null, invalid_override_different_default_values_named, prefer_expression_function_bodies, annotate_overrides, invalid_annotation_target, unnecessary_question_mark

part of 'chat_room_member_model.dart';

// **************************************************************************
// FreezedGenerator
// **************************************************************************

// dart format off
T _$identity<T>(T value) => value;

/// @nodoc
mixin _$ChatRoomMemberModel {

 String get roomId; String get userId; bool get isAdmin; DateTime get joinedAt; DateTime? get leftAt;
/// Create a copy of ChatRoomMemberModel
/// with the given fields replaced by the non-null parameter values.
@JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
$ChatRoomMemberModelCopyWith<ChatRoomMemberModel> get copyWith => _$ChatRoomMemberModelCopyWithImpl<ChatRoomMemberModel>(this as ChatRoomMemberModel, _$identity);

  /// Serializes this ChatRoomMemberModel to a JSON map.
  Map<String, dynamic> toJson();


@override
bool operator ==(Object other) {
  return identical(this, other) || (other.runtimeType == runtimeType&&other is ChatRoomMemberModel&&(identical(other.roomId, roomId) || other.roomId == roomId)&&(identical(other.userId, userId) || other.userId == userId)&&(identical(other.isAdmin, isAdmin) || other.isAdmin == isAdmin)&&(identical(other.joinedAt, joinedAt) || other.joinedAt == joinedAt)&&(identical(other.leftAt, leftAt) || other.leftAt == leftAt));
}

@JsonKey(includeFromJson: false, includeToJson: false)
@override
int get hashCode => Object.hash(runtimeType,roomId,userId,isAdmin,joinedAt,leftAt);

@override
String toString() {
  return 'ChatRoomMemberModel(roomId: $roomId, userId: $userId, isAdmin: $isAdmin, joinedAt: $joinedAt, leftAt: $leftAt)';
}


}

/// @nodoc
abstract mixin class $ChatRoomMemberModelCopyWith<$Res>  {
  factory $ChatRoomMemberModelCopyWith(ChatRoomMemberModel value, $Res Function(ChatRoomMemberModel) _then) = _$ChatRoomMemberModelCopyWithImpl;
@useResult
$Res call({
 String roomId, String userId, bool isAdmin, DateTime joinedAt, DateTime? leftAt
});




}
/// @nodoc
class _$ChatRoomMemberModelCopyWithImpl<$Res>
    implements $ChatRoomMemberModelCopyWith<$Res> {
  _$ChatRoomMemberModelCopyWithImpl(this._self, this._then);

  final ChatRoomMemberModel _self;
  final $Res Function(ChatRoomMemberModel) _then;

/// Create a copy of ChatRoomMemberModel
/// with the given fields replaced by the non-null parameter values.
@pragma('vm:prefer-inline') @override $Res call({Object? roomId = null,Object? userId = null,Object? isAdmin = null,Object? joinedAt = null,Object? leftAt = freezed,}) {
  return _then(_self.copyWith(
roomId: null == roomId ? _self.roomId : roomId // ignore: cast_nullable_to_non_nullable
as String,userId: null == userId ? _self.userId : userId // ignore: cast_nullable_to_non_nullable
as String,isAdmin: null == isAdmin ? _self.isAdmin : isAdmin // ignore: cast_nullable_to_non_nullable
as bool,joinedAt: null == joinedAt ? _self.joinedAt : joinedAt // ignore: cast_nullable_to_non_nullable
as DateTime,leftAt: freezed == leftAt ? _self.leftAt : leftAt // ignore: cast_nullable_to_non_nullable
as DateTime?,
  ));
}

}


/// Adds pattern-matching-related methods to [ChatRoomMemberModel].
extension ChatRoomMemberModelPatterns on ChatRoomMemberModel {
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

@optionalTypeArgs TResult maybeMap<TResult extends Object?>(TResult Function( _ChatRoomMemberModel value)?  $default,{required TResult orElse(),}){
final _that = this;
switch (_that) {
case _ChatRoomMemberModel() when $default != null:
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

@optionalTypeArgs TResult map<TResult extends Object?>(TResult Function( _ChatRoomMemberModel value)  $default,){
final _that = this;
switch (_that) {
case _ChatRoomMemberModel():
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

@optionalTypeArgs TResult? mapOrNull<TResult extends Object?>(TResult? Function( _ChatRoomMemberModel value)?  $default,){
final _that = this;
switch (_that) {
case _ChatRoomMemberModel() when $default != null:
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

@optionalTypeArgs TResult maybeWhen<TResult extends Object?>(TResult Function( String roomId,  String userId,  bool isAdmin,  DateTime joinedAt,  DateTime? leftAt)?  $default,{required TResult orElse(),}) {final _that = this;
switch (_that) {
case _ChatRoomMemberModel() when $default != null:
return $default(_that.roomId,_that.userId,_that.isAdmin,_that.joinedAt,_that.leftAt);case _:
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

@optionalTypeArgs TResult when<TResult extends Object?>(TResult Function( String roomId,  String userId,  bool isAdmin,  DateTime joinedAt,  DateTime? leftAt)  $default,) {final _that = this;
switch (_that) {
case _ChatRoomMemberModel():
return $default(_that.roomId,_that.userId,_that.isAdmin,_that.joinedAt,_that.leftAt);}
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

@optionalTypeArgs TResult? whenOrNull<TResult extends Object?>(TResult? Function( String roomId,  String userId,  bool isAdmin,  DateTime joinedAt,  DateTime? leftAt)?  $default,) {final _that = this;
switch (_that) {
case _ChatRoomMemberModel() when $default != null:
return $default(_that.roomId,_that.userId,_that.isAdmin,_that.joinedAt,_that.leftAt);case _:
  return null;

}
}

}

/// @nodoc
@JsonSerializable()

class _ChatRoomMemberModel implements ChatRoomMemberModel {
  const _ChatRoomMemberModel({required this.roomId, required this.userId, this.isAdmin = false, required this.joinedAt, this.leftAt});
  factory _ChatRoomMemberModel.fromJson(Map<String, dynamic> json) => _$ChatRoomMemberModelFromJson(json);

@override final  String roomId;
@override final  String userId;
@override@JsonKey() final  bool isAdmin;
@override final  DateTime joinedAt;
@override final  DateTime? leftAt;

/// Create a copy of ChatRoomMemberModel
/// with the given fields replaced by the non-null parameter values.
@override @JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
_$ChatRoomMemberModelCopyWith<_ChatRoomMemberModel> get copyWith => __$ChatRoomMemberModelCopyWithImpl<_ChatRoomMemberModel>(this, _$identity);

@override
Map<String, dynamic> toJson() {
  return _$ChatRoomMemberModelToJson(this, );
}

@override
bool operator ==(Object other) {
  return identical(this, other) || (other.runtimeType == runtimeType&&other is _ChatRoomMemberModel&&(identical(other.roomId, roomId) || other.roomId == roomId)&&(identical(other.userId, userId) || other.userId == userId)&&(identical(other.isAdmin, isAdmin) || other.isAdmin == isAdmin)&&(identical(other.joinedAt, joinedAt) || other.joinedAt == joinedAt)&&(identical(other.leftAt, leftAt) || other.leftAt == leftAt));
}

@JsonKey(includeFromJson: false, includeToJson: false)
@override
int get hashCode => Object.hash(runtimeType,roomId,userId,isAdmin,joinedAt,leftAt);

@override
String toString() {
  return 'ChatRoomMemberModel(roomId: $roomId, userId: $userId, isAdmin: $isAdmin, joinedAt: $joinedAt, leftAt: $leftAt)';
}


}

/// @nodoc
abstract mixin class _$ChatRoomMemberModelCopyWith<$Res> implements $ChatRoomMemberModelCopyWith<$Res> {
  factory _$ChatRoomMemberModelCopyWith(_ChatRoomMemberModel value, $Res Function(_ChatRoomMemberModel) _then) = __$ChatRoomMemberModelCopyWithImpl;
@override @useResult
$Res call({
 String roomId, String userId, bool isAdmin, DateTime joinedAt, DateTime? leftAt
});




}
/// @nodoc
class __$ChatRoomMemberModelCopyWithImpl<$Res>
    implements _$ChatRoomMemberModelCopyWith<$Res> {
  __$ChatRoomMemberModelCopyWithImpl(this._self, this._then);

  final _ChatRoomMemberModel _self;
  final $Res Function(_ChatRoomMemberModel) _then;

/// Create a copy of ChatRoomMemberModel
/// with the given fields replaced by the non-null parameter values.
@override @pragma('vm:prefer-inline') $Res call({Object? roomId = null,Object? userId = null,Object? isAdmin = null,Object? joinedAt = null,Object? leftAt = freezed,}) {
  return _then(_ChatRoomMemberModel(
roomId: null == roomId ? _self.roomId : roomId // ignore: cast_nullable_to_non_nullable
as String,userId: null == userId ? _self.userId : userId // ignore: cast_nullable_to_non_nullable
as String,isAdmin: null == isAdmin ? _self.isAdmin : isAdmin // ignore: cast_nullable_to_non_nullable
as bool,joinedAt: null == joinedAt ? _self.joinedAt : joinedAt // ignore: cast_nullable_to_non_nullable
as DateTime,leftAt: freezed == leftAt ? _self.leftAt : leftAt // ignore: cast_nullable_to_non_nullable
as DateTime?,
  ));
}


}

// dart format on
