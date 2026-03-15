// GENERATED CODE - DO NOT MODIFY BY HAND
// coverage:ignore-file
// ignore_for_file: type=lint
// ignore_for_file: unused_element, deprecated_member_use, deprecated_member_use_from_same_package, use_function_type_syntax_for_parameters, unnecessary_const, avoid_init_to_null, invalid_override_different_default_values_named, prefer_expression_function_bodies, annotate_overrides, invalid_annotation_target, unnecessary_question_mark

part of 'text_status_state.dart';

// **************************************************************************
// FreezedGenerator
// **************************************************************************

// dart format off
T _$identity<T>(T value) => value;
/// @nodoc
mixin _$TextStatusState {

 Color get backgroundColor; Color? get previewColor; bool get showColorPicker; String get text;
/// Create a copy of TextStatusState
/// with the given fields replaced by the non-null parameter values.
@JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
$TextStatusStateCopyWith<TextStatusState> get copyWith => _$TextStatusStateCopyWithImpl<TextStatusState>(this as TextStatusState, _$identity);



@override
bool operator ==(Object other) {
  return identical(this, other) || (other.runtimeType == runtimeType&&other is TextStatusState&&(identical(other.backgroundColor, backgroundColor) || other.backgroundColor == backgroundColor)&&(identical(other.previewColor, previewColor) || other.previewColor == previewColor)&&(identical(other.showColorPicker, showColorPicker) || other.showColorPicker == showColorPicker)&&(identical(other.text, text) || other.text == text));
}


@override
int get hashCode => Object.hash(runtimeType,backgroundColor,previewColor,showColorPicker,text);

@override
String toString() {
  return 'TextStatusState(backgroundColor: $backgroundColor, previewColor: $previewColor, showColorPicker: $showColorPicker, text: $text)';
}


}

/// @nodoc
abstract mixin class $TextStatusStateCopyWith<$Res>  {
  factory $TextStatusStateCopyWith(TextStatusState value, $Res Function(TextStatusState) _then) = _$TextStatusStateCopyWithImpl;
@useResult
$Res call({
 Color backgroundColor, Color? previewColor, bool showColorPicker, String text
});




}
/// @nodoc
class _$TextStatusStateCopyWithImpl<$Res>
    implements $TextStatusStateCopyWith<$Res> {
  _$TextStatusStateCopyWithImpl(this._self, this._then);

  final TextStatusState _self;
  final $Res Function(TextStatusState) _then;

/// Create a copy of TextStatusState
/// with the given fields replaced by the non-null parameter values.
@pragma('vm:prefer-inline') @override $Res call({Object? backgroundColor = null,Object? previewColor = freezed,Object? showColorPicker = null,Object? text = null,}) {
  return _then(_self.copyWith(
backgroundColor: null == backgroundColor ? _self.backgroundColor : backgroundColor // ignore: cast_nullable_to_non_nullable
as Color,previewColor: freezed == previewColor ? _self.previewColor : previewColor // ignore: cast_nullable_to_non_nullable
as Color?,showColorPicker: null == showColorPicker ? _self.showColorPicker : showColorPicker // ignore: cast_nullable_to_non_nullable
as bool,text: null == text ? _self.text : text // ignore: cast_nullable_to_non_nullable
as String,
  ));
}

}


/// Adds pattern-matching-related methods to [TextStatusState].
extension TextStatusStatePatterns on TextStatusState {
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

@optionalTypeArgs TResult maybeMap<TResult extends Object?>(TResult Function( _TextStatusState value)?  $default,{required TResult orElse(),}){
final _that = this;
switch (_that) {
case _TextStatusState() when $default != null:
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

@optionalTypeArgs TResult map<TResult extends Object?>(TResult Function( _TextStatusState value)  $default,){
final _that = this;
switch (_that) {
case _TextStatusState():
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

@optionalTypeArgs TResult? mapOrNull<TResult extends Object?>(TResult? Function( _TextStatusState value)?  $default,){
final _that = this;
switch (_that) {
case _TextStatusState() when $default != null:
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

@optionalTypeArgs TResult maybeWhen<TResult extends Object?>(TResult Function( Color backgroundColor,  Color? previewColor,  bool showColorPicker,  String text)?  $default,{required TResult orElse(),}) {final _that = this;
switch (_that) {
case _TextStatusState() when $default != null:
return $default(_that.backgroundColor,_that.previewColor,_that.showColorPicker,_that.text);case _:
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

@optionalTypeArgs TResult when<TResult extends Object?>(TResult Function( Color backgroundColor,  Color? previewColor,  bool showColorPicker,  String text)  $default,) {final _that = this;
switch (_that) {
case _TextStatusState():
return $default(_that.backgroundColor,_that.previewColor,_that.showColorPicker,_that.text);}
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

@optionalTypeArgs TResult? whenOrNull<TResult extends Object?>(TResult? Function( Color backgroundColor,  Color? previewColor,  bool showColorPicker,  String text)?  $default,) {final _that = this;
switch (_that) {
case _TextStatusState() when $default != null:
return $default(_that.backgroundColor,_that.previewColor,_that.showColorPicker,_that.text);case _:
  return null;

}
}

}

/// @nodoc


class _TextStatusState implements TextStatusState {
  const _TextStatusState({this.backgroundColor = Colors.blue, this.previewColor, this.showColorPicker = false, this.text = ''});
  

@override@JsonKey() final  Color backgroundColor;
@override final  Color? previewColor;
@override@JsonKey() final  bool showColorPicker;
@override@JsonKey() final  String text;

/// Create a copy of TextStatusState
/// with the given fields replaced by the non-null parameter values.
@override @JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
_$TextStatusStateCopyWith<_TextStatusState> get copyWith => __$TextStatusStateCopyWithImpl<_TextStatusState>(this, _$identity);



@override
bool operator ==(Object other) {
  return identical(this, other) || (other.runtimeType == runtimeType&&other is _TextStatusState&&(identical(other.backgroundColor, backgroundColor) || other.backgroundColor == backgroundColor)&&(identical(other.previewColor, previewColor) || other.previewColor == previewColor)&&(identical(other.showColorPicker, showColorPicker) || other.showColorPicker == showColorPicker)&&(identical(other.text, text) || other.text == text));
}


@override
int get hashCode => Object.hash(runtimeType,backgroundColor,previewColor,showColorPicker,text);

@override
String toString() {
  return 'TextStatusState(backgroundColor: $backgroundColor, previewColor: $previewColor, showColorPicker: $showColorPicker, text: $text)';
}


}

/// @nodoc
abstract mixin class _$TextStatusStateCopyWith<$Res> implements $TextStatusStateCopyWith<$Res> {
  factory _$TextStatusStateCopyWith(_TextStatusState value, $Res Function(_TextStatusState) _then) = __$TextStatusStateCopyWithImpl;
@override @useResult
$Res call({
 Color backgroundColor, Color? previewColor, bool showColorPicker, String text
});




}
/// @nodoc
class __$TextStatusStateCopyWithImpl<$Res>
    implements _$TextStatusStateCopyWith<$Res> {
  __$TextStatusStateCopyWithImpl(this._self, this._then);

  final _TextStatusState _self;
  final $Res Function(_TextStatusState) _then;

/// Create a copy of TextStatusState
/// with the given fields replaced by the non-null parameter values.
@override @pragma('vm:prefer-inline') $Res call({Object? backgroundColor = null,Object? previewColor = freezed,Object? showColorPicker = null,Object? text = null,}) {
  return _then(_TextStatusState(
backgroundColor: null == backgroundColor ? _self.backgroundColor : backgroundColor // ignore: cast_nullable_to_non_nullable
as Color,previewColor: freezed == previewColor ? _self.previewColor : previewColor // ignore: cast_nullable_to_non_nullable
as Color?,showColorPicker: null == showColorPicker ? _self.showColorPicker : showColorPicker // ignore: cast_nullable_to_non_nullable
as bool,text: null == text ? _self.text : text // ignore: cast_nullable_to_non_nullable
as String,
  ));
}


}

// dart format on
