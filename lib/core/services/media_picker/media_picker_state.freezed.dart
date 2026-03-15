// GENERATED CODE - DO NOT MODIFY BY HAND
// coverage:ignore-file
// ignore_for_file: type=lint
// ignore_for_file: unused_element, deprecated_member_use, deprecated_member_use_from_same_package, use_function_type_syntax_for_parameters, unnecessary_const, avoid_init_to_null, invalid_override_different_default_values_named, prefer_expression_function_bodies, annotate_overrides, invalid_annotation_target, unnecessary_question_mark

part of 'media_picker_state.dart';

// **************************************************************************
// FreezedGenerator
// **************************************************************************

// dart format off
T _$identity<T>(T value) => value;
/// @nodoc
mixin _$MediaPickerState {

 bool get isLoading; List<File> get pickedFiles; String? get error;
/// Create a copy of MediaPickerState
/// with the given fields replaced by the non-null parameter values.
@JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
$MediaPickerStateCopyWith<MediaPickerState> get copyWith => _$MediaPickerStateCopyWithImpl<MediaPickerState>(this as MediaPickerState, _$identity);



@override
bool operator ==(Object other) {
  return identical(this, other) || (other.runtimeType == runtimeType&&other is MediaPickerState&&(identical(other.isLoading, isLoading) || other.isLoading == isLoading)&&const DeepCollectionEquality().equals(other.pickedFiles, pickedFiles)&&(identical(other.error, error) || other.error == error));
}


@override
int get hashCode => Object.hash(runtimeType,isLoading,const DeepCollectionEquality().hash(pickedFiles),error);

@override
String toString() {
  return 'MediaPickerState(isLoading: $isLoading, pickedFiles: $pickedFiles, error: $error)';
}


}

/// @nodoc
abstract mixin class $MediaPickerStateCopyWith<$Res>  {
  factory $MediaPickerStateCopyWith(MediaPickerState value, $Res Function(MediaPickerState) _then) = _$MediaPickerStateCopyWithImpl;
@useResult
$Res call({
 bool isLoading, List<File> pickedFiles, String? error
});




}
/// @nodoc
class _$MediaPickerStateCopyWithImpl<$Res>
    implements $MediaPickerStateCopyWith<$Res> {
  _$MediaPickerStateCopyWithImpl(this._self, this._then);

  final MediaPickerState _self;
  final $Res Function(MediaPickerState) _then;

/// Create a copy of MediaPickerState
/// with the given fields replaced by the non-null parameter values.
@pragma('vm:prefer-inline') @override $Res call({Object? isLoading = null,Object? pickedFiles = null,Object? error = freezed,}) {
  return _then(_self.copyWith(
isLoading: null == isLoading ? _self.isLoading : isLoading // ignore: cast_nullable_to_non_nullable
as bool,pickedFiles: null == pickedFiles ? _self.pickedFiles : pickedFiles // ignore: cast_nullable_to_non_nullable
as List<File>,error: freezed == error ? _self.error : error // ignore: cast_nullable_to_non_nullable
as String?,
  ));
}

}


/// Adds pattern-matching-related methods to [MediaPickerState].
extension MediaPickerStatePatterns on MediaPickerState {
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

@optionalTypeArgs TResult maybeMap<TResult extends Object?>(TResult Function( _MediaPickerState value)?  $default,{required TResult orElse(),}){
final _that = this;
switch (_that) {
case _MediaPickerState() when $default != null:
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

@optionalTypeArgs TResult map<TResult extends Object?>(TResult Function( _MediaPickerState value)  $default,){
final _that = this;
switch (_that) {
case _MediaPickerState():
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

@optionalTypeArgs TResult? mapOrNull<TResult extends Object?>(TResult? Function( _MediaPickerState value)?  $default,){
final _that = this;
switch (_that) {
case _MediaPickerState() when $default != null:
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

@optionalTypeArgs TResult maybeWhen<TResult extends Object?>(TResult Function( bool isLoading,  List<File> pickedFiles,  String? error)?  $default,{required TResult orElse(),}) {final _that = this;
switch (_that) {
case _MediaPickerState() when $default != null:
return $default(_that.isLoading,_that.pickedFiles,_that.error);case _:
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

@optionalTypeArgs TResult when<TResult extends Object?>(TResult Function( bool isLoading,  List<File> pickedFiles,  String? error)  $default,) {final _that = this;
switch (_that) {
case _MediaPickerState():
return $default(_that.isLoading,_that.pickedFiles,_that.error);}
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

@optionalTypeArgs TResult? whenOrNull<TResult extends Object?>(TResult? Function( bool isLoading,  List<File> pickedFiles,  String? error)?  $default,) {final _that = this;
switch (_that) {
case _MediaPickerState() when $default != null:
return $default(_that.isLoading,_that.pickedFiles,_that.error);case _:
  return null;

}
}

}

/// @nodoc


class _MediaPickerState implements MediaPickerState {
  const _MediaPickerState({this.isLoading = false, final  List<File> pickedFiles = const [], this.error}): _pickedFiles = pickedFiles;
  

@override@JsonKey() final  bool isLoading;
 final  List<File> _pickedFiles;
@override@JsonKey() List<File> get pickedFiles {
  if (_pickedFiles is EqualUnmodifiableListView) return _pickedFiles;
  // ignore: implicit_dynamic_type
  return EqualUnmodifiableListView(_pickedFiles);
}

@override final  String? error;

/// Create a copy of MediaPickerState
/// with the given fields replaced by the non-null parameter values.
@override @JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
_$MediaPickerStateCopyWith<_MediaPickerState> get copyWith => __$MediaPickerStateCopyWithImpl<_MediaPickerState>(this, _$identity);



@override
bool operator ==(Object other) {
  return identical(this, other) || (other.runtimeType == runtimeType&&other is _MediaPickerState&&(identical(other.isLoading, isLoading) || other.isLoading == isLoading)&&const DeepCollectionEquality().equals(other._pickedFiles, _pickedFiles)&&(identical(other.error, error) || other.error == error));
}


@override
int get hashCode => Object.hash(runtimeType,isLoading,const DeepCollectionEquality().hash(_pickedFiles),error);

@override
String toString() {
  return 'MediaPickerState(isLoading: $isLoading, pickedFiles: $pickedFiles, error: $error)';
}


}

/// @nodoc
abstract mixin class _$MediaPickerStateCopyWith<$Res> implements $MediaPickerStateCopyWith<$Res> {
  factory _$MediaPickerStateCopyWith(_MediaPickerState value, $Res Function(_MediaPickerState) _then) = __$MediaPickerStateCopyWithImpl;
@override @useResult
$Res call({
 bool isLoading, List<File> pickedFiles, String? error
});




}
/// @nodoc
class __$MediaPickerStateCopyWithImpl<$Res>
    implements _$MediaPickerStateCopyWith<$Res> {
  __$MediaPickerStateCopyWithImpl(this._self, this._then);

  final _MediaPickerState _self;
  final $Res Function(_MediaPickerState) _then;

/// Create a copy of MediaPickerState
/// with the given fields replaced by the non-null parameter values.
@override @pragma('vm:prefer-inline') $Res call({Object? isLoading = null,Object? pickedFiles = null,Object? error = freezed,}) {
  return _then(_MediaPickerState(
isLoading: null == isLoading ? _self.isLoading : isLoading // ignore: cast_nullable_to_non_nullable
as bool,pickedFiles: null == pickedFiles ? _self._pickedFiles : pickedFiles // ignore: cast_nullable_to_non_nullable
as List<File>,error: freezed == error ? _self.error : error // ignore: cast_nullable_to_non_nullable
as String?,
  ));
}


}

// dart format on
