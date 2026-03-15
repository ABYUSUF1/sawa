import '../entity/chat_list_item_entity.dart';

abstract interface class ChatRoomsRepo {
  // ── Read ──────────────────────────────────────────────────────────────────

  /// Returns the chat list, using cache-then-refresh on the first page.
  ///
  /// First page + cache exists + not forced → returns cache immediately,
  /// then silently refreshes in the background.
  /// Any subsequent page (cursor != null) → always fetches from remote.
  Future<List<ChatListItemEntity>> getChatList({
    ChatListCursor? cursor,
    bool forceRefresh = false,
    bool includeArchived = false,
  });

  /// Emits the full sorted list on every change.
  ///
  /// - Emits the cached set immediately on subscription.
  /// - Re-emits automatically whenever the local cache is updated by the
  ///   remote realtime stream.
  /// - Never emits an error — reconnects automatically with exponential backoff.
  /// - Completes only when the caller cancels the subscription.
  Stream<List<ChatListItemEntity>> watchChatList({
    bool includeArchived = false,
  });

  /// Returns the enriched v_chat_list row for a single room, or null.
  ///
  /// Used by the conversation screen after send_message() to refresh the
  /// sender's chat list preview — the sender has no message_status row so
  /// the realtime subscription won't fire for them.
  Future<ChatListItemEntity?> fetchChatListItem(String roomId);

  Future<int> getUnreadCount();

  Future<ChatListItemEntity?> findDirectRoomByUserId(String otherUserId);

  /// Marks all sent messages in a room as delivered.
  /// Called at the list level so delivered status is set as soon as the
  /// recipient's device receives the push — regardless of which screen is open.
  Future<void> markMessagesAsDelivered(String roomId);

  /// Called on reconnect — marks delivered for ALL rooms with pending messages.
  Future<void> markAllRoomsAsDelivered();

  /// Refreshes a single room's chat list entry from the server.
  ///
  /// **Call this from the conversation layer immediately after
  /// send_message() completes.** Because the sender never receives a
  /// message_status INSERT (those are only for recipients), this is the
  /// only path that updates the sender's last-message preview and
  /// unread-count badge after sending.
  ///
  /// Example usage in the conversation notifier:
  /// ```dart
  /// await _sendMessageUseCase(params);
  /// unawaited(
  ///   ref.read(chatListNotifierProvider.notifier).refreshRoom(roomId),
  /// );
  /// ```
  Future<void> refreshRoom(String roomId);

  // ── Mutations ─────────────────────────────────────────────────────────────

  Future<void> pinChat(String roomId, {required bool isPinned});
  Future<void> archiveChat(String roomId, {required bool isArchived});
  Future<void> muteChat(String roomId, {required bool isMuted});

  // deleteChat / leaveRoom intentionally omitted — requires a dedicated
  // server-side RPC. Implement when that feature is built.

  // ── Cache ─────────────────────────────────────────────────────────────────

  /// Re-fetches the first page from the server and overwrites the cache.
  /// Call on reconnect or app foreground.
  Future<void> syncOnReconnect();

  /// Clears the local cache for the current user. Synchronous.
  void clearCache();
}

/// Opaque pagination cursor for the chat list.
///
/// Encodes the last row seen so the next page can be fetched with keyset
/// pagination — no OFFSET, stable under concurrent inserts.
class ChatListCursor {
  final DateTime updatedAt;
  final String roomId;

  const ChatListCursor({required this.updatedAt, required this.roomId});
}
