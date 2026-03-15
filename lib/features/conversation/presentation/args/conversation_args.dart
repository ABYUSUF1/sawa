class ConversationArgs {
  /// The room ID. Null when starting a brand-new chat from the contacts screen.
  final String? roomId;

  /// The other participant's user ID for direct chats.
  /// Null for group chats.
  ///
  /// The conversation screen resolves the full UserEntity from this ID —
  /// navigation no longer fetches the user profile before pushing.
  final String otherUserId;

  /// Participant IDs when creating a new group chat from the contacts screen.
  final List<String>? otherUserIds;

  /// Display name: contact name, group name, or phone number.
  /// Nullable — may not be resolved yet when navigating from certain screens.
  final String chatName;

  /// Profile image URL (direct) or group avatar URL. Null if none.
  final String? chatAvatarUrl;

  final int? unreadCount;
  final String? lastMessageId;

  ConversationArgs({
    this.roomId,
    required this.otherUserId,
    this.otherUserIds,
    required this.chatName,
    this.chatAvatarUrl,
    this.unreadCount,
    this.lastMessageId,
  });

  /// True when navigating to a brand-new chat (no room exists yet).
  bool get isNewChat => roomId == null;

  /// True for group chats — no single other participant.
  bool get isGroup =>
      // ignore: unnecessary_null_comparison
      otherUserId == null && (otherUserIds?.isNotEmpty ?? false);
}
