import 'dart:async';
import 'package:flutter/foundation.dart';
import 'package:flutter_riverpod/legacy.dart';
import '../../../../../core/services/connectivity/connectivity_service.dart';
import '../../../../../core/utils/enums/message_status_type.dart';
import '../../../../../core/utils/enums/message_type.dart';
import '../../../../../core/utils/functions/get_friendly_failure.dart';
import '../../../data/repo_impl/conversation_repo_impl.dart';
import '../../../domain/entity/attachment_entity.dart';
import '../../../domain/entity/message_entity.dart';
import '../../../domain/entity/message_metadata_entity.dart';
import '../../../domain/entity/message_status_entity.dart';
import '../../../domain/repo/conversation_repo.dart';
import '../../args/conversation_args.dart';
import 'conversation_state.dart';

class ConversationNotifier extends StateNotifier<ConversationState> {
  final ConversationRepo _repo;
  final ConnectivityService _connectivity;
  final String _currentUserId;
  final ConversationArgs _args;

  String get currentUserId => _currentUserId;

  String? _roomId;
  String? get _receiverId => _args.otherUserId;

  StreamSubscription<List<MessageEntity>>? _messageSub;
  StreamSubscription<bool>? _connectivitySub;

  final List<_PendingMessage> _pendingQueue = [];

  bool _isFlushing = false;
  bool _isReconnecting = false;
  bool _hasCompletedInit = false;

  static const int _pageSize = 30;

  String? _lastSeenNonOptimisticMessageId;

  ConversationNotifier({
    required ConversationRepo repo,
    required ConnectivityService connectivityService,
    required String currentUserId,
    required ConversationArgs args,
  }) : _repo = repo,
       _connectivity = connectivityService,
       _currentUserId = currentUserId,
       _args = args,
       _roomId = args.roomId,
       super(ConversationState(roomId: args.roomId)) {
    _init();
    _watchConnectivity();
  }

  // ── Init ──────────────────────────────────────────────────────────────────

  Future<void> _init() async {
    if (_roomId == null) {
      state = state.copyWith(isLoading: false, isRoomReady: false);
      return;
    }

    // Yield control so the Navigator.push animation can finish before we
    // block the main thread with heavy synchronous database queries and paints.
    await Future.delayed(const Duration(milliseconds: 150));

    final cached = _repo.getCachedMessages(roomId: _roomId!, limit: _pageSize);
    if (cached.isNotEmpty) {
      state = state.copyWith(
        messages: cached,
        isLoading: false,
        isRefreshing: true,
        isRoomReady: true,
        hasMore: cached.length >= _pageSize,
        roomId: _roomId,
      );
      _lastSeenNonOptimisticMessageId = cached
          .firstWhereOrNull((m) => !m.isOptimistic)
          ?.id;
    }

    _recoverPendingMessages(cached);
    _subscribeToMessages();

    _hasCompletedInit = true;
    unawaited(_syncNetworkData());
  }

  Future<void> _syncNetworkData() async {
    if (!mounted || _roomId == null) return;

    final isOnline = await _connectivity.isConnected;
    if (isOnline) {
      try {
        await _repo.markMessagesAsDelivered(_roomId!);
      } catch (e) {
        debugPrint('ConversationNotifier: markMessagesAsDelivered failed: $e');
      }
    }

    try {
      final fresh = await _repo.getMessages(
        roomId: _roomId!,
        limit: _pageSize,
        forceRefresh: true,
      );

      if (!mounted) return;

      if (fresh.isNotEmpty) {
        final latestNonOptimistic = fresh.firstWhereOrNull(
          (m) => !m.isOptimistic,
        );
        if (latestNonOptimistic != null) {
          _lastSeenNonOptimisticMessageId = latestNonOptimistic.id;
          if (isOnline) {
            try {
              await _repo.markRoomAsRead(
                roomId: _roomId!,
                lastMessageId: latestNonOptimistic.id,
              );
            } catch (e) {
              debugPrint('ConversationNotifier: markRoomAsRead failed: $e');
            }
          }
        }
      }

      state = state.copyWith(
        isLoading: false,
        isRefreshing: false,
        isRoomReady: true,
        hasMore: fresh.length >= _pageSize,
        roomId: _roomId,
      );
    } catch (e) {
      if (!mounted) return;
      state = state.copyWith(
        isLoading: false,
        isRefreshing: false,
        error: state.messages.isEmpty ? getFriendlyFailure(e).errMessage : null,
      );
    }
  }

  // ── Realtime subscription ─────────────────────────────────────────────────

  void _subscribeToMessages() {
    if (_roomId == null) return;
    final oldSub = _messageSub;
    _messageSub = _repo
        .watchMessages(_roomId!)
        .listen(
          (incomingMessages) {
            if (!mounted) return;

            final incomingIds = {for (final m in incomingMessages) m.id};
            final paginatedTail = state.messages
                .where((m) => !incomingIds.contains(m.id) && !m.isOptimistic)
                .toList();

            final merged = [
              ..._mergeMessagesPreservingInstances(incomingMessages),
              ...paginatedTail,
            ];
            state = state.copyWith(messages: merged);

            if (state.isRoomReady) {
              final latestNonOptimistic = merged.firstWhereOrNull(
                (m) => !m.isOptimistic,
              );
              final latestId = latestNonOptimistic?.id;
              if (latestId != null &&
                  latestId != _lastSeenNonOptimisticMessageId) {
                _lastSeenNonOptimisticMessageId = latestId;
                if (latestNonOptimistic!.senderId != _currentUserId) {
                  unawaited(_markAsReadSafe());
                }
              }
            }
          },
          onError: (Object e) =>
              debugPrint('ConversationNotifier: message watch error: $e'),
          cancelOnError: false,
        );
    oldSub?.cancel();
  }

  // ── Connectivity ──────────────────────────────────────────────────────────

  void _watchConnectivity() {
    _connectivitySub = _connectivity.connectivityStream.listen((isConnected) {
      if (!isConnected || !mounted || !_hasCompletedInit) return;

      if (_roomId != null) {
        _subscribeToMessages();
        unawaited(_handleReconnect());
      } else {
        if (_pendingQueue.isNotEmpty) {
          unawaited(_flushPendingQueue());
        }
      }
    });
  }

  Future<void> _handleReconnect() async {
    if (_isReconnecting) return;
    _isReconnecting = true;
    try {
      if (!mounted) return;
      await _syncOnReconnect();
      if (!mounted) return;

      if (_roomId != null && _pendingQueue.isNotEmpty) {
        final stillFailed = await _repo.getFailedMessages(_roomId!);
        if (!mounted) return;
        final stillFailedIds = stillFailed.map((m) => m.id).toSet();
        _pendingQueue.removeWhere((p) => !stillFailedIds.contains(p.tempId));
      }

      if (_pendingQueue.isNotEmpty) unawaited(_flushPendingQueue());
      if (!mounted) return;
      await _fetchMissedMessages();
    } finally {
      _isReconnecting = false;
    }
  }

  Future<void> _syncOnReconnect() async {
    if (_roomId == null) return;
    try {
      await _repo.markMessagesAsDelivered(_roomId!);
    } catch (e) {
      debugPrint('SYNC_RECONNECT: markMessagesAsDelivered failed: $e');
    }
    try {
      await _repo.syncOfflineChanges(_roomId!);
    } catch (e) {
      debugPrint('SYNC_RECONNECT: syncOfflineChanges failed: $e');
    }
  }

  Future<void> _fetchMissedMessages() async {
    if (_roomId == null || !mounted) return;
    state = state.copyWith(isRefreshing: true);
    try {
      final fresh = await _repo.getMessages(
        roomId: _roomId!,
        limit: _pageSize,
        forceRefresh: true,
      );

      if (!mounted) return;

      if (fresh.isNotEmpty) {
        final merged = _mergeMessagesPreservingInstances(fresh);
        state = state.copyWith(
          messages: merged,
          isRefreshing: false,
          hasMore: fresh.length >= _pageSize,
        );
      } else {
        state = state.copyWith(
          isRefreshing: false,
          hasMore: fresh.length >= _pageSize,
        );
      }

      final latestFromOther = fresh.firstWhereOrNull(
        (m) => !m.isOptimistic && m.senderId != _currentUserId,
      );
      final latestFresh = fresh.firstWhereOrNull((m) => !m.isOptimistic);
      if (latestFresh != null) {
        _lastSeenNonOptimisticMessageId = latestFresh.id;
      }
      if (latestFromOther != null && mounted) {
        try {
          await _repo.markRoomAsRead(
            roomId: _roomId!,
            lastMessageId: latestFromOther.id,
          );
        } catch (e) {
          debugPrint('FETCH_MISSED: markRoomAsRead failed: $e');
        }
      }
    } catch (e) {
      if (mounted) {
        state = state.copyWith(isRefreshing: false);
      }
      debugPrint('FETCH_MISSED: failed: $e');
    }
  }

  Future<void> _flushPendingQueue() async {
    if (_isFlushing) return;
    _isFlushing = true;
    try {
      while (_pendingQueue.isNotEmpty) {
        if (!mounted) return;
        final pending = _pendingQueue.first;

        try {
          if (pending.type == MessageType.media &&
              pending.mediaAttachments != null) {
            // Re-upload and re-send the whole media message
            await _sendMediaMessageInternal(
              tempId: pending.tempId,
              mediaAttachments: pending.mediaAttachments!,
              caption: pending.caption,
            );
          } else {
            final sent = await _repo.sendMessage(
              tempId: pending.tempId,
              content: pending.content,
              type: pending.type,
              roomId: _roomId,
              receiverId: _receiverId,
              metadata: pending.metadata,
              replyToId: pending.replyToId,
            );
            if (_roomId == null) {
              _roomId = sent.roomId;
              state = state.copyWith(roomId: _roomId, isRoomReady: true);
              _subscribeToMessages();
            }
          }
          _pendingQueue.removeAt(0);
        } catch (e) {
          debugPrint('FLUSH: FAILED for ${pending.tempId}: $e');
          break;
        }
      }
    } finally {
      _isFlushing = false;
    }
  }

  void _recoverPendingMessages(List<MessageEntity> loadedMessages) {
    final orphaned = loadedMessages.where((m) => m.isOptimistic).toList()
      ..sort((a, b) => a.createdAt.compareTo(b.createdAt));

    if (orphaned.isEmpty) return;

    for (final msg in orphaned) {
      if (_pendingQueue.any((p) => p.tempId == msg.id)) continue;
      _pendingQueue.add(
        _PendingMessage(
          tempId: msg.id,
          content: msg.content,
          type: msg.type,
          metadata: msg.metadata,
          replyToId: msg.replyToId,
        ),
      );
    }

    _connectivity.isConnected.then((online) {
      if (online && mounted) unawaited(_flushPendingQueue());
    });
  }

  // ── Send text / audio / file ──────────────────────────────────────────────

  Future<void> sendMessage({
    required String content,
    required MessageType type,
    required MessageMetadata metadata,
    String? replyToId,
  }) async {
    state = state.copyWith(sendError: null);

    final tempId = 'temp_${DateTime.now().millisecondsSinceEpoch}';
    final isNewChat = _roomId == null;

    if (isNewChat) {
      final optimistic = MessageEntity(
        id: tempId,
        roomId: 'pending',
        senderId: _currentUserId,
        content: content,
        type: type,
        createdAt: DateTime.now(),
        isDeleted: false,
        metadata: metadata,
        replyToId: replyToId,
        messageStatus: [
          _statusEntity(messageId: tempId, status: MessageStatusType.sending),
        ],
      );
      state = state.copyWith(messages: [optimistic, ...state.messages]);
    }

    try {
      final sent = await _repo.sendMessage(
        tempId: tempId,
        content: content,
        type: type,
        roomId: _roomId,
        receiverId: isNewChat ? _receiverId : null,
        metadata: metadata,
        replyToId: replyToId,
      );

      if (isNewChat) {
        _roomId = sent.roomId;
        state = state.copyWith(
          roomId: _roomId,
          isRoomReady: true,
          messages: [sent, ...state.messages.where((m) => m.id != tempId)],
        );
        _subscribeToMessages();
      }
    } catch (e) {
      if (isNewChat) {
        state = state.copyWith(
          messages: state.messages
              .map(
                (m) => m.id == tempId
                    ? m.copyWith(
                        messageStatus: [
                          _statusEntity(
                            messageId: tempId,
                            status: MessageStatusType.failed,
                          ),
                        ],
                      )
                    : m,
              )
              .toList(),
        );
      }

      final isOnline = await _connectivity.isConnected;
      if (!isOnline) {
        _pendingQueue.add(
          _PendingMessage(
            tempId: tempId,
            content: content,
            type: type,
            metadata: metadata,
            replyToId: replyToId,
          ),
        );
        return;
      }
      state = state.copyWith(sendError: getFriendlyFailure(e).errMessage);
    }
  }

  // ── Send media (images + videos → one bubble) ─────────────────────────────

  Future<void> sendMediaMessage({
    required List<Attachment> mediaAttachments,
    String? caption,
    required String tempId,
  }) async {
    state = state.copyWith(sendError: null);

    try {
      await _sendMediaMessageInternal(
        tempId: tempId,
        mediaAttachments: mediaAttachments,
        caption: caption,
      );
    } catch (e) {
      final isOnline = await _connectivity.isConnected;
      if (!isOnline) {
        _pendingQueue.add(
          _PendingMessage(
            tempId: tempId,
            content: caption ?? '',
            type: MessageType.media,
            metadata: EmptyMetadata(),
            mediaAttachments: mediaAttachments,
            caption: caption,
          ),
        );
        return;
      }
      state = state.copyWith(sendError: getFriendlyFailure(e).errMessage);
    }
  }

  Future<void> _sendMediaMessageInternal({
    required String tempId,
    required List<Attachment> mediaAttachments,
    String? caption,
  }) async {
    final isNewChat = _roomId == null;

    final mediaItems = mediaAttachments.asMap().entries.map((entry) {
      final i = entry.key;
      final a = entry.value;
      final record = switch (a) {
        ImageAttachment(:final file) => (path: file.path, type: 'image'),
        VideoAttachment(:final file) => (path: file.path, type: 'video'),
        _ => throw StateError('unreachable'),
      };
      return MediaUploadItem.pending(
        localPath: record.path,
        mediaType: record.type,
        sortOrder: i,
      );
    }).toList();

    final sent = await _repo.sendMediaMessage(
      tempId: tempId,
      mediaItems: mediaItems,
      roomId: _roomId,
      receiverId: isNewChat ? _receiverId : null,
      caption: caption,
    );

    if (isNewChat) {
      _roomId = sent.roomId;
      state = state.copyWith(
        roomId: _roomId,
        isRoomReady: true,
        messages: [sent, ...state.messages.where((m) => m.id != tempId)],
      );
      _subscribeToMessages();
    }
  }

  // ── Send file (document — one bubble per file) ────────────────────────────

  Future<void> sendFileMessage({required DocumentAttachment attachment}) async {
    state = state.copyWith(sendError: null);

    final tempId = 'temp_${DateTime.now().millisecondsSinceEpoch}';
    final isNewChat = _roomId == null;
    final meta = FileMetadata(
      fileName: attachment.fileName,
      fileSize: attachment.fileSize,
      mimeType: attachment.mimeType,
      localFilePath: attachment.file.path,
    );

    final optimistic = MessageEntity(
      id: tempId,
      roomId: _roomId ?? 'pending',
      senderId: _currentUserId,
      content: attachment.file.path,
      type: MessageType.file,
      metadata: meta,
      isDeleted: false,
      createdAt: DateTime.now(),
      messageStatus: [
        _statusEntity(messageId: tempId, status: MessageStatusType.sending),
      ],
    );

    // Always show optimistic immediately — for existing rooms the ObjectBox
    // watch will later merge/replace it, which is harmless.
    state = state.copyWith(messages: [optimistic, ...state.messages]);

    try {
      final sent = await _repo.sendMessage(
        tempId: tempId,
        content: attachment.file.path, // repo uploads and replaces with URL
        type: MessageType.file,
        roomId: _roomId,
        receiverId: isNewChat ? _receiverId : null,
        metadata: meta,
      );

      if (isNewChat) {
        _roomId = sent.roomId;
        state = state.copyWith(
          roomId: _roomId,
          isRoomReady: true,
          messages: [sent, ...state.messages.where((m) => m.id != tempId)],
        );
        _subscribeToMessages();
      }
    } catch (e) {
      state = state.copyWith(
        messages: state.messages
            .map(
              (m) => m.id == tempId
                  ? m.copyWith(
                      messageStatus: [
                        _statusEntity(
                          messageId: tempId,
                          status: MessageStatusType.failed,
                        ),
                      ],
                    )
                  : m,
            )
            .toList(),
      );

      final isOnline = await _connectivity.isConnected;
      if (!isOnline) {
        _pendingQueue.add(
          _PendingMessage(
            tempId: tempId,
            content: attachment.file.path,
            type: MessageType.file,
            metadata: meta,
            fileAttachment: attachment,
          ),
        );
        return;
      }
      state = state.copyWith(sendError: getFriendlyFailure(e).errMessage);
    }
  }

  // ── Retry ─────────────────────────────────────────────────────────────────

  Future<void> retryMessage(String messageId) async {
    state = state.copyWith(sendError: null);
    final isNewChat = _roomId == null;

    if (isNewChat) {
      state = state.copyWith(
        messages: state.messages
            .map(
              (m) => m.id == messageId
                  ? m.copyWith(
                      messageStatus: [
                        _statusEntity(
                          messageId: messageId,
                          status: MessageStatusType.sending,
                        ),
                      ],
                    )
                  : m,
            )
            .toList(),
      );
    }

    try {
      final sent = await _repo.retryMessage(messageId);

      if (isNewChat) {
        _roomId = sent.roomId;
        state = state.copyWith(
          roomId: _roomId,
          isRoomReady: true,
          messages: [sent, ...state.messages.where((m) => m.id != messageId)],
        );
        _subscribeToMessages();
      }
    } catch (e) {
      if (isNewChat) {
        state = state.copyWith(
          messages: state.messages
              .map(
                (m) => m.id == messageId
                    ? m.copyWith(
                        messageStatus: [
                          _statusEntity(
                            messageId: messageId,
                            status: MessageStatusType.failed,
                          ),
                        ],
                      )
                    : m,
              )
              .toList(),
        );
      }
      state = state.copyWith(sendError: getFriendlyFailure(e).errMessage);
    }
  }

  // ── Pagination ────────────────────────────────────────────────────────────

  Future<void> loadMore() async {
    if (_roomId == null || state.isLoadingMore || !state.hasMore) return;

    final oldestInState = state.messages
        .where((m) => !m.isOptimistic)
        .lastOrNull;
    if (oldestInState == null) return;

    state = state.copyWith(isLoadingMore: true);

    try {
      final older = await _repo.loadMoreMessages(
        roomId: _roomId!,
        beforeTimestamp: oldestInState.createdAt,
        limit: _pageSize,
      );

      final existingIds = {for (final m in state.messages) m.id};
      final newOlder = older.where((m) => !existingIds.contains(m.id)).toList();

      state = state.copyWith(
        messages: [...state.messages, ...newOlder],
        isLoadingMore: false,
        hasMore: older.length >= _pageSize,
      );
    } catch (e) {
      state = state.copyWith(isLoadingMore: false);
    }
  }

  // ── Utilities ─────────────────────────────────────────────────────────────

  void clearSendError() => state = state.copyWith(sendError: null);

  /// Injects an optimistic message into the list immediately so the UI
  /// responds before the upload/RPC round trip completes.
  void addOptimisticMessage(MessageEntity message) {
    state = state.copyWith(messages: [message, ...state.messages]);
  }

  Future<void> markAsRead() async => _markAsReadSafe();

  Future<void> _markAsReadSafe() async {
    if (_roomId == null) return;
    final latestFromOther = state.messages.firstWhereOrNull(
      (m) => !m.isOptimistic && m.senderId != _currentUserId,
    );
    if (latestFromOther == null) return;
    try {
      await _repo.markRoomAsRead(
        roomId: _roomId!,
        lastMessageId: latestFromOther.id,
      );
    } catch (e) {
      debugPrint('MARK_READ_SAFE: FAILED: $e');
    }
  }

  Future<void> syncWhenOnline() async {
    if (_roomId == null) return;
    try {
      await _repo.syncOfflineChanges(_roomId!);
    } catch (e) {
      debugPrint('ConversationNotifier: syncWhenOnline failed: $e');
    }
  }

  @override
  void dispose() {
    _messageSub?.cancel();
    _connectivitySub?.cancel();
    super.dispose();
  }

  // ── Private helpers ───────────────────────────────────────────────────────

  MessageStatusEntity _statusEntity({
    required String messageId,
    required MessageStatusType status,
  }) {
    return MessageStatusEntity(
      messageId: messageId,
      userId: _currentUserId,
      roomId: _roomId ?? '',
      status: status,
      updatedAt: DateTime.now(),
    );
  }

  List<MessageEntity> _mergeMessagesPreservingInstances(
    List<MessageEntity> incoming,
  ) {
    final oldById = {for (final m in state.messages) m.id: m};

    final result = <MessageEntity>[];
    for (final msg in incoming) {
      final old = oldById[msg.id];
      if (old != null && old == msg) {
        result.add(old);
      } else {
        result.add(msg);
      }
    }

    if (result.length == state.messages.length) {
      var allSameInstance = true;
      for (var i = 0; i < result.length; i++) {
        if (!identical(result[i], state.messages[i])) {
          allSameInstance = false;
          break;
        }
      }
      if (allSameInstance) return state.messages;
    }

    return result;
  }
}

extension _IterableExt<T> on Iterable<T> {
  T? firstWhereOrNull(bool Function(T) test) {
    for (final element in this) {
      if (test(element)) return element;
    }
    return null;
  }

  T? get lastOrNull => isEmpty ? null : last;
}

// ── _PendingMessage ───────────────────────────────────────────────────────────

class _PendingMessage {
  final String tempId;
  final String content;
  final MessageType type;
  final MessageMetadata metadata;
  final String? replyToId;

  // Media retries — local files re-uploaded from scratch on reconnect
  final List<Attachment>? mediaAttachments;
  final String? caption;

  // File retries
  final DocumentAttachment? fileAttachment;

  const _PendingMessage({
    required this.tempId,
    required this.content,
    required this.type,
    required this.metadata,
    this.replyToId,
    this.mediaAttachments,
    this.caption,
    this.fileAttachment,
  });
}
