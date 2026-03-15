import 'package:sawa/features/conversation/domain/entity/message_metadata_entity.dart';

import '../../../../core/utils/enums/message_type.dart';
import '../../data/repo_impl/conversation_repo_impl.dart';
import '../entity/message_entity.dart';
import '../entity/message_status_entity.dart';
import '../entity/message_update_entity.dart';

abstract interface class ConversationRepo {
  // ── Sync cache read ───────────────────────────────────────────────────────

  /// Returns the cached messages for [roomId] synchronously.
  /// Use for immediate UI population before async data arrives.
  List<MessageEntity> getCachedMessages({
    required String roomId,
    int limit = 30,
  });

  // ── Async reads ───────────────────────────────────────────────────────────

  /// Returns messages for [roomId], using cache-then-refresh when cached data
  /// is available and [forceRefresh] is false.
  Future<List<MessageEntity>> getMessages({
    required String roomId,
    int limit = 30,
    bool forceRefresh = false,
    DateTime? beforeTimestamp,
  });

  /// Loads the next page of messages older than [beforeTimestamp].
  ///
  /// [beforeTimestamp] must come from the oldest message currently loaded in
  /// the UI state — NOT from ObjectBox. ObjectBox may hold older messages from
  /// a previous session that are not visible in the current UI scroll position,
  /// which would silently skip pages.
  Future<List<MessageEntity>> loadMoreMessages({
    required String roomId,
    required DateTime beforeTimestamp,
    int limit = 30,
  });

  Future<bool> hasMoreMessages({required String roomId});

  Future<List<MessageEntity>> getFailedMessages(String roomId);

  // ── Realtime ──────────────────────────────────────────────────────────────

  /// Emits the full sorted message list on every local cache change.
  ///
  /// - Emits immediately with the cached set on subscription.
  /// - Re-emits automatically when the remote stream writes new messages.
  /// - Never emits an error — reconnects with exponential backoff.
  /// - Completes only when the caller cancels.
  Stream<List<MessageEntity>> watchMessages(String roomId);

  /// Emits typed update events (insert / update / delete).
  ///
  /// Use this alongside [watchMessages] when the UI needs to know the *kind*
  /// of change for animations or scroll-to-bottom behaviour.
  Stream<MessageUpdateEntity> watchMessageUpdates(String roomId);

  /// Emits status updates for individual messages (sent → delivered → read).
  Stream<MessageStatusEntity> watchMessageStatuses(String roomId);

  // ── Mutations ─────────────────────────────────────────────────────────────

  Future<MessageEntity> sendMessage({
    required String tempId,
    required String content,
    required MessageType type,
    String? roomId,
    String? receiverId,
    required MessageMetadata metadata,
    String? replyToId,
  });

  Future<MessageEntity> sendMediaMessage({
    required String tempId,
    required List<MediaUploadItem> mediaItems,
    String? roomId,
    String? receiverId,
    String? caption,
    String? replyToId,
  });

  /// Retries a previously failed message identified by [optimisticId].
  Future<MessageEntity> retryMessage(String optimisticId);

  Future<void> markRoomAsRead({required String roomId, String? lastMessageId});

  /// Marks all sent messages in [roomId] as delivered for the current user.
  /// Call whenever the recipient's device becomes aware of new messages —
  /// via realtime subscription or after reconnecting offline.
  Future<void> markMessagesAsDelivered(String roomId);

  // ── Sync & cache ──────────────────────────────────────────────────────────

  /// Re-syncs pending statuses and failed messages after a reconnect.
  Future<void> syncOfflineChanges(String roomId);

  /// Clears all cached messages for [roomId]. Synchronous.
  void clearRoomCache(String roomId);
}
