// GENERATED CODE - DO NOT MODIFY BY HAND
// coverage:ignore-file
// ignore_for_file: type=lint
// ignore_for_file: unused_element, deprecated_member_use, deprecated_member_use_from_same_package, use_function_type_syntax_for_parameters, unnecessary_const, avoid_init_to_null, invalid_override_different_default_values_named, prefer_expression_function_bodies, annotate_overrides, invalid_annotation_target, unnecessary_question_mark

part of 'message_entity.dart';

// **************************************************************************
// FreezedGenerator
// **************************************************************************

// dart format off
T _$identity<T>(T value) => value;
/// @nodoc
mixin _$MessageEntity {

 String get id; String get roomId; String? get senderId; String get content; MessageType get type; String? get replyToId; MessageMetadata get metadata; bool get isDeleted; DateTime get createdAt; List<MessageStatusEntity> get messageStatus; List<MessageReactionEntity> get messageReactions; List<MessageMediaEntity> get mediaItems;
/// Create a copy of MessageEntity
/// with the given fields replaced by the non-null parameter values.
@JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
$MessageEntityCopyWith<MessageEntity> get copyWith => _$MessageEntityCopyWithImpl<MessageEntity>(this as MessageEntity, _$identity);



@override
bool operator ==(Object other) {
  return identical(this, other) || (other.runtimeType == runtimeType&&other is MessageEntity&&(identical(other.id, id) || other.id == id)&&(identical(other.roomId, roomId) || other.roomId == roomId)&&(identical(other.senderId, senderId) || other.senderId == senderId)&&(identical(other.content, content) || other.content == content)&&(identical(other.type, type) || other.type == type)&&(identical(other.replyToId, replyToId) || other.replyToId == replyToId)&&(identical(other.metadata, metadata) || other.metadata == metadata)&&(identical(other.isDeleted, isDeleted) || other.isDeleted == isDeleted)&&(identical(other.createdAt, createdAt) || other.createdAt == createdAt)&&const DeepCollectionEquality().equals(other.messageStatus, messageStatus)&&const DeepCollectionEquality().equals(other.messageReactions, messageReactions)&&const DeepCollectionEquality().equals(other.mediaItems, mediaItems));
}


@override
int get hashCode => Object.hash(runtimeType,id,roomId,senderId,content,type,replyToId,metadata,isDeleted,createdAt,const DeepCollectionEquality().hash(messageStatus),const DeepCollectionEquality().hash(messageReactions),const DeepCollectionEquality().hash(mediaItems));

@override
String toString() {
  return 'MessageEntity(id: $id, roomId: $roomId, senderId: $senderId, content: $content, type: $type, replyToId: $replyToId, metadata: $metadata, isDeleted: $isDeleted, createdAt: $createdAt, messageStatus: $messageStatus, messageReactions: $messageReactions, mediaItems: $mediaItems)';
}


}

/// @nodoc
abstract mixin class $MessageEntityCopyWith<$Res>  {
  factory $MessageEntityCopyWith(MessageEntity value, $Res Function(MessageEntity) _then) = _$MessageEntityCopyWithImpl;
@useResult
$Res call({
 String id, String roomId, String? senderId, String content, MessageType type, String? replyToId, MessageMetadata metadata, bool isDeleted, DateTime createdAt, List<MessageStatusEntity> messageStatus, List<MessageReactionEntity> messageReactions, List<MessageMediaEntity> mediaItems
});




}
/// @nodoc
class _$MessageEntityCopyWithImpl<$Res>
    implements $MessageEntityCopyWith<$Res> {
  _$MessageEntityCopyWithImpl(this._self, this._then);

  final MessageEntity _self;
  final $Res Function(MessageEntity) _then;

/// Create a copy of MessageEntity
/// with the given fields replaced by the non-null parameter values.
@pragma('vm:prefer-inline') @override $Res call({Object? id = null,Object? roomId = null,Object? senderId = freezed,Object? content = null,Object? type = null,Object? replyToId = freezed,Object? metadata = null,Object? isDeleted = null,Object? createdAt = null,Object? messageStatus = null,Object? messageReactions = null,Object? mediaItems = null,}) {
  return _then(_self.copyWith(
id: null == id ? _self.id : id // ignore: cast_nullable_to_non_nullable
as String,roomId: null == roomId ? _self.roomId : roomId // ignore: cast_nullable_to_non_nullable
as String,senderId: freezed == senderId ? _self.senderId : senderId // ignore: cast_nullable_to_non_nullable
as String?,content: null == content ? _self.content : content // ignore: cast_nullable_to_non_nullable
as String,type: null == type ? _self.type : type // ignore: cast_nullable_to_non_nullable
as MessageType,replyToId: freezed == replyToId ? _self.replyToId : replyToId // ignore: cast_nullable_to_non_nullable
as String?,metadata: null == metadata ? _self.metadata : metadata // ignore: cast_nullable_to_non_nullable
as MessageMetadata,isDeleted: null == isDeleted ? _self.isDeleted : isDeleted // ignore: cast_nullable_to_non_nullable
as bool,createdAt: null == createdAt ? _self.createdAt : createdAt // ignore: cast_nullable_to_non_nullable
as DateTime,messageStatus: null == messageStatus ? _self.messageStatus : messageStatus // ignore: cast_nullable_to_non_nullable
as List<MessageStatusEntity>,messageReactions: null == messageReactions ? _self.messageReactions : messageReactions // ignore: cast_nullable_to_non_nullable
as List<MessageReactionEntity>,mediaItems: null == mediaItems ? _self.mediaItems : mediaItems // ignore: cast_nullable_to_non_nullable
as List<MessageMediaEntity>,
  ));
}

}


/// Adds pattern-matching-related methods to [MessageEntity].
extension MessageEntityPatterns on MessageEntity {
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

@optionalTypeArgs TResult maybeMap<TResult extends Object?>(TResult Function( _MessageEntity value)?  $default,{required TResult orElse(),}){
final _that = this;
switch (_that) {
case _MessageEntity() when $default != null:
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

@optionalTypeArgs TResult map<TResult extends Object?>(TResult Function( _MessageEntity value)  $default,){
final _that = this;
switch (_that) {
case _MessageEntity():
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

@optionalTypeArgs TResult? mapOrNull<TResult extends Object?>(TResult? Function( _MessageEntity value)?  $default,){
final _that = this;
switch (_that) {
case _MessageEntity() when $default != null:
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

@optionalTypeArgs TResult maybeWhen<TResult extends Object?>(TResult Function( String id,  String roomId,  String? senderId,  String content,  MessageType type,  String? replyToId,  MessageMetadata metadata,  bool isDeleted,  DateTime createdAt,  List<MessageStatusEntity> messageStatus,  List<MessageReactionEntity> messageReactions,  List<MessageMediaEntity> mediaItems)?  $default,{required TResult orElse(),}) {final _that = this;
switch (_that) {
case _MessageEntity() when $default != null:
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

@optionalTypeArgs TResult when<TResult extends Object?>(TResult Function( String id,  String roomId,  String? senderId,  String content,  MessageType type,  String? replyToId,  MessageMetadata metadata,  bool isDeleted,  DateTime createdAt,  List<MessageStatusEntity> messageStatus,  List<MessageReactionEntity> messageReactions,  List<MessageMediaEntity> mediaItems)  $default,) {final _that = this;
switch (_that) {
case _MessageEntity():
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

@optionalTypeArgs TResult? whenOrNull<TResult extends Object?>(TResult? Function( String id,  String roomId,  String? senderId,  String content,  MessageType type,  String? replyToId,  MessageMetadata metadata,  bool isDeleted,  DateTime createdAt,  List<MessageStatusEntity> messageStatus,  List<MessageReactionEntity> messageReactions,  List<MessageMediaEntity> mediaItems)?  $default,) {final _that = this;
switch (_that) {
case _MessageEntity() when $default != null:
return $default(_that.id,_that.roomId,_that.senderId,_that.content,_that.type,_that.replyToId,_that.metadata,_that.isDeleted,_that.createdAt,_that.messageStatus,_that.messageReactions,_that.mediaItems);case _:
  return null;

}
}

}

/// @nodoc


class _MessageEntity extends MessageEntity {
  const _MessageEntity({required this.id, required this.roomId, this.senderId, required this.content, required this.type, this.replyToId, required this.metadata, required this.isDeleted, required this.createdAt, final  List<MessageStatusEntity> messageStatus = const [], final  List<MessageReactionEntity> messageReactions = const [], final  List<MessageMediaEntity> mediaItems = const []}): _messageStatus = messageStatus,_messageReactions = messageReactions,_mediaItems = mediaItems,super._();
  

@override final  String id;
@override final  String roomId;
@override final  String? senderId;
@override final  String content;
@override final  MessageType type;
@override final  String? replyToId;
@override final  MessageMetadata metadata;
@override final  bool isDeleted;
@override final  DateTime createdAt;
 final  List<MessageStatusEntity> _messageStatus;
@override@JsonKey() List<MessageStatusEntity> get messageStatus {
  if (_messageStatus is EqualUnmodifiableListView) return _messageStatus;
  // ignore: implicit_dynamic_type
  return EqualUnmodifiableListView(_messageStatus);
}

 final  List<MessageReactionEntity> _messageReactions;
@override@JsonKey() List<MessageReactionEntity> get messageReactions {
  if (_messageReactions is EqualUnmodifiableListView) return _messageReactions;
  // ignore: implicit_dynamic_type
  return EqualUnmodifiableListView(_messageReactions);
}

 final  List<MessageMediaEntity> _mediaItems;
@override@JsonKey() List<MessageMediaEntity> get mediaItems {
  if (_mediaItems is EqualUnmodifiableListView) return _mediaItems;
  // ignore: implicit_dynamic_type
  return EqualUnmodifiableListView(_mediaItems);
}


/// Create a copy of MessageEntity
/// with the given fields replaced by the non-null parameter values.
@override @JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
_$MessageEntityCopyWith<_MessageEntity> get copyWith => __$MessageEntityCopyWithImpl<_MessageEntity>(this, _$identity);



@override
bool operator ==(Object other) {
  return identical(this, other) || (other.runtimeType == runtimeType&&other is _MessageEntity&&(identical(other.id, id) || other.id == id)&&(identical(other.roomId, roomId) || other.roomId == roomId)&&(identical(other.senderId, senderId) || other.senderId == senderId)&&(identical(other.content, content) || other.content == content)&&(identical(other.type, type) || other.type == type)&&(identical(other.replyToId, replyToId) || other.replyToId == replyToId)&&(identical(other.metadata, metadata) || other.metadata == metadata)&&(identical(other.isDeleted, isDeleted) || other.isDeleted == isDeleted)&&(identical(other.createdAt, createdAt) || other.createdAt == createdAt)&&const DeepCollectionEquality().equals(other._messageStatus, _messageStatus)&&const DeepCollectionEquality().equals(other._messageReactions, _messageReactions)&&const DeepCollectionEquality().equals(other._mediaItems, _mediaItems));
}


@override
int get hashCode => Object.hash(runtimeType,id,roomId,senderId,content,type,replyToId,metadata,isDeleted,createdAt,const DeepCollectionEquality().hash(_messageStatus),const DeepCollectionEquality().hash(_messageReactions),const DeepCollectionEquality().hash(_mediaItems));

@override
String toString() {
  return 'MessageEntity(id: $id, roomId: $roomId, senderId: $senderId, content: $content, type: $type, replyToId: $replyToId, metadata: $metadata, isDeleted: $isDeleted, createdAt: $createdAt, messageStatus: $messageStatus, messageReactions: $messageReactions, mediaItems: $mediaItems)';
}


}

/// @nodoc
abstract mixin class _$MessageEntityCopyWith<$Res> implements $MessageEntityCopyWith<$Res> {
  factory _$MessageEntityCopyWith(_MessageEntity value, $Res Function(_MessageEntity) _then) = __$MessageEntityCopyWithImpl;
@override @useResult
$Res call({
 String id, String roomId, String? senderId, String content, MessageType type, String? replyToId, MessageMetadata metadata, bool isDeleted, DateTime createdAt, List<MessageStatusEntity> messageStatus, List<MessageReactionEntity> messageReactions, List<MessageMediaEntity> mediaItems
});




}
/// @nodoc
class __$MessageEntityCopyWithImpl<$Res>
    implements _$MessageEntityCopyWith<$Res> {
  __$MessageEntityCopyWithImpl(this._self, this._then);

  final _MessageEntity _self;
  final $Res Function(_MessageEntity) _then;

/// Create a copy of MessageEntity
/// with the given fields replaced by the non-null parameter values.
@override @pragma('vm:prefer-inline') $Res call({Object? id = null,Object? roomId = null,Object? senderId = freezed,Object? content = null,Object? type = null,Object? replyToId = freezed,Object? metadata = null,Object? isDeleted = null,Object? createdAt = null,Object? messageStatus = null,Object? messageReactions = null,Object? mediaItems = null,}) {
  return _then(_MessageEntity(
id: null == id ? _self.id : id // ignore: cast_nullable_to_non_nullable
as String,roomId: null == roomId ? _self.roomId : roomId // ignore: cast_nullable_to_non_nullable
as String,senderId: freezed == senderId ? _self.senderId : senderId // ignore: cast_nullable_to_non_nullable
as String?,content: null == content ? _self.content : content // ignore: cast_nullable_to_non_nullable
as String,type: null == type ? _self.type : type // ignore: cast_nullable_to_non_nullable
as MessageType,replyToId: freezed == replyToId ? _self.replyToId : replyToId // ignore: cast_nullable_to_non_nullable
as String?,metadata: null == metadata ? _self.metadata : metadata // ignore: cast_nullable_to_non_nullable
as MessageMetadata,isDeleted: null == isDeleted ? _self.isDeleted : isDeleted // ignore: cast_nullable_to_non_nullable
as bool,createdAt: null == createdAt ? _self.createdAt : createdAt // ignore: cast_nullable_to_non_nullable
as DateTime,messageStatus: null == messageStatus ? _self._messageStatus : messageStatus // ignore: cast_nullable_to_non_nullable
as List<MessageStatusEntity>,messageReactions: null == messageReactions ? _self._messageReactions : messageReactions // ignore: cast_nullable_to_non_nullable
as List<MessageReactionEntity>,mediaItems: null == mediaItems ? _self._mediaItems : mediaItems // ignore: cast_nullable_to_non_nullable
as List<MessageMediaEntity>,
  ));
}


}

// dart format on
