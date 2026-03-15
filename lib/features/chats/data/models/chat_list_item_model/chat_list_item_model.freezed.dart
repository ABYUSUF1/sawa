// GENERATED CODE - DO NOT MODIFY BY HAND
// coverage:ignore-file
// ignore_for_file: type=lint
// ignore_for_file: unused_element, deprecated_member_use, deprecated_member_use_from_same_package, use_function_type_syntax_for_parameters, unnecessary_const, avoid_init_to_null, invalid_override_different_default_values_named, prefer_expression_function_bodies, annotate_overrides, invalid_annotation_target, unnecessary_question_mark

part of 'chat_list_item_model.dart';

// **************************************************************************
// FreezedGenerator
// **************************************************************************

// dart format off
T _$identity<T>(T value) => value;

/// @nodoc
mixin _$ChatListItemModel {

 String get userId; String get roomId; ChatRoomType get roomType;// Unified display — resolved server-side for both direct and group
 String get chatName; String? get chatAvatar;// Only set for direct chats, null for groups
 String? get otherUserId;// Preferences
 bool get isPinned; bool get isArchived; bool get isMuted;// Read state
 int get unreadCount; String? get lastReadMessageId;// Last message preview
 String? get lastMessageId; String? get lastMessageContent; MessageType? get lastMessageType; DateTime? get lastMessageAt; String? get lastMessageSenderId; bool get lastMessageDeleted; String? get lastMessageSenderName; MessageStatusType? get lastMessageStatus; DateTime get updatedAt;
/// Create a copy of ChatListItemModel
/// with the given fields replaced by the non-null parameter values.
@JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
$ChatListItemModelCopyWith<ChatListItemModel> get copyWith => _$ChatListItemModelCopyWithImpl<ChatListItemModel>(this as ChatListItemModel, _$identity);

  /// Serializes this ChatListItemModel to a JSON map.
  Map<String, dynamic> toJson();


@override
bool operator ==(Object other) {
  return identical(this, other) || (other.runtimeType == runtimeType&&other is ChatListItemModel&&(identical(other.userId, userId) || other.userId == userId)&&(identical(other.roomId, roomId) || other.roomId == roomId)&&(identical(other.roomType, roomType) || other.roomType == roomType)&&(identical(other.chatName, chatName) || other.chatName == chatName)&&(identical(other.chatAvatar, chatAvatar) || other.chatAvatar == chatAvatar)&&(identical(other.otherUserId, otherUserId) || other.otherUserId == otherUserId)&&(identical(other.isPinned, isPinned) || other.isPinned == isPinned)&&(identical(other.isArchived, isArchived) || other.isArchived == isArchived)&&(identical(other.isMuted, isMuted) || other.isMuted == isMuted)&&(identical(other.unreadCount, unreadCount) || other.unreadCount == unreadCount)&&(identical(other.lastReadMessageId, lastReadMessageId) || other.lastReadMessageId == lastReadMessageId)&&(identical(other.lastMessageId, lastMessageId) || other.lastMessageId == lastMessageId)&&(identical(other.lastMessageContent, lastMessageContent) || other.lastMessageContent == lastMessageContent)&&(identical(other.lastMessageType, lastMessageType) || other.lastMessageType == lastMessageType)&&(identical(other.lastMessageAt, lastMessageAt) || other.lastMessageAt == lastMessageAt)&&(identical(other.lastMessageSenderId, lastMessageSenderId) || other.lastMessageSenderId == lastMessageSenderId)&&(identical(other.lastMessageDeleted, lastMessageDeleted) || other.lastMessageDeleted == lastMessageDeleted)&&(identical(other.lastMessageSenderName, lastMessageSenderName) || other.lastMessageSenderName == lastMessageSenderName)&&(identical(other.lastMessageStatus, lastMessageStatus) || other.lastMessageStatus == lastMessageStatus)&&(identical(other.updatedAt, updatedAt) || other.updatedAt == updatedAt));
}

@JsonKey(includeFromJson: false, includeToJson: false)
@override
int get hashCode => Object.hashAll([runtimeType,userId,roomId,roomType,chatName,chatAvatar,otherUserId,isPinned,isArchived,isMuted,unreadCount,lastReadMessageId,lastMessageId,lastMessageContent,lastMessageType,lastMessageAt,lastMessageSenderId,lastMessageDeleted,lastMessageSenderName,lastMessageStatus,updatedAt]);

@override
String toString() {
  return 'ChatListItemModel(userId: $userId, roomId: $roomId, roomType: $roomType, chatName: $chatName, chatAvatar: $chatAvatar, otherUserId: $otherUserId, isPinned: $isPinned, isArchived: $isArchived, isMuted: $isMuted, unreadCount: $unreadCount, lastReadMessageId: $lastReadMessageId, lastMessageId: $lastMessageId, lastMessageContent: $lastMessageContent, lastMessageType: $lastMessageType, lastMessageAt: $lastMessageAt, lastMessageSenderId: $lastMessageSenderId, lastMessageDeleted: $lastMessageDeleted, lastMessageSenderName: $lastMessageSenderName, lastMessageStatus: $lastMessageStatus, updatedAt: $updatedAt)';
}


}

/// @nodoc
abstract mixin class $ChatListItemModelCopyWith<$Res>  {
  factory $ChatListItemModelCopyWith(ChatListItemModel value, $Res Function(ChatListItemModel) _then) = _$ChatListItemModelCopyWithImpl;
@useResult
$Res call({
 String userId, String roomId, ChatRoomType roomType, String chatName, String? chatAvatar, String? otherUserId, bool isPinned, bool isArchived, bool isMuted, int unreadCount, String? lastReadMessageId, String? lastMessageId, String? lastMessageContent, MessageType? lastMessageType, DateTime? lastMessageAt, String? lastMessageSenderId, bool lastMessageDeleted, String? lastMessageSenderName, MessageStatusType? lastMessageStatus, DateTime updatedAt
});




}
/// @nodoc
class _$ChatListItemModelCopyWithImpl<$Res>
    implements $ChatListItemModelCopyWith<$Res> {
  _$ChatListItemModelCopyWithImpl(this._self, this._then);

  final ChatListItemModel _self;
  final $Res Function(ChatListItemModel) _then;

/// Create a copy of ChatListItemModel
/// with the given fields replaced by the non-null parameter values.
@pragma('vm:prefer-inline') @override $Res call({Object? userId = null,Object? roomId = null,Object? roomType = null,Object? chatName = null,Object? chatAvatar = freezed,Object? otherUserId = freezed,Object? isPinned = null,Object? isArchived = null,Object? isMuted = null,Object? unreadCount = null,Object? lastReadMessageId = freezed,Object? lastMessageId = freezed,Object? lastMessageContent = freezed,Object? lastMessageType = freezed,Object? lastMessageAt = freezed,Object? lastMessageSenderId = freezed,Object? lastMessageDeleted = null,Object? lastMessageSenderName = freezed,Object? lastMessageStatus = freezed,Object? updatedAt = null,}) {
  return _then(_self.copyWith(
userId: null == userId ? _self.userId : userId // ignore: cast_nullable_to_non_nullable
as String,roomId: null == roomId ? _self.roomId : roomId // ignore: cast_nullable_to_non_nullable
as String,roomType: null == roomType ? _self.roomType : roomType // ignore: cast_nullable_to_non_nullable
as ChatRoomType,chatName: null == chatName ? _self.chatName : chatName // ignore: cast_nullable_to_non_nullable
as String,chatAvatar: freezed == chatAvatar ? _self.chatAvatar : chatAvatar // ignore: cast_nullable_to_non_nullable
as String?,otherUserId: freezed == otherUserId ? _self.otherUserId : otherUserId // ignore: cast_nullable_to_non_nullable
as String?,isPinned: null == isPinned ? _self.isPinned : isPinned // ignore: cast_nullable_to_non_nullable
as bool,isArchived: null == isArchived ? _self.isArchived : isArchived // ignore: cast_nullable_to_non_nullable
as bool,isMuted: null == isMuted ? _self.isMuted : isMuted // ignore: cast_nullable_to_non_nullable
as bool,unreadCount: null == unreadCount ? _self.unreadCount : unreadCount // ignore: cast_nullable_to_non_nullable
as int,lastReadMessageId: freezed == lastReadMessageId ? _self.lastReadMessageId : lastReadMessageId // ignore: cast_nullable_to_non_nullable
as String?,lastMessageId: freezed == lastMessageId ? _self.lastMessageId : lastMessageId // ignore: cast_nullable_to_non_nullable
as String?,lastMessageContent: freezed == lastMessageContent ? _self.lastMessageContent : lastMessageContent // ignore: cast_nullable_to_non_nullable
as String?,lastMessageType: freezed == lastMessageType ? _self.lastMessageType : lastMessageType // ignore: cast_nullable_to_non_nullable
as MessageType?,lastMessageAt: freezed == lastMessageAt ? _self.lastMessageAt : lastMessageAt // ignore: cast_nullable_to_non_nullable
as DateTime?,lastMessageSenderId: freezed == lastMessageSenderId ? _self.lastMessageSenderId : lastMessageSenderId // ignore: cast_nullable_to_non_nullable
as String?,lastMessageDeleted: null == lastMessageDeleted ? _self.lastMessageDeleted : lastMessageDeleted // ignore: cast_nullable_to_non_nullable
as bool,lastMessageSenderName: freezed == lastMessageSenderName ? _self.lastMessageSenderName : lastMessageSenderName // ignore: cast_nullable_to_non_nullable
as String?,lastMessageStatus: freezed == lastMessageStatus ? _self.lastMessageStatus : lastMessageStatus // ignore: cast_nullable_to_non_nullable
as MessageStatusType?,updatedAt: null == updatedAt ? _self.updatedAt : updatedAt // ignore: cast_nullable_to_non_nullable
as DateTime,
  ));
}

}


/// Adds pattern-matching-related methods to [ChatListItemModel].
extension ChatListItemModelPatterns on ChatListItemModel {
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

@optionalTypeArgs TResult maybeMap<TResult extends Object?>(TResult Function( _ChatListItemModel value)?  $default,{required TResult orElse(),}){
final _that = this;
switch (_that) {
case _ChatListItemModel() when $default != null:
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

@optionalTypeArgs TResult map<TResult extends Object?>(TResult Function( _ChatListItemModel value)  $default,){
final _that = this;
switch (_that) {
case _ChatListItemModel():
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

@optionalTypeArgs TResult? mapOrNull<TResult extends Object?>(TResult? Function( _ChatListItemModel value)?  $default,){
final _that = this;
switch (_that) {
case _ChatListItemModel() when $default != null:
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

@optionalTypeArgs TResult maybeWhen<TResult extends Object?>(TResult Function( String userId,  String roomId,  ChatRoomType roomType,  String chatName,  String? chatAvatar,  String? otherUserId,  bool isPinned,  bool isArchived,  bool isMuted,  int unreadCount,  String? lastReadMessageId,  String? lastMessageId,  String? lastMessageContent,  MessageType? lastMessageType,  DateTime? lastMessageAt,  String? lastMessageSenderId,  bool lastMessageDeleted,  String? lastMessageSenderName,  MessageStatusType? lastMessageStatus,  DateTime updatedAt)?  $default,{required TResult orElse(),}) {final _that = this;
switch (_that) {
case _ChatListItemModel() when $default != null:
return $default(_that.userId,_that.roomId,_that.roomType,_that.chatName,_that.chatAvatar,_that.otherUserId,_that.isPinned,_that.isArchived,_that.isMuted,_that.unreadCount,_that.lastReadMessageId,_that.lastMessageId,_that.lastMessageContent,_that.lastMessageType,_that.lastMessageAt,_that.lastMessageSenderId,_that.lastMessageDeleted,_that.lastMessageSenderName,_that.lastMessageStatus,_that.updatedAt);case _:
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

@optionalTypeArgs TResult when<TResult extends Object?>(TResult Function( String userId,  String roomId,  ChatRoomType roomType,  String chatName,  String? chatAvatar,  String? otherUserId,  bool isPinned,  bool isArchived,  bool isMuted,  int unreadCount,  String? lastReadMessageId,  String? lastMessageId,  String? lastMessageContent,  MessageType? lastMessageType,  DateTime? lastMessageAt,  String? lastMessageSenderId,  bool lastMessageDeleted,  String? lastMessageSenderName,  MessageStatusType? lastMessageStatus,  DateTime updatedAt)  $default,) {final _that = this;
switch (_that) {
case _ChatListItemModel():
return $default(_that.userId,_that.roomId,_that.roomType,_that.chatName,_that.chatAvatar,_that.otherUserId,_that.isPinned,_that.isArchived,_that.isMuted,_that.unreadCount,_that.lastReadMessageId,_that.lastMessageId,_that.lastMessageContent,_that.lastMessageType,_that.lastMessageAt,_that.lastMessageSenderId,_that.lastMessageDeleted,_that.lastMessageSenderName,_that.lastMessageStatus,_that.updatedAt);}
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

@optionalTypeArgs TResult? whenOrNull<TResult extends Object?>(TResult? Function( String userId,  String roomId,  ChatRoomType roomType,  String chatName,  String? chatAvatar,  String? otherUserId,  bool isPinned,  bool isArchived,  bool isMuted,  int unreadCount,  String? lastReadMessageId,  String? lastMessageId,  String? lastMessageContent,  MessageType? lastMessageType,  DateTime? lastMessageAt,  String? lastMessageSenderId,  bool lastMessageDeleted,  String? lastMessageSenderName,  MessageStatusType? lastMessageStatus,  DateTime updatedAt)?  $default,) {final _that = this;
switch (_that) {
case _ChatListItemModel() when $default != null:
return $default(_that.userId,_that.roomId,_that.roomType,_that.chatName,_that.chatAvatar,_that.otherUserId,_that.isPinned,_that.isArchived,_that.isMuted,_that.unreadCount,_that.lastReadMessageId,_that.lastMessageId,_that.lastMessageContent,_that.lastMessageType,_that.lastMessageAt,_that.lastMessageSenderId,_that.lastMessageDeleted,_that.lastMessageSenderName,_that.lastMessageStatus,_that.updatedAt);case _:
  return null;

}
}

}

/// @nodoc
@JsonSerializable()

class _ChatListItemModel implements ChatListItemModel {
  const _ChatListItemModel({required this.userId, required this.roomId, required this.roomType, required this.chatName, this.chatAvatar, this.otherUserId, this.isPinned = false, this.isArchived = false, this.isMuted = false, this.unreadCount = 0, this.lastReadMessageId, this.lastMessageId, this.lastMessageContent, this.lastMessageType, this.lastMessageAt, this.lastMessageSenderId, this.lastMessageDeleted = false, this.lastMessageSenderName, this.lastMessageStatus, required this.updatedAt});
  factory _ChatListItemModel.fromJson(Map<String, dynamic> json) => _$ChatListItemModelFromJson(json);

@override final  String userId;
@override final  String roomId;
@override final  ChatRoomType roomType;
// Unified display — resolved server-side for both direct and group
@override final  String chatName;
@override final  String? chatAvatar;
// Only set for direct chats, null for groups
@override final  String? otherUserId;
// Preferences
@override@JsonKey() final  bool isPinned;
@override@JsonKey() final  bool isArchived;
@override@JsonKey() final  bool isMuted;
// Read state
@override@JsonKey() final  int unreadCount;
@override final  String? lastReadMessageId;
// Last message preview
@override final  String? lastMessageId;
@override final  String? lastMessageContent;
@override final  MessageType? lastMessageType;
@override final  DateTime? lastMessageAt;
@override final  String? lastMessageSenderId;
@override@JsonKey() final  bool lastMessageDeleted;
@override final  String? lastMessageSenderName;
@override final  MessageStatusType? lastMessageStatus;
@override final  DateTime updatedAt;

/// Create a copy of ChatListItemModel
/// with the given fields replaced by the non-null parameter values.
@override @JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
_$ChatListItemModelCopyWith<_ChatListItemModel> get copyWith => __$ChatListItemModelCopyWithImpl<_ChatListItemModel>(this, _$identity);

@override
Map<String, dynamic> toJson() {
  return _$ChatListItemModelToJson(this, );
}

@override
bool operator ==(Object other) {
  return identical(this, other) || (other.runtimeType == runtimeType&&other is _ChatListItemModel&&(identical(other.userId, userId) || other.userId == userId)&&(identical(other.roomId, roomId) || other.roomId == roomId)&&(identical(other.roomType, roomType) || other.roomType == roomType)&&(identical(other.chatName, chatName) || other.chatName == chatName)&&(identical(other.chatAvatar, chatAvatar) || other.chatAvatar == chatAvatar)&&(identical(other.otherUserId, otherUserId) || other.otherUserId == otherUserId)&&(identical(other.isPinned, isPinned) || other.isPinned == isPinned)&&(identical(other.isArchived, isArchived) || other.isArchived == isArchived)&&(identical(other.isMuted, isMuted) || other.isMuted == isMuted)&&(identical(other.unreadCount, unreadCount) || other.unreadCount == unreadCount)&&(identical(other.lastReadMessageId, lastReadMessageId) || other.lastReadMessageId == lastReadMessageId)&&(identical(other.lastMessageId, lastMessageId) || other.lastMessageId == lastMessageId)&&(identical(other.lastMessageContent, lastMessageContent) || other.lastMessageContent == lastMessageContent)&&(identical(other.lastMessageType, lastMessageType) || other.lastMessageType == lastMessageType)&&(identical(other.lastMessageAt, lastMessageAt) || other.lastMessageAt == lastMessageAt)&&(identical(other.lastMessageSenderId, lastMessageSenderId) || other.lastMessageSenderId == lastMessageSenderId)&&(identical(other.lastMessageDeleted, lastMessageDeleted) || other.lastMessageDeleted == lastMessageDeleted)&&(identical(other.lastMessageSenderName, lastMessageSenderName) || other.lastMessageSenderName == lastMessageSenderName)&&(identical(other.lastMessageStatus, lastMessageStatus) || other.lastMessageStatus == lastMessageStatus)&&(identical(other.updatedAt, updatedAt) || other.updatedAt == updatedAt));
}

@JsonKey(includeFromJson: false, includeToJson: false)
@override
int get hashCode => Object.hashAll([runtimeType,userId,roomId,roomType,chatName,chatAvatar,otherUserId,isPinned,isArchived,isMuted,unreadCount,lastReadMessageId,lastMessageId,lastMessageContent,lastMessageType,lastMessageAt,lastMessageSenderId,lastMessageDeleted,lastMessageSenderName,lastMessageStatus,updatedAt]);

@override
String toString() {
  return 'ChatListItemModel(userId: $userId, roomId: $roomId, roomType: $roomType, chatName: $chatName, chatAvatar: $chatAvatar, otherUserId: $otherUserId, isPinned: $isPinned, isArchived: $isArchived, isMuted: $isMuted, unreadCount: $unreadCount, lastReadMessageId: $lastReadMessageId, lastMessageId: $lastMessageId, lastMessageContent: $lastMessageContent, lastMessageType: $lastMessageType, lastMessageAt: $lastMessageAt, lastMessageSenderId: $lastMessageSenderId, lastMessageDeleted: $lastMessageDeleted, lastMessageSenderName: $lastMessageSenderName, lastMessageStatus: $lastMessageStatus, updatedAt: $updatedAt)';
}


}

/// @nodoc
abstract mixin class _$ChatListItemModelCopyWith<$Res> implements $ChatListItemModelCopyWith<$Res> {
  factory _$ChatListItemModelCopyWith(_ChatListItemModel value, $Res Function(_ChatListItemModel) _then) = __$ChatListItemModelCopyWithImpl;
@override @useResult
$Res call({
 String userId, String roomId, ChatRoomType roomType, String chatName, String? chatAvatar, String? otherUserId, bool isPinned, bool isArchived, bool isMuted, int unreadCount, String? lastReadMessageId, String? lastMessageId, String? lastMessageContent, MessageType? lastMessageType, DateTime? lastMessageAt, String? lastMessageSenderId, bool lastMessageDeleted, String? lastMessageSenderName, MessageStatusType? lastMessageStatus, DateTime updatedAt
});




}
/// @nodoc
class __$ChatListItemModelCopyWithImpl<$Res>
    implements _$ChatListItemModelCopyWith<$Res> {
  __$ChatListItemModelCopyWithImpl(this._self, this._then);

  final _ChatListItemModel _self;
  final $Res Function(_ChatListItemModel) _then;

/// Create a copy of ChatListItemModel
/// with the given fields replaced by the non-null parameter values.
@override @pragma('vm:prefer-inline') $Res call({Object? userId = null,Object? roomId = null,Object? roomType = null,Object? chatName = null,Object? chatAvatar = freezed,Object? otherUserId = freezed,Object? isPinned = null,Object? isArchived = null,Object? isMuted = null,Object? unreadCount = null,Object? lastReadMessageId = freezed,Object? lastMessageId = freezed,Object? lastMessageContent = freezed,Object? lastMessageType = freezed,Object? lastMessageAt = freezed,Object? lastMessageSenderId = freezed,Object? lastMessageDeleted = null,Object? lastMessageSenderName = freezed,Object? lastMessageStatus = freezed,Object? updatedAt = null,}) {
  return _then(_ChatListItemModel(
userId: null == userId ? _self.userId : userId // ignore: cast_nullable_to_non_nullable
as String,roomId: null == roomId ? _self.roomId : roomId // ignore: cast_nullable_to_non_nullable
as String,roomType: null == roomType ? _self.roomType : roomType // ignore: cast_nullable_to_non_nullable
as ChatRoomType,chatName: null == chatName ? _self.chatName : chatName // ignore: cast_nullable_to_non_nullable
as String,chatAvatar: freezed == chatAvatar ? _self.chatAvatar : chatAvatar // ignore: cast_nullable_to_non_nullable
as String?,otherUserId: freezed == otherUserId ? _self.otherUserId : otherUserId // ignore: cast_nullable_to_non_nullable
as String?,isPinned: null == isPinned ? _self.isPinned : isPinned // ignore: cast_nullable_to_non_nullable
as bool,isArchived: null == isArchived ? _self.isArchived : isArchived // ignore: cast_nullable_to_non_nullable
as bool,isMuted: null == isMuted ? _self.isMuted : isMuted // ignore: cast_nullable_to_non_nullable
as bool,unreadCount: null == unreadCount ? _self.unreadCount : unreadCount // ignore: cast_nullable_to_non_nullable
as int,lastReadMessageId: freezed == lastReadMessageId ? _self.lastReadMessageId : lastReadMessageId // ignore: cast_nullable_to_non_nullable
as String?,lastMessageId: freezed == lastMessageId ? _self.lastMessageId : lastMessageId // ignore: cast_nullable_to_non_nullable
as String?,lastMessageContent: freezed == lastMessageContent ? _self.lastMessageContent : lastMessageContent // ignore: cast_nullable_to_non_nullable
as String?,lastMessageType: freezed == lastMessageType ? _self.lastMessageType : lastMessageType // ignore: cast_nullable_to_non_nullable
as MessageType?,lastMessageAt: freezed == lastMessageAt ? _self.lastMessageAt : lastMessageAt // ignore: cast_nullable_to_non_nullable
as DateTime?,lastMessageSenderId: freezed == lastMessageSenderId ? _self.lastMessageSenderId : lastMessageSenderId // ignore: cast_nullable_to_non_nullable
as String?,lastMessageDeleted: null == lastMessageDeleted ? _self.lastMessageDeleted : lastMessageDeleted // ignore: cast_nullable_to_non_nullable
as bool,lastMessageSenderName: freezed == lastMessageSenderName ? _self.lastMessageSenderName : lastMessageSenderName // ignore: cast_nullable_to_non_nullable
as String?,lastMessageStatus: freezed == lastMessageStatus ? _self.lastMessageStatus : lastMessageStatus // ignore: cast_nullable_to_non_nullable
as MessageStatusType?,updatedAt: null == updatedAt ? _self.updatedAt : updatedAt // ignore: cast_nullable_to_non_nullable
as DateTime,
  ));
}


}

// dart format on
