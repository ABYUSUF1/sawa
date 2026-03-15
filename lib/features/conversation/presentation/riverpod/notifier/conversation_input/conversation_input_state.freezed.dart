// GENERATED CODE - DO NOT MODIFY BY HAND
// coverage:ignore-file
// ignore_for_file: type=lint
// ignore_for_file: unused_element, deprecated_member_use, deprecated_member_use_from_same_package, use_function_type_syntax_for_parameters, unnecessary_const, avoid_init_to_null, invalid_override_different_default_values_named, prefer_expression_function_bodies, annotate_overrides, invalid_annotation_target, unnecessary_question_mark

part of 'conversation_input_state.dart';

// **************************************************************************
// FreezedGenerator
// **************************************************************************

// dart format off
T _$identity<T>(T value) => value;
/// @nodoc
mixin _$ConversationInputState {

 String get text; bool get isSending; bool get showEmojiPicker; bool get isRecording;
/// Create a copy of ConversationInputState
/// with the given fields replaced by the non-null parameter values.
@JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
$ConversationInputStateCopyWith<ConversationInputState> get copyWith => _$ConversationInputStateCopyWithImpl<ConversationInputState>(this as ConversationInputState, _$identity);



@override
bool operator ==(Object other) {
  return identical(this, other) || (other.runtimeType == runtimeType&&other is ConversationInputState&&(identical(other.text, text) || other.text == text)&&(identical(other.isSending, isSending) || other.isSending == isSending)&&(identical(other.showEmojiPicker, showEmojiPicker) || other.showEmojiPicker == showEmojiPicker)&&(identical(other.isRecording, isRecording) || other.isRecording == isRecording));
}


@override
int get hashCode => Object.hash(runtimeType,text,isSending,showEmojiPicker,isRecording);

@override
String toString() {
  return 'ConversationInputState(text: $text, isSending: $isSending, showEmojiPicker: $showEmojiPicker, isRecording: $isRecording)';
}


}

/// @nodoc
abstract mixin class $ConversationInputStateCopyWith<$Res>  {
  factory $ConversationInputStateCopyWith(ConversationInputState value, $Res Function(ConversationInputState) _then) = _$ConversationInputStateCopyWithImpl;
@useResult
$Res call({
 String text, bool isSending, bool showEmojiPicker, bool isRecording
});




}
/// @nodoc
class _$ConversationInputStateCopyWithImpl<$Res>
    implements $ConversationInputStateCopyWith<$Res> {
  _$ConversationInputStateCopyWithImpl(this._self, this._then);

  final ConversationInputState _self;
  final $Res Function(ConversationInputState) _then;

/// Create a copy of ConversationInputState
/// with the given fields replaced by the non-null parameter values.
@pragma('vm:prefer-inline') @override $Res call({Object? text = null,Object? isSending = null,Object? showEmojiPicker = null,Object? isRecording = null,}) {
  return _then(_self.copyWith(
text: null == text ? _self.text : text // ignore: cast_nullable_to_non_nullable
as String,isSending: null == isSending ? _self.isSending : isSending // ignore: cast_nullable_to_non_nullable
as bool,showEmojiPicker: null == showEmojiPicker ? _self.showEmojiPicker : showEmojiPicker // ignore: cast_nullable_to_non_nullable
as bool,isRecording: null == isRecording ? _self.isRecording : isRecording // ignore: cast_nullable_to_non_nullable
as bool,
  ));
}

}


/// Adds pattern-matching-related methods to [ConversationInputState].
extension ConversationInputStatePatterns on ConversationInputState {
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

@optionalTypeArgs TResult maybeMap<TResult extends Object?>(TResult Function( _ConversationInputState value)?  $default,{required TResult orElse(),}){
final _that = this;
switch (_that) {
case _ConversationInputState() when $default != null:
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

@optionalTypeArgs TResult map<TResult extends Object?>(TResult Function( _ConversationInputState value)  $default,){
final _that = this;
switch (_that) {
case _ConversationInputState():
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

@optionalTypeArgs TResult? mapOrNull<TResult extends Object?>(TResult? Function( _ConversationInputState value)?  $default,){
final _that = this;
switch (_that) {
case _ConversationInputState() when $default != null:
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

@optionalTypeArgs TResult maybeWhen<TResult extends Object?>(TResult Function( String text,  bool isSending,  bool showEmojiPicker,  bool isRecording)?  $default,{required TResult orElse(),}) {final _that = this;
switch (_that) {
case _ConversationInputState() when $default != null:
return $default(_that.text,_that.isSending,_that.showEmojiPicker,_that.isRecording);case _:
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

@optionalTypeArgs TResult when<TResult extends Object?>(TResult Function( String text,  bool isSending,  bool showEmojiPicker,  bool isRecording)  $default,) {final _that = this;
switch (_that) {
case _ConversationInputState():
return $default(_that.text,_that.isSending,_that.showEmojiPicker,_that.isRecording);}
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

@optionalTypeArgs TResult? whenOrNull<TResult extends Object?>(TResult? Function( String text,  bool isSending,  bool showEmojiPicker,  bool isRecording)?  $default,) {final _that = this;
switch (_that) {
case _ConversationInputState() when $default != null:
return $default(_that.text,_that.isSending,_that.showEmojiPicker,_that.isRecording);case _:
  return null;

}
}

}

/// @nodoc


class _ConversationInputState implements ConversationInputState {
  const _ConversationInputState({this.text = '', this.isSending = false, this.showEmojiPicker = false, this.isRecording = false});
  

@override@JsonKey() final  String text;
@override@JsonKey() final  bool isSending;
@override@JsonKey() final  bool showEmojiPicker;
@override@JsonKey() final  bool isRecording;

/// Create a copy of ConversationInputState
/// with the given fields replaced by the non-null parameter values.
@override @JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
_$ConversationInputStateCopyWith<_ConversationInputState> get copyWith => __$ConversationInputStateCopyWithImpl<_ConversationInputState>(this, _$identity);



@override
bool operator ==(Object other) {
  return identical(this, other) || (other.runtimeType == runtimeType&&other is _ConversationInputState&&(identical(other.text, text) || other.text == text)&&(identical(other.isSending, isSending) || other.isSending == isSending)&&(identical(other.showEmojiPicker, showEmojiPicker) || other.showEmojiPicker == showEmojiPicker)&&(identical(other.isRecording, isRecording) || other.isRecording == isRecording));
}


@override
int get hashCode => Object.hash(runtimeType,text,isSending,showEmojiPicker,isRecording);

@override
String toString() {
  return 'ConversationInputState(text: $text, isSending: $isSending, showEmojiPicker: $showEmojiPicker, isRecording: $isRecording)';
}


}

/// @nodoc
abstract mixin class _$ConversationInputStateCopyWith<$Res> implements $ConversationInputStateCopyWith<$Res> {
  factory _$ConversationInputStateCopyWith(_ConversationInputState value, $Res Function(_ConversationInputState) _then) = __$ConversationInputStateCopyWithImpl;
@override @useResult
$Res call({
 String text, bool isSending, bool showEmojiPicker, bool isRecording
});




}
/// @nodoc
class __$ConversationInputStateCopyWithImpl<$Res>
    implements _$ConversationInputStateCopyWith<$Res> {
  __$ConversationInputStateCopyWithImpl(this._self, this._then);

  final _ConversationInputState _self;
  final $Res Function(_ConversationInputState) _then;

/// Create a copy of ConversationInputState
/// with the given fields replaced by the non-null parameter values.
@override @pragma('vm:prefer-inline') $Res call({Object? text = null,Object? isSending = null,Object? showEmojiPicker = null,Object? isRecording = null,}) {
  return _then(_ConversationInputState(
text: null == text ? _self.text : text // ignore: cast_nullable_to_non_nullable
as String,isSending: null == isSending ? _self.isSending : isSending // ignore: cast_nullable_to_non_nullable
as bool,showEmojiPicker: null == showEmojiPicker ? _self.showEmojiPicker : showEmojiPicker // ignore: cast_nullable_to_non_nullable
as bool,isRecording: null == isRecording ? _self.isRecording : isRecording // ignore: cast_nullable_to_non_nullable
as bool,
  ));
}


}

// dart format on
