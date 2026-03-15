import 'dart:async';
import 'package:flutter/foundation.dart';
import 'package:sawa/features/chats/data/data_source/chats_local_data_source.dart';
import '../../../../core/services/connectivity/connectivity_service.dart';
import '../../../../core/services/storage/storage_service.dart';
import '../../../../core/utils/enums/message_status_type.dart';
import '../../../../core/utils/enums/message_type.dart';
import '../../../../core/utils/enums/message_update_type.dart';
import '../../../chats/data/data_source/chats_remote_data_source.dart';
import '../../../chats/data/mapper/chats_mapper.dart';
import '../../data/data_sources/local/conversation_local_data_source.dart';
import '../../data/data_sources/remote/conversation_remote_data_source.dart';
import '../../data/mappers/conversation_mapper.dart';
import '../../data/models/message_model/message_model.dart';
import '../../domain/entity/message_entity.dart';
import '../../domain/entity/message_metadata_entity.dart';
import '../../domain/entity/message_status_entity.dart';
import '../../domain/entity/message_update_entity.dart';
import '../../domain/repo/conversation_repo.dart';

// ── MediaUploadItem ───────────────────────────────────────────────────────────
// Passed from notifier → repo → remote data source.

class MediaUploadItem {
  final String localPath; // original local file path
  final String mediaType; // 'image' | 'video'
  // Filled in by StorageService after upload:
  final String url;
  final int sortOrder;

  const MediaUploadItem({
    required this.localPath,
    required this.mediaType,
    required this.url,
    required this.sortOrder,
  });

  // Constructor used before upload (notifier side)
  const MediaUploadItem.pending({
    required this.localPath,
    required this.mediaType,
    required this.sortOrder,
  }) : url = '';
}

// ─────────────────────────────────────────────────────────────────────────────

class ConversationRepoImpl implements ConversationRepo {
  final ConversationRemoteDataSource _remote;
  final ConversationLocalDataSource _local;
  final ChatRoomsLocalDataSource _chatListLocal;
  final ChatRoomsRemoteDataSource _chatListRemote;
  final ConnectivityService _connectivity;
  final String _currentUserId;
  final StorageService _storageService;

  static const int _pageSize = 30;

  static const Duration _postConfirmEnrichmentDelay = Duration(
    milliseconds: 700,
  );

  static const Duration _deferredStatusRetryDelay = Duration(milliseconds: 600);

  ConversationRepoImpl({
    required ConversationRemoteDataSource remoteDataSource,
    required ConversationLocalDataSource localDataSource,
    required ChatRoomsLocalDataSource chatListLocalDataSource,
    required ChatRoomsRemoteDataSource chatListRemoteDataSource,
    required ConnectivityService connectivityService,
    required String currentUserId,
    required StorageService storageService,
  }) : _remote = remoteDataSource,
       _local = localDataSource,
       _chatListLocal = chatListLocalDataSource,
       _chatListRemote = chatListRemoteDataSource,
       _connectivity = connectivityService,
       _currentUserId = currentUserId,
       _storageService = storageService;

  // ── Sync cache read ───────────────────────────────────────────────────────

  @override
  List<MessageEntity> getCachedMessages({
    required String roomId,
    int limit = _pageSize,
  }) => _local.getMessages(roomId, limit: limit);

  // ── Async reads ───────────────────────────────────────────────────────────

  @override
  Future<List<MessageEntity>> getMessages({
    required String roomId,
    int limit = _pageSize,
    bool forceRefresh = false,
    DateTime? beforeTimestamp,
  }) async {
    final hasCached = _local.hasMessagesForRoom(roomId);

    if (!forceRefresh && hasCached) {
      Future.microtask(() async {
        try {
          await _fetchAndCache(roomId: roomId, limit: limit);
        } catch (e) {
          debugPrint('ConversationRepoImpl: background fetch failed: $e');
        }
      });
      return _local.getMessages(
        roomId,
        limit: limit,
        beforeTimestamp: beforeTimestamp,
      );
    }

    try {
      return await _fetchAndCache(
        roomId: roomId,
        limit: limit,
        beforeTimestamp: beforeTimestamp,
      );
    } catch (e) {
      if (hasCached) {
        return _local.getMessages(
          roomId,
          limit: limit,
          beforeTimestamp: beforeTimestamp,
        );
      }
      rethrow;
    }
  }

  @override
  Future<List<MessageEntity>> loadMoreMessages({
    required String roomId,
    required DateTime beforeTimestamp,
    int limit = _pageSize,
  }) => _fetchAndCache(
    roomId: roomId,
    limit: limit,
    beforeTimestamp: beforeTimestamp,
  );

  @override
  Future<bool> hasMoreMessages({required String roomId}) async {
    final count = _local.getMessageCount(roomId);
    if (count < _pageSize) return false;

    final oldest = _local.getOldestMessage(roomId);
    if (oldest == null) return false;

    final result = await _remote.fetchMessages(
      roomId: roomId,
      limit: 1,
      beforeTimestamp: oldest.createdAt,
    );
    return result.isNotEmpty;
  }

  @override
  Future<List<MessageEntity>> getFailedMessages(String roomId) async =>
      _local.getFailedMessages(roomId);

  // ── Room session management ───────────────────────────────────────────────

  final Map<String, _RoomSession> _sessions = {};

  _RoomSession _ensureSession(String roomId) {
    return _sessions.putIfAbsent(roomId, () {
      final session = _RoomSession(
        roomId: roomId,
        remote: _remote,
        local: _local,
        chatListLocal: _chatListLocal,
        chatListRemote: _chatListRemote,
        connectivity: _connectivity,
      );
      session.onDisposed = () => _sessions.remove(roomId);
      return session;
    });
  }

  // ── Realtime ──────────────────────────────────────────────────────────────

  @override
  Stream<List<MessageEntity>> watchMessages(String roomId) =>
      _ensureSession(roomId).watchMessageList();

  @override
  Stream<MessageUpdateEntity> watchMessageUpdates(String roomId) =>
      _ensureSession(roomId).watchMessageUpdates();

  @override
  Stream<MessageStatusEntity> watchMessageStatuses(String roomId) =>
      _ensureSession(roomId).watchMessageStatuses();

  // ── Send text / audio / file ──────────────────────────────────────────────

  @override
  Future<MessageEntity> sendMessage({
    required String tempId,
    required String content,
    required MessageType type,
    String? roomId,
    String? receiverId,
    required MessageMetadata metadata,
    String? replyToId,
  }) async {
    String finalContent = content;
    Map<String, dynamic> finalMetadata = Map<String, dynamic>.from(
      metadata.toMap(),
    );

    // ── 1. Save optimistic message FIRST (UI shows "sending…" immediately) ──
    final optimisticModel = MessageModel(
      id: tempId,
      roomId: roomId ?? '',
      senderId: _currentUserId,
      content: finalContent,
      type: type,
      replyToId: replyToId,
      metadata: finalMetadata,
      isDeleted: false,
      createdAt: DateTime.now(),
      messageStatus: const [],
      messageReactions: const [],
    );
    _local.saveOptimisticMessage(optimisticModel, tempId);

    // ── 2. Upload binary assets (audio / file) ──────────────────────────────
    if (type == MessageType.audio) {
      final remoteUrl = await _storageService.uploadVoiceNote(content);
      if (remoteUrl == null) {
        _local.markMessageAsFailed(tempId);
        throw Exception('Failed to upload voice note to Supabase Storage');
      }
      finalContent = remoteUrl;
    }

    if (type == MessageType.file) {
      // Preserve original local path in metadata so the file can be opened
      // offline later (even after content is replaced with the remote URL).
      finalMetadata['localFilePath'] = content;

      final remoteUrl = await _storageService.uploadFile(content);
      if (remoteUrl == null) {
        _local.markMessageAsFailed(tempId);
        throw Exception('Failed to upload file to Supabase Storage');
      }
      finalContent = remoteUrl;
    }

    // ── 3. Send via RPC ─────────────────────────────────────────────────────
    try {
      // Don't send localFilePath to the server — it's a device-only field.
      final serverMetadata = Map<String, dynamic>.from(finalMetadata)
        ..remove('localFilePath');

      final sent = await _remote.sendMessage(
        content: finalContent,
        type: type.name,
        roomId: roomId,
        receiverId: receiverId,
        metadata: serverMetadata,
        replyToId: replyToId,
      );

      // Enrich the confirmed message with the local file path so it persists
      // in ObjectBox and the file can be opened offline forever.
      MessageModel enrichedSent = sent;
      if (type == MessageType.file &&
          finalMetadata.containsKey('localFilePath')) {
        final enrichedMeta = Map<String, dynamic>.from(sent.metadata ?? {});
        enrichedMeta['localFilePath'] = finalMetadata['localFilePath'];
        enrichedSent = sent.copyWith(metadata: enrichedMeta);
      }

      _local.confirmOptimisticMessage(tempId, enrichedSent);
      unawaited(_schedulePostConfirmEnrichment(sent.id));

      if (sent.roomId.isNotEmpty) {
        unawaited(_updateChatListLastMessage(roomId: sent.roomId, model: sent));
      }

      return sent.toEntity();
    } catch (e) {
      _local.markMessageAsFailed(tempId);
      rethrow;
    }
  }

  // ── Send media message (images + videos → one bubble) ─────────────────────

  @override
  Future<MessageEntity> sendMediaMessage({
    required String tempId,
    required List<MediaUploadItem> mediaItems,
    String? roomId,
    String? receiverId,
    String? caption,
    String? replyToId,
  }) async {
    // Step 1: Upload all files to Storage in parallel.
    // Uploads are idempotent and order-independent — safe to parallelise.
    final List<MediaUploadItem> uploaded = await Future.wait(
      mediaItems.asMap().entries.map((entry) async {
        final i = entry.key;
        final item = entry.value;
        final url = await _storageService.uploadMedia(
          item.localPath,
          item.mediaType,
        );
        if (url == null) {
          throw Exception(
            'Failed to upload ${item.mediaType} to Supabase Storage',
          );
        }
        return MediaUploadItem(
          localPath: item.localPath,
          mediaType: item.mediaType,
          url: url,
          sortOrder: i,
        );
      }),
    );

    // Step 2: One RPC — inserts message + all media rows in one transaction.
    try {
      final sent = await _remote.sendMediaMessage(
        roomId: roomId,
        receiverId: receiverId,
        mediaItems: uploaded,
        caption: caption,
        replyToId: replyToId,
      );

      final enrichedMediaItems = sent.mediaItems.map((m) {
        final uploadItem = uploaded
            .where((u) => u.sortOrder == m.sortOrder)
            .firstOrNull;
        return m.copyWith(localPath: uploadItem?.localPath);
      }).toList();

      final sentEnriched = sent.copyWith(mediaItems: enrichedMediaItems);

      _local.confirmOptimisticMessage(tempId, sentEnriched);
      unawaited(_schedulePostConfirmEnrichment(sent.id));

      if (sent.roomId.isNotEmpty) {
        unawaited(_updateChatListLastMessage(roomId: sent.roomId, model: sent));
      }

      return sent.toEntity();
    } catch (e) {
      _local.markMessageAsFailed(tempId);
      rethrow;
    }
  }

  // ── Post-confirm enrichment ───────────────────────────────────────────────

  Future<void> _schedulePostConfirmEnrichment(String messageId) async {
    await Future.delayed(_postConfirmEnrichmentDelay);
    try {
      final enriched = await _remote.fetchSingleMessage(messageId);
      debugPrint(
        'ENRICHED statuses: ${enriched.messageStatus.map((s) => '${s.userId}:${s.status}')}',
      );

      // Preserve device-local fields that the server doesn't know about.
      // For file messages, localFilePath in metadata must survive re-fetch.
      MessageModel toSave = enriched;
      if (enriched.type == MessageType.file) {
        final existing = _local.getMessage(messageId);
        if (existing != null) {
          final existingMeta = existing.metadata;
          if (existingMeta is FileMetadata &&
              existingMeta.localFilePath != null) {
            final mergedMeta = Map<String, dynamic>.from(
              enriched.metadata ?? {},
            );
            mergedMeta['localFilePath'] = existingMeta.localFilePath;
            toSave = enriched.copyWith(metadata: mergedMeta);
          }
        }
      }

      _local.saveMessage(toSave);
    } catch (e) {
      debugPrint(
        'ConversationRepoImpl: post-confirm enrichment failed for $messageId: $e',
      );
    }
  }

  // ── Retry ─────────────────────────────────────────────────────────────────

  @override
  Future<MessageEntity> retryMessage(String optimisticId) async {
    final failed = _local.getMessage(optimisticId);
    if (failed == null) {
      throw StateError(
        'ConversationRepoImpl.retryMessage: '
        'message "$optimisticId" not found in local cache',
      );
    }

    _local.retryMessage(optimisticId);

    try {
      final sent = await _remote.sendMessage(
        content: failed.content,
        type: failed.type.name,
        roomId: failed.roomId.isEmpty ? null : failed.roomId,
        metadata: failed.metadata.toMap(),
        replyToId: failed.replyToId,
      );

      _local.confirmOptimisticMessage(optimisticId, sent);
      unawaited(_schedulePostConfirmEnrichment(sent.id));

      if (sent.roomId.isNotEmpty) {
        unawaited(_updateChatListLastMessage(roomId: sent.roomId, model: sent));
      }

      return sent.toEntity();
    } catch (e) {
      _local.markMessageAsFailed(optimisticId);
      rethrow;
    }
  }

  // ── Mark as read ──────────────────────────────────────────────────────────

  @override
  Future<void> markRoomAsRead({
    required String roomId,
    String? lastMessageId,
  }) async {
    final messageId = lastMessageId ?? _local.getLatestMessage(roomId)?.id;
    debugPrint(
      'REPO mark_room_as_read: roomId=$roomId, resolvedMessageId=$messageId',
    );
    if (messageId == null) {
      debugPrint('REPO mark_room_as_read: SKIPPED — no messageId');
      return;
    }
    try {
      await _remote.markRoomAsRead(roomId: roomId, lastMessageId: messageId);
      debugPrint(
        'REPO mark_room_as_read: RPC SUCCESS for messageId=$messageId',
      );
    } catch (e) {
      debugPrint('REPO mark_room_as_read: RPC FAILED: $e');
      rethrow;
    }
  }

  @override
  Future<void> markMessagesAsDelivered(String roomId) async {
    debugPrint('REPO mark_messages_as_delivered: roomId=$roomId');
    try {
      await _remote.markMessagesAsDelivered(roomId);
      debugPrint('REPO mark_messages_as_delivered: RPC SUCCESS');
    } catch (e) {
      debugPrint('REPO mark_messages_as_delivered: RPC FAILED: $e');
      rethrow;
    }
  }

  // ── Sync & cache ──────────────────────────────────────────────────────────

  @override
  Future<void> syncOfflineChanges(String roomId) async {
    debugPrint(
      'REPO syncOfflineChanges: roomId=$roomId, currentUser=$_currentUserId',
    );
    try {
      final pendingDelivered = _local.getPendingStatusMessageIds(
        roomId,
        _currentUserId,
        targetStatus: MessageStatusType.delivered,
      );
      if (pendingDelivered.isNotEmpty) {
        await _remote.syncMessageStatuses(
          roomId: roomId,
          messageIds: pendingDelivered,
          status: MessageStatusType.delivered,
        );
      }

      final failedMessages = _local.getFailedMessages(roomId);
      for (final message in failedMessages) {
        try {
          await retryMessage(message.id);
        } catch (e) {
          debugPrint(
            'REPO syncOfflineChanges: retry failed for ${message.id}: $e',
          );
        }
      }

      await _fetchAndCache(roomId: roomId, limit: _pageSize);
    } catch (e) {
      debugPrint('REPO syncOfflineChanges: FAILED: $e');
    }
  }

  @override
  void clearRoomCache(String roomId) => _local.clearRoomMessages(roomId);

  // ── Private helpers ───────────────────────────────────────────────────────

  Future<void> _updateChatListLastMessage({
    required String roomId,
    required MessageModel model,
  }) async {
    final existing = _chatListLocal.getChatListItem(_currentUserId, roomId);

    if (existing != null) {
      _chatListLocal.saveChatListItem(
        existing
            .copyWith(
              lastMessageId: model.id,
              lastMessageContent: model.content,
              lastMessageType: model.type,
              lastMessageAt: model.createdAt,
              lastMessageSenderId: model.senderId,
              lastMessageDeleted: model.isDeleted,
              updatedAt: DateTime.now(),
              unreadCount: 0,
            )
            .toModel(),
      );
    } else {
      try {
        final chatItem = await _chatListRemote.fetchChatListItem(roomId);
        if (chatItem != null) _chatListLocal.saveChatListItem(chatItem);
      } catch (e) {
        debugPrint(
          'ConversationRepoImpl: failed to fetch new chat list item '
          'for room $roomId: $e',
        );
      }
    }
  }

  Future<List<MessageEntity>> _fetchAndCache({
    required String roomId,
    int limit = _pageSize,
    DateTime? beforeTimestamp,
  }) async {
    debugPrint(
      'REPO _fetchAndCache: roomId=$roomId, limit=$limit, before=$beforeTimestamp',
    );
    final models = await _remote.fetchMessages(
      roomId: roomId,
      limit: limit,
      beforeTimestamp: beforeTimestamp,
    );
    debugPrint('REPO _fetchAndCache: got ${models.length} messages');
    _local.saveMessages(models);
    return models.map((m) => m.toEntity()).toList();
  }

  static Duration _backoff(int attempt) {
    const base = 5;
    const max = 60;
    final seconds = (base * (1 << attempt.clamp(0, 10))).clamp(base, max);
    return Duration(seconds: seconds);
  }
}

// ── _RoomSession ──────────────────────────────────────────────────────────────

class _RoomSession {
  final String roomId;
  final ConversationRemoteDataSource remote;
  final ConversationLocalDataSource local;
  final ChatRoomsLocalDataSource chatListLocal;
  final ChatRoomsRemoteDataSource chatListRemote;
  final ConnectivityService connectivity;

  void Function()? onDisposed;

  final StreamController<List<MessageEntity>> _messageListController =
      StreamController<List<MessageEntity>>.broadcast();
  final StreamController<MessageUpdateEntity> _messageUpdateController =
      StreamController<MessageUpdateEntity>.broadcast();
  final StreamController<MessageStatusEntity> _messageStatusController =
      StreamController<MessageStatusEntity>.broadcast();

  int _listenerCount = 0;

  StreamSubscription? _remoteMessagesSub;
  StreamSubscription? _remoteStatusesSub;
  StreamSubscription<List<MessageEntity>>? _localListSub;

  bool _isStarted = false;
  bool _isDisposed = false;

  _RoomSession({
    required this.roomId,
    required this.remote,
    required this.local,
    required this.chatListLocal,
    required this.chatListRemote,
    required this.connectivity,
  });

  Stream<List<MessageEntity>> watchMessageList() =>
      _messageListController.stream.withLifecycleCallbacks(
        onListen: _onListenerAdded,
        onCancel: _onListenerRemoved,
      );

  Stream<MessageUpdateEntity> watchMessageUpdates() =>
      _messageUpdateController.stream.withLifecycleCallbacks(
        onListen: _onListenerAdded,
        onCancel: _onListenerRemoved,
      );

  Stream<MessageStatusEntity> watchMessageStatuses() =>
      _messageStatusController.stream.withLifecycleCallbacks(
        onListen: _onListenerAdded,
        onCancel: _onListenerRemoved,
      );

  void _onListenerAdded() {
    _listenerCount++;
    if (!_isStarted) _start();
  }

  void _onListenerRemoved() {
    _listenerCount = (_listenerCount - 1).clamp(0, 1 << 30);
    if (_listenerCount == 0) _dispose();
  }

  void _start() {
    if (_isStarted || _isDisposed) return;
    _isStarted = true;

    _localListSub = local.watchMessages(roomId).listen(
      (messages) {
        if (!_isDisposed && !_messageListController.isClosed) {
          _messageListController.add(messages);
        }
      },
      onError: (Object e) => debugPrint('_RoomSession: local watch error: $e'),
    );

    _startRemoteMessagesLoop();
    _startRemoteStatusesLoop();
  }

  void _startRemoteMessagesLoop() {
    int attempt = 0;

    Future<void> runLoop() async {
      while (!_isDisposed) {
        try {
          await for (final update in remote.watchMessages(roomId)) {
            if (_isDisposed) return;
            attempt = 0;

            try {
              switch (update.type) {
                case MessageUpdateType.insert:
                case MessageUpdateType.update:
                  local.saveMessage(update.message);
                  break;
                case MessageUpdateType.delete:
                  local.softDeleteMessage(update.message.id);
                  break;
              }
            } catch (e, st) {
              debugPrint('_RoomSession: applyMessageUpdate error: $e\n$st');
            }

            if (!_isDisposed && !_messageUpdateController.isClosed) {
              try {
                _messageUpdateController.add(
                  MessageUpdateEntity(
                    type: update.type,
                    message: update.message.toEntity(),
                  ),
                );
              } catch (e) {
                debugPrint('_RoomSession: messageUpdate emit error: $e');
              }
            }
          }
          break;
        } catch (e) {
          if (_isDisposed) return;
          attempt++;
          final delay = ConversationRepoImpl._backoff(attempt);
          debugPrint(
            '_RoomSession: messages stream disconnected '
            '(attempt $attempt), retrying in ${delay.inSeconds}s: $e',
          );
          await Future.any([
            Future.delayed(delay),
            connectivity.onConnected.then((_) => attempt = 0),
          ]);
        }
      }
    }

    _remoteMessagesSub = runLoop().asStream().listen(
      (_) {},
      onError: (Object e) =>
          debugPrint('_RoomSession: remote messages loop error: $e'),
    );
  }

  void _startRemoteStatusesLoop() {
    int attempt = 0;
    final Set<String> inFlight = {};

    Future<void> runLoop() async {
      while (!_isDisposed) {
        try {
          await for (final status in remote.watchMessageStatuses(roomId)) {
            if (_isDisposed) return;
            attempt = 0;

            try {
              final applied = local.updateMessageStatus(status);
              if (!applied) {
                final messageId = status.messageId;
                if (!inFlight.contains(messageId)) {
                  inFlight.add(messageId);
                  unawaited(() async {
                    try {
                      await Future.delayed(
                        ConversationRepoImpl._deferredStatusRetryDelay,
                      );
                      if (_isDisposed) return;
                      final retried = local.updateMessageStatus(status);
                      if (retried) return;
                      debugPrint(
                        '_RoomSession: status retry failed for $messageId, '
                        'falling back to full fetch',
                      );
                      final fetched = await remote.fetchSingleMessage(
                        messageId,
                      );
                      local.saveMessage(fetched);
                    } catch (e, st) {
                      debugPrint(
                        '_RoomSession: deferred status handler failed '
                        'for $messageId: $e\n$st',
                      );
                    } finally {
                      inFlight.remove(messageId);
                    }
                  }());
                }
              }
            } catch (e, st) {
              debugPrint('_RoomSession: updateMessageStatus error: $e\n$st');
            }

            if (!_isDisposed && !_messageStatusController.isClosed) {
              try {
                _messageStatusController.add(status.toEntity());
              } catch (e) {
                debugPrint('_RoomSession: status emit error: $e');
              }
            }
          }
          break;
        } catch (e) {
          if (_isDisposed) return;
          attempt++;
          final delay = ConversationRepoImpl._backoff(attempt);
          await Future.any([
            Future.delayed(delay),
            connectivity.onConnected.then((_) => attempt = 0),
          ]);
        }
      }
    }

    _remoteStatusesSub = runLoop().asStream().listen(
      (_) {},
      onError: (Object e) =>
          debugPrint('_RoomSession: remote statuses loop error: $e'),
    );
  }

  void _dispose() {
    if (_isDisposed) return;
    _isDisposed = true;
    try {
      _remoteMessagesSub?.cancel();
    } catch (_) {}
    try {
      _remoteStatusesSub?.cancel();
    } catch (_) {}
    try {
      _localListSub?.cancel();
    } catch (_) {}
    try {
      if (!_messageListController.isClosed) _messageListController.close();
    } catch (_) {}
    try {
      if (!_messageUpdateController.isClosed) _messageUpdateController.close();
    } catch (_) {}
    try {
      if (!_messageStatusController.isClosed) _messageStatusController.close();
    } catch (_) {}
    try {
      onDisposed?.call();
    } catch (_) {}
  }
}

extension _StreamLifecycleExtension<T> on Stream<T> {
  Stream<T> withLifecycleCallbacks({
    required void Function() onListen,
    required void Function() onCancel,
  }) {
    late StreamController<T> controller;
    StreamSubscription<T>? sub;
    controller = StreamController<T>.broadcast(
      onListen: () {
        onListen();
        sub = listen(
          (event) {
            if (!controller.isClosed) controller.add(event);
          },
          onError: (Object error, StackTrace st) {
            if (!controller.isClosed) controller.addError(error, st);
          },
          onDone: () {
            try {
              if (!controller.isClosed) controller.close();
            } catch (_) {}
          },
          cancelOnError: false,
        );
      },
      onCancel: () {
        try {
          sub?.cancel();
        } catch (_) {}
        sub = null;
        onCancel();
      },
    );
    return controller.stream;
  }
}
