// GENERATED CODE - DO NOT MODIFY BY HAND
// coverage:ignore-file
// ignore_for_file: type=lint
// ignore_for_file: unused_element, deprecated_member_use, deprecated_member_use_from_same_package, use_function_type_syntax_for_parameters, unnecessary_const, avoid_init_to_null, invalid_override_different_default_values_named, prefer_expression_function_bodies, annotate_overrides, invalid_annotation_target, unnecessary_question_mark

part of 'user_status_group_entity.dart';

// **************************************************************************
// FreezedGenerator
// **************************************************************************

// dart format off
T _$identity<T>(T value) => value;
/// @nodoc
mixin _$UserStatusGroupEntity {

 String get userId; List<StatusEntity> get statuses; String? get contactName; String? get profileImage;
/// Create a copy of UserStatusGroupEntity
/// with the given fields replaced by the non-null parameter values.
@JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
$UserStatusGroupEntityCopyWith<UserStatusGroupEntity> get copyWith => _$UserStatusGroupEntityCopyWithImpl<UserStatusGroupEntity>(this as UserStatusGroupEntity, _$identity);



@override
bool operator ==(Object other) {
  return identical(this, other) || (other.runtimeType == runtimeType&&other is UserStatusGroupEntity&&(identical(other.userId, userId) || other.userId == userId)&&const DeepCollectionEquality().equals(other.statuses, statuses)&&(identical(other.contactName, contactName) || other.contactName == contactName)&&(identical(other.profileImage, profileImage) || other.profileImage == profileImage));
}


@override
int get hashCode => Object.hash(runtimeType,userId,const DeepCollectionEquality().hash(statuses),contactName,profileImage);

@override
String toString() {
  return 'UserStatusGroupEntity(userId: $userId, statuses: $statuses, contactName: $contactName, profileImage: $profileImage)';
}


}

/// @nodoc
abstract mixin class $UserStatusGroupEntityCopyWith<$Res>  {
  factory $UserStatusGroupEntityCopyWith(UserStatusGroupEntity value, $Res Function(UserStatusGroupEntity) _then) = _$UserStatusGroupEntityCopyWithImpl;
@useResult
$Res call({
 String userId, List<StatusEntity> statuses, String? contactName, String? profileImage
});




}
/// @nodoc
class _$UserStatusGroupEntityCopyWithImpl<$Res>
    implements $UserStatusGroupEntityCopyWith<$Res> {
  _$UserStatusGroupEntityCopyWithImpl(this._self, this._then);

  final UserStatusGroupEntity _self;
  final $Res Function(UserStatusGroupEntity) _then;

/// Create a copy of UserStatusGroupEntity
/// with the given fields replaced by the non-null parameter values.
@pragma('vm:prefer-inline') @override $Res call({Object? userId = null,Object? statuses = null,Object? contactName = freezed,Object? profileImage = freezed,}) {
  return _then(_self.copyWith(
userId: null == userId ? _self.userId : userId // ignore: cast_nullable_to_non_nullable
as String,statuses: null == statuses ? _self.statuses : statuses // ignore: cast_nullable_to_non_nullable
as List<StatusEntity>,contactName: freezed == contactName ? _self.contactName : contactName // ignore: cast_nullable_to_non_nullable
as String?,profileImage: freezed == profileImage ? _self.profileImage : profileImage // ignore: cast_nullable_to_non_nullable
as String?,
  ));
}

}


/// Adds pattern-matching-related methods to [UserStatusGroupEntity].
extension UserStatusGroupEntityPatterns on UserStatusGroupEntity {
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

@optionalTypeArgs TResult maybeMap<TResult extends Object?>(TResult Function( _UserStatusGroupEntity value)?  $default,{required TResult orElse(),}){
final _that = this;
switch (_that) {
case _UserStatusGroupEntity() when $default != null:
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

@optionalTypeArgs TResult map<TResult extends Object?>(TResult Function( _UserStatusGroupEntity value)  $default,){
final _that = this;
switch (_that) {
case _UserStatusGroupEntity():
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

@optionalTypeArgs TResult? mapOrNull<TResult extends Object?>(TResult? Function( _UserStatusGroupEntity value)?  $default,){
final _that = this;
switch (_that) {
case _UserStatusGroupEntity() when $default != null:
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

@optionalTypeArgs TResult maybeWhen<TResult extends Object?>(TResult Function( String userId,  List<StatusEntity> statuses,  String? contactName,  String? profileImage)?  $default,{required TResult orElse(),}) {final _that = this;
switch (_that) {
case _UserStatusGroupEntity() when $default != null:
return $default(_that.userId,_that.statuses,_that.contactName,_that.profileImage);case _:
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

@optionalTypeArgs TResult when<TResult extends Object?>(TResult Function( String userId,  List<StatusEntity> statuses,  String? contactName,  String? profileImage)  $default,) {final _that = this;
switch (_that) {
case _UserStatusGroupEntity():
return $default(_that.userId,_that.statuses,_that.contactName,_that.profileImage);}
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

@optionalTypeArgs TResult? whenOrNull<TResult extends Object?>(TResult? Function( String userId,  List<StatusEntity> statuses,  String? contactName,  String? profileImage)?  $default,) {final _that = this;
switch (_that) {
case _UserStatusGroupEntity() when $default != null:
return $default(_that.userId,_that.statuses,_that.contactName,_that.profileImage);case _:
  return null;

}
}

}

/// @nodoc


class _UserStatusGroupEntity extends UserStatusGroupEntity {
  const _UserStatusGroupEntity({required this.userId, required final  List<StatusEntity> statuses, this.contactName, this.profileImage}): _statuses = statuses,super._();
  

@override final  String userId;
 final  List<StatusEntity> _statuses;
@override List<StatusEntity> get statuses {
  if (_statuses is EqualUnmodifiableListView) return _statuses;
  // ignore: implicit_dynamic_type
  return EqualUnmodifiableListView(_statuses);
}

@override final  String? contactName;
@override final  String? profileImage;

/// Create a copy of UserStatusGroupEntity
/// with the given fields replaced by the non-null parameter values.
@override @JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
_$UserStatusGroupEntityCopyWith<_UserStatusGroupEntity> get copyWith => __$UserStatusGroupEntityCopyWithImpl<_UserStatusGroupEntity>(this, _$identity);



@override
bool operator ==(Object other) {
  return identical(this, other) || (other.runtimeType == runtimeType&&other is _UserStatusGroupEntity&&(identical(other.userId, userId) || other.userId == userId)&&const DeepCollectionEquality().equals(other._statuses, _statuses)&&(identical(other.contactName, contactName) || other.contactName == contactName)&&(identical(other.profileImage, profileImage) || other.profileImage == profileImage));
}


@override
int get hashCode => Object.hash(runtimeType,userId,const DeepCollectionEquality().hash(_statuses),contactName,profileImage);

@override
String toString() {
  return 'UserStatusGroupEntity(userId: $userId, statuses: $statuses, contactName: $contactName, profileImage: $profileImage)';
}


}

/// @nodoc
abstract mixin class _$UserStatusGroupEntityCopyWith<$Res> implements $UserStatusGroupEntityCopyWith<$Res> {
  factory _$UserStatusGroupEntityCopyWith(_UserStatusGroupEntity value, $Res Function(_UserStatusGroupEntity) _then) = __$UserStatusGroupEntityCopyWithImpl;
@override @useResult
$Res call({
 String userId, List<StatusEntity> statuses, String? contactName, String? profileImage
});




}
/// @nodoc
class __$UserStatusGroupEntityCopyWithImpl<$Res>
    implements _$UserStatusGroupEntityCopyWith<$Res> {
  __$UserStatusGroupEntityCopyWithImpl(this._self, this._then);

  final _UserStatusGroupEntity _self;
  final $Res Function(_UserStatusGroupEntity) _then;

/// Create a copy of UserStatusGroupEntity
/// with the given fields replaced by the non-null parameter values.
@override @pragma('vm:prefer-inline') $Res call({Object? userId = null,Object? statuses = null,Object? contactName = freezed,Object? profileImage = freezed,}) {
  return _then(_UserStatusGroupEntity(
userId: null == userId ? _self.userId : userId // ignore: cast_nullable_to_non_nullable
as String,statuses: null == statuses ? _self._statuses : statuses // ignore: cast_nullable_to_non_nullable
as List<StatusEntity>,contactName: freezed == contactName ? _self.contactName : contactName // ignore: cast_nullable_to_non_nullable
as String?,profileImage: freezed == profileImage ? _self.profileImage : profileImage // ignore: cast_nullable_to_non_nullable
as String?,
  ));
}


}

// dart format on
