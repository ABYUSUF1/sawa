import 'dart:async';
import 'package:flutter/foundation.dart';
import 'package:riverpod/riverpod.dart';
import '../../domain/entity/chat_list_item_entity.dart';
import '../../domain/repo/chat_rooms_repo.dart';
import 'chat_rooms_providers.dart';
import 'chat_rooms_state.dart';

class ChatListNotifier extends Notifier<ChatListState> {
  static const int _pageSize = 30;
  static const Duration _pollInterval = Duration(seconds: 60);

  StreamSubscription<List<ChatListItemEntity>>? _watchSub;
  Timer? _pollTimer;
  bool _disposed = false;

  @override
  ChatListState build() {
    debugPrint('🏗️  [NOTIFIER] build() called');

    _disposed = true;
    _watchSub?.cancel();
    _pollTimer?.cancel();
    _disposed = false;

    final repo = ref.watch(chatRoomsRepoProvider);

    ref.onDispose(() {
      debugPrint('🏗️  [NOTIFIER] disposed');
      _disposed = true;
      _watchSub?.cancel();
      _pollTimer?.cancel();
    });

    Future.microtask(() async {
      if (_disposed) return;
      debugPrint('🏗️  [NOTIFIER] microtask: starting _initialLoad');
      await _initialLoad(repo);
      if (_disposed) return;
      debugPrint('🏗️  [NOTIFIER] microtask: starting _startWatching');
      _startWatching(repo, includeArchived: state.includeArchived);
      _startPolling(repo);
    });

    return const ChatListState(status: ChatListStatus.loading);
  }

  Future<void> _initialLoad(ChatRoomsRepo repo) async {
    if (_disposed) return;
    debugPrint(
      '📋 [NOTIFIER] _initialLoad START '
      'includeArchived=${state.includeArchived}',
    );
    try {
      final items = await repo.getChatList(
        includeArchived: state.includeArchived,
      );
      if (_disposed) return;
      debugPrint('📋 [NOTIFIER] _initialLoad OK: ${items.length} items');
      state = state.copyWith(
        items: items,
        status: ChatListStatus.loaded,
        hasMore: items.length >= _pageSize,
      );
      debugPrint('📋 [NOTIFIER] state set after initial load');
      unawaited(repo.markAllRoomsAsDelivered());
    } catch (e, st) {
      if (_disposed) return;
      debugPrint('📋 [NOTIFIER] _initialLoad ERROR: $e\n$st');
      state = state.copyWith(
        status: ChatListStatus.error,
        errorMessage: e.toString(),
      );
    }
  }

  void _startWatching(ChatRoomsRepo repo, {required bool includeArchived}) {
    debugPrint(
      '👁️  [NOTIFIER] _startWatching '
      'includeArchived=$includeArchived',
    );
    _watchSub?.cancel();

    _watchSub = repo
        .watchChatList(includeArchived: includeArchived)
        .listen(
          (incomingItems) {
            debugPrint(
              '🔔 [NOTIFIER] watchChatList EMISSION RECEIVED: '
              '${incomingItems.length} items '
              'disposed=$_disposed',
            );

            if (_disposed) {
              debugPrint('🔔 [NOTIFIER] IGNORED — notifier disposed');
              return;
            }

            _markDeliveredForNewMessages(
              repo: repo,
              previous: state.items,
              incoming: incomingItems,
            );

            debugPrint(
              '🔔 [NOTIFIER] setting state with '
              '${incomingItems.length} items',
            );
            state = state.copyWith(
              items: incomingItems,
              status: ChatListStatus.loaded,
            );
            debugPrint(
              '🔔 [NOTIFIER] state SET — '
              'state.items.length=${state.items.length}',
            );
          },
          onError: (Object e, StackTrace st) {
            debugPrint('🔔 [NOTIFIER] watchChatList ERROR: $e\n$st');
          },
          onDone: () {
            debugPrint('🔔 [NOTIFIER] watchChatList stream DONE (closed)');
          },
        );

    debugPrint('👁️  [NOTIFIER] _watchSub created: $_watchSub');
  }

  void _startPolling(ChatRoomsRepo repo) {
    _pollTimer?.cancel();
    _pollTimer = Timer.periodic(_pollInterval, (_) async {
      if (_disposed) return;
      debugPrint('⏰ [NOTIFIER] poll tick — force refreshing');
      try {
        final items = await repo.getChatList(
          forceRefresh: true,
          includeArchived: state.includeArchived,
        );
        if (_disposed) return;
        if (!_listsEqual(state.items, items)) {
          debugPrint(
            '⏰ [NOTIFIER] poll: changes found, updating state '
            '${state.items.length} -> ${items.length} items',
          );
          state = state.copyWith(items: items, status: ChatListStatus.loaded);
        } else {
          debugPrint('⏰ [NOTIFIER] poll: no changes');
        }
      } catch (e) {
        debugPrint('⏰ [NOTIFIER] poll error: $e');
      }
    });
  }

  bool _listsEqual(List<ChatListItemEntity> a, List<ChatListItemEntity> b) {
    if (a.length != b.length) return false;
    final bMap = {for (final item in b) item.roomId: item};
    for (final itemA in a) {
      final itemB = bMap[itemA.roomId];
      if (itemB == null) return false;
      if (itemA.lastMessageId != itemB.lastMessageId ||
          itemA.unreadCount != itemB.unreadCount ||
          itemA.lastMessageContent != itemB.lastMessageContent ||
          itemA.lastMessageStatus != itemB.lastMessageStatus) {
        return false;
      }
    }
    return true;
  }

  void _markDeliveredForNewMessages({
    required ChatRoomsRepo repo,
    required List<ChatListItemEntity> previous,
    required List<ChatListItemEntity> incoming,
  }) {
    final previousMap = {for (final i in previous) i.roomId: i};
    final currentUserId = ref.read(currentUserIdProvider);
    for (final item in incoming) {
      if (item.lastMessageSenderId == null) continue;
      if (item.lastMessageSenderId == currentUserId) continue;
      final prev = previousMap[item.roomId];
      final hasNewMessage =
          prev == null ||
          item.unreadCount > prev.unreadCount ||
          item.lastMessageId != prev.lastMessageId;
      if (hasNewMessage && item.unreadCount > 0) {
        unawaited(repo.markMessagesAsDelivered(item.roomId));
      }
    }
  }

  // ── Public actions ─────────────────────────────────────────────────────────

  Future<void> loadMore() async {
    if (_disposed) return;
    if (state.isLoadingMore || !state.hasMore || state.items.isEmpty) return;
    final repo = ref.read(chatRoomsRepoProvider);
    state = state.copyWith(status: ChatListStatus.loadingMore);
    try {
      final nextPage = await repo.getChatList(
        cursor: state.items.last.toCursor(),
        includeArchived: state.includeArchived,
      );
      if (_disposed) return;
      state = state.copyWith(
        items: [...state.items, ...nextPage],
        status: ChatListStatus.loaded,
        hasMore: nextPage.length >= _pageSize,
      );
    } catch (e) {
      if (_disposed) return;
      state = state.copyWith(
        status: ChatListStatus.loaded,
        errorMessage: e.toString(),
      );
    }
  }

  Future<void> refresh() async {
    if (_disposed) return;
    state = state.copyWith(status: ChatListStatus.loading);
    final repo = ref.read(chatRoomsRepoProvider);
    await _initialLoad(repo);
  }

  Future<void> setIncludeArchived(bool value) async {
    if (_disposed || state.includeArchived == value) return;
    final repo = ref.read(chatRoomsRepoProvider);
    state = ChatListState(
      status: ChatListStatus.loading,
      includeArchived: value,
    );
    await _initialLoad(repo);
    if (_disposed) return;
    _startWatching(repo, includeArchived: value);
  }

  Future<void> refreshRoom(String roomId) async {
    if (_disposed) return;
    debugPrint('[NOTIFIER] refreshRoom: $roomId');
    final repo = ref.read(chatRoomsRepoProvider);
    try {
      await repo.refreshRoom(roomId);
    } catch (e) {
      debugPrint('[NOTIFIER] refreshRoom failed $roomId: $e');
    }
  }

  Future<void> pinChat(String roomId, {required bool isPinned}) async {
    if (_disposed) return;
    final repo = ref.read(chatRoomsRepoProvider);
    try {
      await repo.pinChat(roomId, isPinned: isPinned);
    } catch (e) {
      if (_disposed) return;
      state = state.copyWith(errorMessage: e.toString());
      rethrow;
    }
  }

  Future<void> archiveChat(String roomId, {required bool isArchived}) async {
    if (_disposed) return;
    final repo = ref.read(chatRoomsRepoProvider);
    try {
      await repo.archiveChat(roomId, isArchived: isArchived);
    } catch (e) {
      if (_disposed) return;
      state = state.copyWith(errorMessage: e.toString());
      rethrow;
    }
  }

  Future<void> muteChat(String roomId, {required bool isMuted}) async {
    if (_disposed) return;
    final repo = ref.read(chatRoomsRepoProvider);
    try {
      await repo.muteChat(roomId, isMuted: isMuted);
    } catch (e) {
      if (_disposed) return;
      state = state.copyWith(errorMessage: e.toString());
      rethrow;
    }
  }
}

final chatListNotifierProvider =
    NotifierProvider<ChatListNotifier, ChatListState>(ChatListNotifier.new);
