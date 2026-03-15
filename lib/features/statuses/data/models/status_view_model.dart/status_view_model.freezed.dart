// GENERATED CODE - DO NOT MODIFY BY HAND
// coverage:ignore-file
// ignore_for_file: type=lint
// ignore_for_file: unused_element, deprecated_member_use, deprecated_member_use_from_same_package, use_function_type_syntax_for_parameters, unnecessary_const, avoid_init_to_null, invalid_override_different_default_values_named, prefer_expression_function_bodies, annotate_overrides, invalid_annotation_target, unnecessary_question_mark

part of 'status_view_model.dart';

// **************************************************************************
// FreezedGenerator
// **************************************************************************

// dart format off
T _$identity<T>(T value) => value;

/// @nodoc
mixin _$StatusViewModel {

 String get statusId; String get viewerId; DateTime get viewedAt;// Resolved by the view — flat columns, no nested object
 String? get contactName; String? get profileImage;
/// Create a copy of StatusViewModel
/// with the given fields replaced by the non-null parameter values.
@JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
$StatusViewModelCopyWith<StatusViewModel> get copyWith => _$StatusViewModelCopyWithImpl<StatusViewModel>(this as StatusViewModel, _$identity);

  /// Serializes this StatusViewModel to a JSON map.
  Map<String, dynamic> toJson();


@override
bool operator ==(Object other) {
  return identical(this, other) || (other.runtimeType == runtimeType&&other is StatusViewModel&&(identical(other.statusId, statusId) || other.statusId == statusId)&&(identical(other.viewerId, viewerId) || other.viewerId == viewerId)&&(identical(other.viewedAt, viewedAt) || other.viewedAt == viewedAt)&&(identical(other.contactName, contactName) || other.contactName == contactName)&&(identical(other.profileImage, profileImage) || other.profileImage == profileImage));
}

@JsonKey(includeFromJson: false, includeToJson: false)
@override
int get hashCode => Object.hash(runtimeType,statusId,viewerId,viewedAt,contactName,profileImage);

@override
String toString() {
  return 'StatusViewModel(statusId: $statusId, viewerId: $viewerId, viewedAt: $viewedAt, contactName: $contactName, profileImage: $profileImage)';
}


}

/// @nodoc
abstract mixin class $StatusViewModelCopyWith<$Res>  {
  factory $StatusViewModelCopyWith(StatusViewModel value, $Res Function(StatusViewModel) _then) = _$StatusViewModelCopyWithImpl;
@useResult
$Res call({
 String statusId, String viewerId, DateTime viewedAt, String? contactName, String? profileImage
});




}
/// @nodoc
class _$StatusViewModelCopyWithImpl<$Res>
    implements $StatusViewModelCopyWith<$Res> {
  _$StatusViewModelCopyWithImpl(this._self, this._then);

  final StatusViewModel _self;
  final $Res Function(StatusViewModel) _then;

/// Create a copy of StatusViewModel
/// with the given fields replaced by the non-null parameter values.
@pragma('vm:prefer-inline') @override $Res call({Object? statusId = null,Object? viewerId = null,Object? viewedAt = null,Object? contactName = freezed,Object? profileImage = freezed,}) {
  return _then(_self.copyWith(
statusId: null == statusId ? _self.statusId : statusId // ignore: cast_nullable_to_non_nullable
as String,viewerId: null == viewerId ? _self.viewerId : viewerId // ignore: cast_nullable_to_non_nullable
as String,viewedAt: null == viewedAt ? _self.viewedAt : viewedAt // ignore: cast_nullable_to_non_nullable
as DateTime,contactName: freezed == contactName ? _self.contactName : contactName // ignore: cast_nullable_to_non_nullable
as String?,profileImage: freezed == profileImage ? _self.profileImage : profileImage // ignore: cast_nullable_to_non_nullable
as String?,
  ));
}

}


/// Adds pattern-matching-related methods to [StatusViewModel].
extension StatusViewModelPatterns on StatusViewModel {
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

@optionalTypeArgs TResult maybeMap<TResult extends Object?>(TResult Function( _StatusViewModel value)?  $default,{required TResult orElse(),}){
final _that = this;
switch (_that) {
case _StatusViewModel() when $default != null:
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

@optionalTypeArgs TResult map<TResult extends Object?>(TResult Function( _StatusViewModel value)  $default,){
final _that = this;
switch (_that) {
case _StatusViewModel():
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

@optionalTypeArgs TResult? mapOrNull<TResult extends Object?>(TResult? Function( _StatusViewModel value)?  $default,){
final _that = this;
switch (_that) {
case _StatusViewModel() when $default != null:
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

@optionalTypeArgs TResult maybeWhen<TResult extends Object?>(TResult Function( String statusId,  String viewerId,  DateTime viewedAt,  String? contactName,  String? profileImage)?  $default,{required TResult orElse(),}) {final _that = this;
switch (_that) {
case _StatusViewModel() when $default != null:
return $default(_that.statusId,_that.viewerId,_that.viewedAt,_that.contactName,_that.profileImage);case _:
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

@optionalTypeArgs TResult when<TResult extends Object?>(TResult Function( String statusId,  String viewerId,  DateTime viewedAt,  String? contactName,  String? profileImage)  $default,) {final _that = this;
switch (_that) {
case _StatusViewModel():
return $default(_that.statusId,_that.viewerId,_that.viewedAt,_that.contactName,_that.profileImage);}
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

@optionalTypeArgs TResult? whenOrNull<TResult extends Object?>(TResult? Function( String statusId,  String viewerId,  DateTime viewedAt,  String? contactName,  String? profileImage)?  $default,) {final _that = this;
switch (_that) {
case _StatusViewModel() when $default != null:
return $default(_that.statusId,_that.viewerId,_that.viewedAt,_that.contactName,_that.profileImage);case _:
  return null;

}
}

}

/// @nodoc
@JsonSerializable()

class _StatusViewModel implements StatusViewModel {
  const _StatusViewModel({required this.statusId, required this.viewerId, required this.viewedAt, this.contactName, this.profileImage});
  factory _StatusViewModel.fromJson(Map<String, dynamic> json) => _$StatusViewModelFromJson(json);

@override final  String statusId;
@override final  String viewerId;
@override final  DateTime viewedAt;
// Resolved by the view — flat columns, no nested object
@override final  String? contactName;
@override final  String? profileImage;

/// Create a copy of StatusViewModel
/// with the given fields replaced by the non-null parameter values.
@override @JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
_$StatusViewModelCopyWith<_StatusViewModel> get copyWith => __$StatusViewModelCopyWithImpl<_StatusViewModel>(this, _$identity);

@override
Map<String, dynamic> toJson() {
  return _$StatusViewModelToJson(this, );
}

@override
bool operator ==(Object other) {
  return identical(this, other) || (other.runtimeType == runtimeType&&other is _StatusViewModel&&(identical(other.statusId, statusId) || other.statusId == statusId)&&(identical(other.viewerId, viewerId) || other.viewerId == viewerId)&&(identical(other.viewedAt, viewedAt) || other.viewedAt == viewedAt)&&(identical(other.contactName, contactName) || other.contactName == contactName)&&(identical(other.profileImage, profileImage) || other.profileImage == profileImage));
}

@JsonKey(includeFromJson: false, includeToJson: false)
@override
int get hashCode => Object.hash(runtimeType,statusId,viewerId,viewedAt,contactName,profileImage);

@override
String toString() {
  return 'StatusViewModel(statusId: $statusId, viewerId: $viewerId, viewedAt: $viewedAt, contactName: $contactName, profileImage: $profileImage)';
}


}

/// @nodoc
abstract mixin class _$StatusViewModelCopyWith<$Res> implements $StatusViewModelCopyWith<$Res> {
  factory _$StatusViewModelCopyWith(_StatusViewModel value, $Res Function(_StatusViewModel) _then) = __$StatusViewModelCopyWithImpl;
@override @useResult
$Res call({
 String statusId, String viewerId, DateTime viewedAt, String? contactName, String? profileImage
});




}
/// @nodoc
class __$StatusViewModelCopyWithImpl<$Res>
    implements _$StatusViewModelCopyWith<$Res> {
  __$StatusViewModelCopyWithImpl(this._self, this._then);

  final _StatusViewModel _self;
  final $Res Function(_StatusViewModel) _then;

/// Create a copy of StatusViewModel
/// with the given fields replaced by the non-null parameter values.
@override @pragma('vm:prefer-inline') $Res call({Object? statusId = null,Object? viewerId = null,Object? viewedAt = null,Object? contactName = freezed,Object? profileImage = freezed,}) {
  return _then(_StatusViewModel(
statusId: null == statusId ? _self.statusId : statusId // ignore: cast_nullable_to_non_nullable
as String,viewerId: null == viewerId ? _self.viewerId : viewerId // ignore: cast_nullable_to_non_nullable
as String,viewedAt: null == viewedAt ? _self.viewedAt : viewedAt // ignore: cast_nullable_to_non_nullable
as DateTime,contactName: freezed == contactName ? _self.contactName : contactName // ignore: cast_nullable_to_non_nullable
as String?,profileImage: freezed == profileImage ? _self.profileImage : profileImage // ignore: cast_nullable_to_non_nullable
as String?,
  ));
}


}

// dart format on
