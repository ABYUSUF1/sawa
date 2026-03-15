import 'dart:async';
import 'package:flutter/foundation.dart';
import '../../../../core/services/connectivity/connectivity_service.dart';
import '../../domain/entity/chat_list_item_entity.dart';
import '../../domain/repo/chat_rooms_repo.dart';
import '../data_source/chats_local_data_source.dart';
import '../data_source/chats_remote_data_source.dart';
import '../mapper/chats_mapper.dart';
import '../models/chat_list_item_model/chat_list_item_model.dart';
import '../models/chat_list_update_model.dart';

class ChatRoomsRepoImpl implements ChatRoomsRepo {
  final ChatRoomsRemoteDataSource _remote;
  final ChatRoomsLocalDataSource _local;
  final String _currentUserId;
  final ConnectivityService _connectivity;

  ChatRoomsRepoImpl({
    required ChatRoomsRemoteDataSource remoteDataSource,
    required ChatRoomsLocalDataSource localDataSource,
    required String currentUserId,
    required ConnectivityService connectivity,
  }) : _remote = remoteDataSource,
       _local = localDataSource,
       _currentUserId = currentUserId,
       _connectivity = connectivity;

  @override
  Future<List<ChatListItemEntity>> getChatList({
    ChatListCursor? cursor,
    bool forceRefresh = false,
    bool includeArchived = false,
  }) async {
    final isFirstPage = cursor == null;
    final hasCached = _local.hasCachedChatList(_currentUserId);

    if (isFirstPage && !forceRefresh && hasCached) {
      Future.microtask(() async {
        try {
          await _fetchAndCache(includeArchived: includeArchived);
        } catch (e, st) {
          debugPrint('[REPO] background refresh failed: $e\n$st');
        }
      });
      return _cachedItems(includeArchived: includeArchived);
    }

    try {
      return await _fetchAndCache(
        cursor: cursor,
        includeArchived: includeArchived,
      );
    } catch (e) {
      if (hasCached) return _cachedItems(includeArchived: includeArchived);
      rethrow;
    }
  }

  @override
  Stream<List<ChatListItemEntity>> watchChatList({
    bool includeArchived = false,
  }) {
    debugPrint(
      '👁️  [REPO] watchChatList() called includeArchived=$includeArchived',
    );

    late StreamController<List<ChatListItemEntity>> controller;
    StreamSubscription<List<ChatListItemEntity>>? localSub;
    StreamSubscription<ChatListUpdateModel>? remoteSub;
    bool cancelled = false;
    int attempt = 0;
    bool wasOffline = false; // survives the attempt=0 reset

    void emitCurrent(String reason) {
      if (cancelled || controller.isClosed) return;
      final items = _cachedItems(includeArchived: includeArchived);
      debugPrint(
        '📢 [REPO] emitCurrent reason=$reason '
        'items=${items.length} '
        'controllerClosed=${controller.isClosed} '
        'hasListener=${controller.hasListener}',
      );
      controller.add(items);
    }

    Future<void> startRemote() async {
      debugPrint('🔁 [REPO] startRemote() loop started');
      while (!cancelled) {
        final completer = Completer<void>();
        try {
          remoteSub?.cancel();
          debugPrint(
            '🔁 [REPO] startRemote: subscribing to remote stream '
            'attempt=$attempt',
          );
          remoteSub = _remote
              .watchChatListUpdates(isReconnect: wasOffline)
              .listen(
                (update) {
                  if (cancelled) return;
                  attempt = 0;
                  wasOffline = false;
                  debugPrint(
                    '📨 [REPO] remote update received '
                    'type=${update.type} '
                    'roomId=${update.roomId ?? update.item?.roomId}',
                  );
                  _applyUpdate(update);
                  emitCurrent('remote_event');
                },
                onError: (Object e, StackTrace st) {
                  debugPrint('❌ [REPO] remote stream error: $e\n$st');
                  if (!completer.isCompleted) completer.completeError(e, st);
                },
                onDone: () {
                  debugPrint('🔁 [REPO] remote stream done');
                  if (!completer.isCompleted) completer.complete();
                },
                cancelOnError: true,
              );

          await completer.future;
        } catch (e) {
          if (cancelled) return;
          attempt++;
          wasOffline = true;
          final delay = _backoff(attempt);
          debugPrint(
            '🔄 [REPO] remote error, retrying in '
            '${delay.inSeconds}s (attempt $attempt): $e',
          );
          await Future.any([
            Future.delayed(delay),
            _connectivity.onConnected.then((_) {
              debugPrint('🌐 [REPO] network restored — reconnecting now');
              attempt = 0;
              // NOTE: wasOffline stays true so isReconnect=true is passed
              //       to the next watchChatListUpdates() call, triggering
              //       _fetchAllAndEmit to catch up on missed messages.
            }),
          ]);
        }
      }
      debugPrint('🔁 [REPO] startRemote() loop exited (cancelled=$cancelled)');
    }

    controller = StreamController<List<ChatListItemEntity>>.broadcast(
      onListen: () {
        debugPrint(
          '👁️  [REPO] watchChatList StreamController: '
          'first listener attached',
        );

        // Local ObxWatch — fires on optimistic writes (pin/mute/archive)
        localSub = _local
            .watchChatListItems(
              _currentUserId,
              includeArchived: includeArchived,
            )
            .listen(
              (items) {
                if (cancelled || controller.isClosed) return;
                debugPrint(
                  '🗄️  [REPO] local ObxWatch fired: '
                  '${items.length} items — adding to controller',
                );
                controller.add(items);
              },
              onError: (Object e, StackTrace st) {
                debugPrint('🗄️  [REPO] local watch error: $e\n$st');
              },
            );

        startRemote();
      },
      onCancel: () async {
        debugPrint('🛑 [REPO] watchChatList cancelled');
        cancelled = true;
        await localSub?.cancel();
        await remoteSub?.cancel();
      },
    );

    return controller.stream;
  }

  @override
  Future<ChatListItemEntity?> fetchChatListItem(String roomId) async {
    debugPrint('[REPO] fetchChatListItem room=$roomId');
    final model = await _remote.fetchChatListItem(roomId);
    if (model == null) return null;
    _local.saveChatListItem(model);
    return model.toEntity();
  }

  @override
  Future<void> refreshRoom(String roomId) async {
    debugPrint('[REPO] refreshRoom START room=$roomId');
    ChatListItemModel? model;
    for (int i = 0; i < 3; i++) {
      model = await _remote.fetchChatListItem(roomId);
      if (model != null) break;
      await Future.delayed(Duration(milliseconds: 300 * (i + 1)));
    }
    if (model != null) {
      _local.saveChatListItem(model);
      debugPrint('[REPO] refreshRoom SAVED room=$roomId');
    } else {
      debugPrint('[REPO] refreshRoom: still null after retries room=$roomId');
    }
  }

  @override
  Future<int> getUnreadCount() async =>
      _local.getUnreadChatsCount(_currentUserId);

  @override
  Future<ChatListItemEntity?> findDirectRoomByUserId(String otherUserId) async {
    final model = await _remote.getDirectRoomByUserId(otherUserId);
    if (model == null) return null;
    _local.saveChatListItem(model);
    return model.toEntity();
  }

  @override
  Future<void> markMessagesAsDelivered(String roomId) =>
      _remote.markMessagesAsDelivered(roomId);

  @override
  Future<void> markAllRoomsAsDelivered() async {
    final rooms = _local
        .getChatListItems(_currentUserId)
        .where(
          (item) =>
              item.unreadCount > 0 &&
              item.lastMessageSenderId != _currentUserId,
        )
        .toList();
    if (rooms.isEmpty) return;
    await Future.wait(
      rooms.map(
        (item) =>
            _remote.markMessagesAsDelivered(item.roomId).catchError((Object e) {
              debugPrint('[REPO] markDelivered failed ${item.roomId}: $e');
            }),
      ),
      eagerError: false,
    );
  }

  @override
  Future<void> pinChat(String roomId, {required bool isPinned}) =>
      _optimisticUpdate(
        localUpdate: () =>
            _local.updatePinStatus(_currentUserId, roomId, isPinned),
        remoteUpdate: () => _remote.updatePinStatus(roomId, isPinned),
        revert: () => _local.updatePinStatus(_currentUserId, roomId, !isPinned),
      );

  @override
  Future<void> archiveChat(String roomId, {required bool isArchived}) =>
      _optimisticUpdate(
        localUpdate: () =>
            _local.updateArchiveStatus(_currentUserId, roomId, isArchived),
        remoteUpdate: () => _remote.updateArchiveStatus(roomId, isArchived),
        revert: () =>
            _local.updateArchiveStatus(_currentUserId, roomId, !isArchived),
      );

  @override
  Future<void> muteChat(String roomId, {required bool isMuted}) =>
      _optimisticUpdate(
        localUpdate: () =>
            _local.updateMuteStatus(_currentUserId, roomId, isMuted),
        remoteUpdate: () => _remote.updateMuteStatus(roomId, isMuted),
        revert: () => _local.updateMuteStatus(_currentUserId, roomId, !isMuted),
      );

  @override
  Future<void> syncOnReconnect() async {
    try {
      await _fetchAndCache();
    } catch (e) {
      debugPrint('[REPO] syncOnReconnect failed: $e');
    }
  }

  @override
  void clearCache() => _local.clearChatList(_currentUserId);

  Future<List<ChatListItemEntity>> _fetchAndCache({
    ChatListCursor? cursor,
    bool includeArchived = false,
  }) async {
    final models = await _remote.fetchChatList(
      cursor: cursor,
      includeArchived: includeArchived,
    );
    _local.saveChatListItems(models);
    return models.map((m) => m.toEntity()).toList();
  }

  List<ChatListItemEntity> _cachedItems({bool includeArchived = false}) =>
      _local.getChatListItems(_currentUserId, includeArchived: includeArchived);

  void _applyUpdate(ChatListUpdateModel update) {
    debugPrint(
      '[REPO] _applyUpdate type=${update.type} '
      'room=${update.roomId ?? update.item?.roomId}',
    );
    switch (update.type) {
      case ChatListUpdateType.upsert:
        if (update.item != null) {
          _local.saveChatListItem(update.item!);
          debugPrint(
            '[REPO] _applyUpdate: saved upsert to local cache '
            'room=${update.item!.roomId} '
            'unread=${update.item!.unreadCount}',
          );
        }
      case ChatListUpdateType.delete:
        if (update.roomId != null) {
          _local.deleteChatListItem(_currentUserId, update.roomId!);
        }
    }
  }

  Future<void> _optimisticUpdate({
    required void Function() localUpdate,
    required Future<void> Function() remoteUpdate,
    required void Function() revert,
  }) async {
    localUpdate();
    try {
      await remoteUpdate();
    } catch (e) {
      revert();
      rethrow;
    }
  }

  static Duration _backoff(int attempt) {
    const base = 1;
    const max = 30;
    final seconds = (base * (1 << attempt.clamp(0, 10))).clamp(base, max);
    return Duration(seconds: seconds);
  }
}
