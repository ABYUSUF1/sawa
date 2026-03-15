// GENERATED CODE - DO NOT MODIFY BY HAND
// coverage:ignore-file
// ignore_for_file: type=lint
// ignore_for_file: unused_element, deprecated_member_use, deprecated_member_use_from_same_package, use_function_type_syntax_for_parameters, unnecessary_const, avoid_init_to_null, invalid_override_different_default_values_named, prefer_expression_function_bodies, annotate_overrides, invalid_annotation_target, unnecessary_question_mark

part of 'message_model.dart';

// **************************************************************************
// FreezedGenerator
// **************************************************************************

// dart format off
T _$identity<T>(T value) => value;

/// @nodoc
mixin _$MessageModel {

 String get id; String get roomId; String get senderId; String get content; MessageType get type; String? get replyToId; Map<String, dynamic>? get metadata; bool get isDeleted; DateTime get createdAt;@JsonKey(includeToJson: false, includeFromJson: true) List<MessageStatusModel> get messageStatus;@JsonKey(includeToJson: false, includeFromJson: true) List<MessageReactionModel> get messageReactions;//* Populated only for type = media. Key is 'media' in the RPC response.
@JsonKey(name: 'media', includeToJson: false, includeFromJson: true) List<MessageMediaModel> get mediaItems;
/// Create a copy of MessageModel
/// with the given fields replaced by the non-null parameter values.
@JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
$MessageModelCopyWith<MessageModel> get copyWith => _$MessageModelCopyWithImpl<MessageModel>(this as MessageModel, _$identity);

  /// Serializes this MessageModel to a JSON map.
  Map<String, dynamic> toJson();


@override
bool operator ==(Object other) {
  return identical(this, other) || (other.runtimeType == runtimeType&&other is MessageModel&&(identical(other.id, id) || other.id == id)&&(identical(other.roomId, roomId) || other.roomId == roomId)&&(identical(other.senderId, senderId) || other.senderId == senderId)&&(identical(other.content, content) || other.content == content)&&(identical(other.type, type) || other.type == type)&&(identical(other.replyToId, replyToId) || other.replyToId == replyToId)&&const DeepCollectionEquality().equals(other.metadata, metadata)&&(identical(other.isDeleted, isDeleted) || other.isDeleted == isDeleted)&&(identical(other.createdAt, createdAt) || other.createdAt == createdAt)&&const DeepCollectionEquality().equals(other.messageStatus, messageStatus)&&const DeepCollectionEquality().equals(other.messageReactions, messageReactions)&&const DeepCollectionEquality().equals(other.mediaItems, mediaItems));
}

@JsonKey(includeFromJson: false, includeToJson: false)
@override
int get hashCode => Object.hash(runtimeType,id,roomId,senderId,content,type,replyToId,const DeepCollectionEquality().hash(metadata),isDeleted,createdAt,const DeepCollectionEquality().hash(messageStatus),const DeepCollectionEquality().hash(messageReactions),const DeepCollectionEquality().hash(mediaItems));

@override
String toString() {
  return 'MessageModel(id: $id, roomId: $roomId, senderId: $senderId, content: $content, type: $type, replyToId: $replyToId, metadata: $metadata, isDeleted: $isDeleted, createdAt: $createdAt, messageStatus: $messageStatus, messageReactions: $messageReactions, mediaItems: $mediaItems)';
}


}

/// @nodoc
abstract mixin class $MessageModelCopyWith<$Res>  {
  factory $MessageModelCopyWith(MessageModel value, $Res Function(MessageModel) _then) = _$MessageModelCopyWithImpl;
@useResult
$Res call({
 String id, String roomId, String senderId, String content, MessageType type, String? replyToId, Map<String, dynamic>? metadata, bool isDeleted, DateTime createdAt,@JsonKey(includeToJson: false, includeFromJson: true) List<MessageStatusModel> messageStatus,@JsonKey(includeToJson: false, includeFromJson: true) List<MessageReactionModel> messageReactions,@JsonKey(name: 'media', includeToJson: false, includeFromJson: true) List<MessageMediaModel> mediaItems
});




}
/// @nodoc
class _$MessageModelCopyWithImpl<$Res>
    implements $MessageModelCopyWith<$Res> {
  _$MessageModelCopyWithImpl(this._self, this._then);

  final MessageModel _self;
  final $Res Function(MessageModel) _then;

/// Create a copy of MessageModel
/// with the given fields replaced by the non-null parameter values.
@pragma('vm:prefer-inline') @override $Res call({Object? id = null,Object? roomId = null,Object? senderId = null,Object? content = null,Object? type = null,Object? replyToId = freezed,Object? metadata = freezed,Object? isDeleted = null,Object? createdAt = null,Object? messageStatus = null,Object? messageReactions = null,Object? mediaItems = null,}) {
  return _then(_self.copyWith(
id: null == id ? _self.id : id // ignore: cast_nullable_to_non_nullable
as String,roomId: null == roomId ? _self.roomId : roomId // ignore: cast_nullable_to_non_nullable
as String,senderId: null == senderId ? _self.senderId : senderId // ignore: cast_nullable_to_non_nullable
as String,content: null == content ? _self.content : content // ignore: cast_nullable_to_non_nullable
as String,type: null == type ? _self.type : type // ignore: cast_nullable_to_non_nullable
as MessageType,replyToId: freezed == replyToId ? _self.replyToId : replyToId // ignore: cast_nullable_to_non_nullable
as String?,metadata: freezed == metadata ? _self.metadata : metadata // ignore: cast_nullable_to_non_nullable
as Map<String, dynamic>?,isDeleted: null == isDeleted ? _self.isDeleted : isDeleted // ignore: cast_nullable_to_non_nullable
as bool,createdAt: null == createdAt ? _self.createdAt : createdAt // ignore: cast_nullable_to_non_nullable
as DateTime,messageStatus: null == messageStatus ? _self.messageStatus : messageStatus // ignore: cast_nullable_to_non_nullable
as List<MessageStatusModel>,messageReactions: null == messageReactions ? _self.messageReactions : messageReactions // ignore: cast_nullable_to_non_nullable
as List<MessageReactionModel>,mediaItems: null == mediaItems ? _self.mediaItems : mediaItems // ignore: cast_nullable_to_non_nullable
as List<MessageMediaModel>,
  ));
}

}


/// Adds pattern-matching-related methods to [MessageModel].
extension MessageModelPatterns on MessageModel {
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

@optionalTypeArgs TResult maybeMap<TResult extends Object?>(TResult Function( _MessageModel value)?  $default,{required TResult orElse(),}){
final _that = this;
switch (_that) {
case _MessageModel() when $default != null:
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

@optionalTypeArgs TResult map<TResult extends Object?>(TResult Function( _MessageModel value)  $default,){
final _that = this;
switch (_that) {
case _MessageModel():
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

@optionalTypeArgs TResult? mapOrNull<TResult extends Object?>(TResult? Function( _MessageModel value)?  $default,){
final _that = this;
switch (_that) {
case _MessageModel() when $default != null:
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

@optionalTypeArgs TResult maybeWhen<TResult extends Object?>(TResult Function( String id,  String roomId,  String senderId,  String content,  MessageType type,  String? replyToId,  Map<String, dynamic>? metadata,  bool isDeleted,  DateTime createdAt, @JsonKey(includeToJson: false, includeFromJson: true)  List<MessageStatusModel> messageStatus, @JsonKey(includeToJson: false, includeFromJson: true)  List<MessageReactionModel> messageReactions, @JsonKey(name: 'media', includeToJson: false, includeFromJson: true)  List<MessageMediaModel> mediaItems)?  $default,{required TResult orElse(),}) {final _that = this;
switch (_that) {
case _MessageModel() when $default != null:
return $default(_that.id,_that.roomId,_that.senderId,_that.content,_that.type,_that.replyToId,_that.metadata,_that.isDeleted,_that.createdAt,_that.messageStatus,_that.messageReactions,_that.mediaItems);case _:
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

@optionalTypeArgs TResult when<TResult extends Object?>(TResult Function( String id,  String roomId,  String senderId,  String content,  MessageType type,  String? replyToId,  Map<String, dynamic>? metadata,  bool isDeleted,  DateTime createdAt, @JsonKey(includeToJson: false, includeFromJson: true)  List<MessageStatusModel> messageStatus, @JsonKey(includeToJson: false, includeFromJson: true)  List<MessageReactionModel> messageReactions, @JsonKey(name: 'media', includeToJson: false, includeFromJson: true)  List<MessageMediaModel> mediaItems)  $default,) {final _that = this;
switch (_that) {
case _MessageModel():
return $default(_that.id,_that.roomId,_that.senderId,_that.content,_that.type,_that.replyToId,_that.metadata,_that.isDeleted,_that.createdAt,_that.messageStatus,_that.messageReactions,_that.mediaItems);}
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

@optionalTypeArgs TResult? whenOrNull<TResult extends Object?>(TResult? Function( String id,  String roomId,  String senderId,  String content,  MessageType type,  String? replyToId,  Map<String, dynamic>? metadata,  bool isDeleted,  DateTime createdAt, @JsonKey(includeToJson: false, includeFromJson: true)  List<MessageStatusModel> messageStatus, @JsonKey(includeToJson: false, includeFromJson: true)  List<MessageReactionModel> messageReactions, @JsonKey(name: 'media', includeToJson: false, includeFromJson: true)  List<MessageMediaModel> mediaItems)?  $default,) {final _that = this;
switch (_that) {
case _MessageModel() when $default != null:
return $default(_that.id,_that.roomId,_that.senderId,_that.content,_that.type,_that.replyToId,_that.metadata,_that.isDeleted,_that.createdAt,_that.messageStatus,_that.messageReactions,_that.mediaItems);case _:
  return null;

}
}

}

/// @nodoc
@JsonSerializable()

class _MessageModel implements MessageModel {
  const _MessageModel({required this.id, required this.roomId, required this.senderId, required this.content, required this.type, this.replyToId, final  Map<String, dynamic>? metadata, this.isDeleted = false, required this.createdAt, @JsonKey(includeToJson: false, includeFromJson: true) final  List<MessageStatusModel> messageStatus = const [], @JsonKey(includeToJson: false, includeFromJson: true) final  List<MessageReactionModel> messageReactions = const [], @JsonKey(name: 'media', includeToJson: false, includeFromJson: true) final  List<MessageMediaModel> mediaItems = const []}): _metadata = metadata,_messageStatus = messageStatus,_messageReactions = messageReactions,_mediaItems = mediaItems;
  factory _MessageModel.fromJson(Map<String, dynamic> json) => _$MessageModelFromJson(json);

@override final  String id;
@override final  String roomId;
@override final  String senderId;
@override final  String content;
@override final  MessageType type;
@override final  String? replyToId;
 final  Map<String, dynamic>? _metadata;
@override Map<String, dynamic>? get metadata {
  final value = _metadata;
  if (value == null) return null;
  if (_metadata is EqualUnmodifiableMapView) return _metadata;
  // ignore: implicit_dynamic_type
  return EqualUnmodifiableMapView(value);
}

@override@JsonKey() final  bool isDeleted;
@override final  DateTime createdAt;
 final  List<MessageStatusModel> _messageStatus;
@override@JsonKey(includeToJson: false, includeFromJson: true) List<MessageStatusModel> get messageStatus {
  if (_messageStatus is EqualUnmodifiableListView) return _messageStatus;
  // ignore: implicit_dynamic_type
  return EqualUnmodifiableListView(_messageStatus);
}

 final  List<MessageReactionModel> _messageReactions;
@override@JsonKey(includeToJson: false, includeFromJson: true) List<MessageReactionModel> get messageReactions {
  if (_messageReactions is EqualUnmodifiableListView) return _messageReactions;
  // ignore: implicit_dynamic_type
  return EqualUnmodifiableListView(_messageReactions);
}

//* Populated only for type = media. Key is 'media' in the RPC response.
 final  List<MessageMediaModel> _mediaItems;
//* Populated only for type = media. Key is 'media' in the RPC response.
@override@JsonKey(name: 'media', includeToJson: false, includeFromJson: true) List<MessageMediaModel> get mediaItems {
  if (_mediaItems is EqualUnmodifiableListView) return _mediaItems;
  // ignore: implicit_dynamic_type
  return EqualUnmodifiableListView(_mediaItems);
}


/// Create a copy of MessageModel
/// with the given fields replaced by the non-null parameter values.
@override @JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
_$MessageModelCopyWith<_MessageModel> get copyWith => __$MessageModelCopyWithImpl<_MessageModel>(this, _$identity);

@override
Map<String, dynamic> toJson() {
  return _$MessageModelToJson(this, );
}

@override
bool operator ==(Object other) {
  return identical(this, other) || (other.runtimeType == runtimeType&&other is _MessageModel&&(identical(other.id, id) || other.id == id)&&(identical(other.roomId, roomId) || other.roomId == roomId)&&(identical(other.senderId, senderId) || other.senderId == senderId)&&(identical(other.content, content) || other.content == content)&&(identical(other.type, type) || other.type == type)&&(identical(other.replyToId, replyToId) || other.replyToId == replyToId)&&const DeepCollectionEquality().equals(other._metadata, _metadata)&&(identical(other.isDeleted, isDeleted) || other.isDeleted == isDeleted)&&(identical(other.createdAt, createdAt) || other.createdAt == createdAt)&&const DeepCollectionEquality().equals(other._messageStatus, _messageStatus)&&const DeepCollectionEquality().equals(other._messageReactions, _messageReactions)&&const DeepCollectionEquality().equals(other._mediaItems, _mediaItems));
}

@JsonKey(includeFromJson: false, includeToJson: false)
@override
int get hashCode => Object.hash(runtimeType,id,roomId,senderId,content,type,replyToId,const DeepCollectionEquality().hash(_metadata),isDeleted,createdAt,const DeepCollectionEquality().hash(_messageStatus),const DeepCollectionEquality().hash(_messageReactions),const DeepCollectionEquality().hash(_mediaItems));

@override
String toString() {
  return 'MessageModel(id: $id, roomId: $roomId, senderId: $senderId, content: $content, type: $type, replyToId: $replyToId, metadata: $metadata, isDeleted: $isDeleted, createdAt: $createdAt, messageStatus: $messageStatus, messageReactions: $messageReactions, mediaItems: $mediaItems)';
}


}

/// @nodoc
abstract mixin class _$MessageModelCopyWith<$Res> implements $MessageModelCopyWith<$Res> {
  factory _$MessageModelCopyWith(_MessageModel value, $Res Function(_MessageModel) _then) = __$MessageModelCopyWithImpl;
@override @useResult
$Res call({
 String id, String roomId, String senderId, String content, MessageType type, String? replyToId, Map<String, dynamic>? metadata, bool isDeleted, DateTime createdAt,@JsonKey(includeToJson: false, includeFromJson: true) List<MessageStatusModel> messageStatus,@JsonKey(includeToJson: false, includeFromJson: true) List<MessageReactionModel> messageReactions,@JsonKey(name: 'media', includeToJson: false, includeFromJson: true) List<MessageMediaModel> mediaItems
});




}
/// @nodoc
class __$MessageModelCopyWithImpl<$Res>
    implements _$MessageModelCopyWith<$Res> {
  __$MessageModelCopyWithImpl(this._self, this._then);

  final _MessageModel _self;
  final $Res Function(_MessageModel) _then;

/// Create a copy of MessageModel
/// with the given fields replaced by the non-null parameter values.
@override @pragma('vm:prefer-inline') $Res call({Object? id = null,Object? roomId = null,Object? senderId = null,Object? content = null,Object? type = null,Object? replyToId = freezed,Object? metadata = freezed,Object? isDeleted = null,Object? createdAt = null,Object? messageStatus = null,Object? messageReactions = null,Object? mediaItems = null,}) {
  return _then(_MessageModel(
id: null == id ? _self.id : id // ignore: cast_nullable_to_non_nullable
as String,roomId: null == roomId ? _self.roomId : roomId // ignore: cast_nullable_to_non_nullable
as String,senderId: null == senderId ? _self.senderId : senderId // ignore: cast_nullable_to_non_nullable
as String,content: null == content ? _self.content : content // ignore: cast_nullable_to_non_nullable
as String,type: null == type ? _self.type : type // ignore: cast_nullable_to_non_nullable
as MessageType,replyToId: freezed == replyToId ? _self.replyToId : replyToId // ignore: cast_nullable_to_non_nullable
as String?,metadata: freezed == metadata ? _self._metadata : metadata // ignore: cast_nullable_to_non_nullable
as Map<String, dynamic>?,isDeleted: null == isDeleted ? _self.isDeleted : isDeleted // ignore: cast_nullable_to_non_nullable
as bool,createdAt: null == createdAt ? _self.createdAt : createdAt // ignore: cast_nullable_to_non_nullable
as DateTime,messageStatus: null == messageStatus ? _self._messageStatus : messageStatus // ignore: cast_nullable_to_non_nullable
as List<MessageStatusModel>,messageReactions: null == messageReactions ? _self._messageReactions : messageReactions // ignore: cast_nullable_to_non_nullable
as List<MessageReactionModel>,mediaItems: null == mediaItems ? _self._mediaItems : mediaItems // ignore: cast_nullable_to_non_nullable
as List<MessageMediaModel>,
  ));
}


}

// dart format on
