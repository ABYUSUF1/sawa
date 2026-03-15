import 'dart:convert';

import '../../../../../core/services/local/objectbox/object_box_service.dart';
import '../../../../../core/services/local/objectbox/objectbox.g.dart';
import '../../../../../core/utils/enums/message_status_type.dart';
import '../../../domain/entity/message_entity.dart';
import '../../mappers/conversation_mapper.dart';
import '../../models/message_model/message_model.dart';
import '../../models/message_model/message_obx.dart';
import '../../models/message_status_model/message_status_model.dart';
import '../../models/message_status_model/message_status_obx.dart';

class ConversationLocalDataSource {
  final ObjectBoxService _objectBoxService;

  ConversationLocalDataSource(this._objectBoxService);

  Box<MessageObx> get _box => _objectBoxService.box<MessageObx>();

  // ObjectBox does NOT cascade-save modifications to ToMany child objects when
  // you call box.put(parent). You must explicitly put() any modified child into
  // its own box. The _statusBox getter makes this easy.
  Box<MessageStatusObx> get _statusBox =>
      _objectBoxService.box<MessageStatusObx>();

  // ── Private helpers ───────────────────────────────────────────────────────

  MessageObx? _getMessageObxByServerId(String serverId) {
    final query = _box.query(MessageObx_.serverId.equals(serverId)).build();
    try {
      return query.findFirst();
    } finally {
      query.close();
    }
  }

  int? _findObxId(String serverId) {
    final query = _box.query(MessageObx_.serverId.equals(serverId)).build();
    try {
      final result = query.findFirst();
      return result?.obxId;
    } finally {
      query.close();
    }
  }

  // ── Write ─────────────────────────────────────────────────────────────────

  /// Saves or updates a single confirmed message from the server.
  ///
  /// CRITICAL: ObjectBox does NOT cascade-save changes to ToMany child objects
  /// when you call box.put(parent). Any MessageStatusObx that is MODIFIED
  /// (not just added) must be explicitly put() into its own box, otherwise
  /// the change is silently discarded and the status stays at its old value.
  void saveMessage(MessageModel model) {
    final existing = _getMessageObxByServerId(model.id);

    if (existing != null) {
      existing.content = model.content;
      existing.isDeleted = model.isDeleted;
      existing.createdAt = model.createdAt;
      existing.replyToId = model.replyToId;
      existing.typeIndex = model.type.index;

      // Preserve device-only fields (localFilePath) that the server doesn't
      // know about. If the incoming metadata lacks localFilePath but the
      // existing record has it, merge it back in so offline open still works.
      Map<String, dynamic>? incomingMeta = model.metadata;
      if (incomingMeta != null && existing.metadataJson != null) {
        Map<String, dynamic>? existingMeta;
        try {
          existingMeta =
              jsonDecode(existing.metadataJson!) as Map<String, dynamic>?;
        } catch (_) {}
        if (existingMeta != null &&
            existingMeta.containsKey('localFilePath') &&
            !incomingMeta.containsKey('localFilePath')) {
          incomingMeta = Map<String, dynamic>.from(incomingMeta);
          incomingMeta['localFilePath'] = existingMeta['localFilePath'];
        }
      }
      existing.metadataJson = incomingMeta != null
          ? jsonEncode(incomingMeta)
          : null;

      // Statuses that were modified in-place and need an explicit put()
      final modifiedStatuses = <MessageStatusObx>[];

      for (final incoming in model.messageStatus) {
        final key = '${incoming.messageId}_${incoming.userId}';
        final idx = existing.messageStatus.indexWhere(
          (s) => s.uniqueKey == key,
        );

        if (idx != -1) {
          final curr = existing.messageStatus[idx];
          // Monotonic guard: only upgrade, never downgrade.
          if (incoming.status.index > curr.statusIndex) {
            curr.statusIndex = incoming.status.index;
            curr.updatedAt = incoming.updatedAt;
            // Mark for explicit save — box.put(existing) will NOT save this.
            modifiedStatuses.add(curr);
          }
        } else {
          existing.messageStatus.add(incoming.toObx());
        }
      }

      // Merge reactions by serverId (dedupe)
      for (final r in model.messageReactions) {
        final alreadyExists = existing.messageReactions.any(
          (e) => e.serverId == r.id,
        );
        if (!alreadyExists) existing.messageReactions.add(r.toObx());
      }

      // Sync media items
      final existingMediaIds = existing.messageMedias.map((m) => m.id).toSet();
      for (final m in model.mediaItems) {
        if (!existingMediaIds.contains(m.id)) {
          existing.messageMedias.add(m.toObx());
        }
      }

      _objectBoxService.runInTransaction(() {
        // Save the parent message (persists new ToMany entries via applyToDb).
        _box.put(existing);
        // Save each modified child status explicitly — this is the critical fix.
        if (modifiedStatuses.isNotEmpty) {
          _statusBox.putMany(modifiedStatuses);
        }
      });
    } else {
      final obx = model.toObx();
      obx.obxId = _findObxId(model.id) ?? 0;
      obx.messageStatus.addAll(model.messageStatus.map((s) => s.toObx()));
      obx.messageReactions.addAll(model.messageReactions.map((r) => r.toObx()));
      obx.messageMedias.addAll(model.mediaItems.map((m) => m.toObx()));
      _box.put(obx);
    }
  }

  /// Saves or updates multiple messages in a single transaction.
  void saveMessages(List<MessageModel> models) {
    if (models.isEmpty) return;

    _objectBoxService.runInTransaction(() {
      final serverIds = models.map((m) => m.id).toList();

      final existingQuery = _box
          .query(MessageObx_.serverId.oneOf(serverIds))
          .build();
      final existingList = existingQuery.find();
      existingQuery.close();

      final existingMap = {for (final e in existingList) e.serverId: e};
      final toPut = <MessageObx>[];
      final modifiedStatuses = <MessageStatusObx>[];

      for (final model in models) {
        final existing = existingMap[model.id];
        if (existing != null) {
          existing.content = model.content;
          existing.isDeleted = model.isDeleted;
          existing.createdAt = model.createdAt;
          existing.replyToId = model.replyToId;
          existing.typeIndex = model.type.index;

          // Preserve localFilePath (device-only field) during server updates
          Map<String, dynamic>? incomingMeta = model.metadata;
          if (incomingMeta != null && existing.metadataJson != null) {
            Map<String, dynamic>? existingMeta;
            try {
              existingMeta =
                  jsonDecode(existing.metadataJson!) as Map<String, dynamic>?;
            } catch (_) {}
            if (existingMeta != null &&
                existingMeta.containsKey('localFilePath') &&
                !incomingMeta.containsKey('localFilePath')) {
              incomingMeta = Map<String, dynamic>.from(incomingMeta);
              incomingMeta['localFilePath'] = existingMeta['localFilePath'];
            }
          }
          existing.metadataJson = incomingMeta != null
              ? jsonEncode(incomingMeta)
              : null;

          for (final incoming in model.messageStatus) {
            final key = '${incoming.messageId}_${incoming.userId}';
            final idx = existing.messageStatus.indexWhere(
              (s) => s.uniqueKey == key,
            );
            if (idx != -1) {
              final curr = existing.messageStatus[idx];
              if (incoming.status.index > curr.statusIndex) {
                curr.statusIndex = incoming.status.index;
                curr.updatedAt = incoming.updatedAt;
                // Must be explicitly saved — parent put() won't cascade.
                modifiedStatuses.add(curr);
              }
            } else {
              existing.messageStatus.add(incoming.toObx());
            }
          }

          for (final r in model.messageReactions) {
            final alreadyExists = existing.messageReactions.any(
              (e) => e.serverId == r.id,
            );
            if (!alreadyExists) existing.messageReactions.add(r.toObx());
          }

          final existingMediaIds = existing.messageMedias
              .map((m) => m.id)
              .toSet();
          for (final m in model.mediaItems) {
            if (!existingMediaIds.contains(m.id)) {
              existing.messageMedias.add(m.toObx());
            }
          }

          toPut.add(existing);
        } else {
          final obx = model.toObx();
          obx.messageStatus.addAll(model.messageStatus.map((s) => s.toObx()));
          obx.messageReactions.addAll(
            model.messageReactions.map((r) => r.toObx()),
          );
          obx.messageMedias.addAll(model.mediaItems.map((m) => m.toObx()));
          toPut.add(obx);
        }
      }

      if (toPut.isNotEmpty) _box.putMany(toPut);
      // Persist modified child statuses explicitly.
      if (modifiedStatuses.isNotEmpty) _statusBox.putMany(modifiedStatuses);
    });
  }

  /// Stores an optimistic message (status = sending) before the server confirms.
  void saveOptimisticMessage(MessageModel model, String optimisticId) {
    final obx = model.toObx()
      ..isSending = true
      ..hasFailed = false
      ..optimisticId = optimisticId
      ..obxId = _findObxId(model.id) ?? 0;

    _box.put(obx);
  }

  /// Replaces the optimistic row with the server-confirmed message atomically.
  void confirmOptimisticMessage(
    String optimisticId,
    MessageModel confirmedMessage,
  ) {
    _objectBoxService.runInTransaction(() {
      final query = _box
          .query(MessageObx_.optimisticId.equals(optimisticId))
          .build();
      final optimistic = query.findFirst();
      query.close();

      if (optimistic != null) _box.remove(optimistic.obxId);

      saveMessage(confirmedMessage);
    });
  }

  /// Marks a message as permanently failed so the UI can show a retry option.
  void markMessageAsFailed(String optimisticId) {
    final query = _box
        .query(MessageObx_.optimisticId.equals(optimisticId))
        .build();
    final message = query.findFirst();
    query.close();

    if (message != null) {
      message.isSending = false;
      message.hasFailed = true;
      _box.put(message);
    }
  }

  /// Resets a failed message back to sending so it can be retried.
  void retryMessage(String optimisticId) {
    final query = _box
        .query(MessageObx_.optimisticId.equals(optimisticId))
        .build();
    final message = query.findFirst();
    query.close();

    if (message != null && message.hasFailed) {
      message.hasFailed = false;
      message.isSending = true;
      _box.put(message);
    }
  }

  /// Soft-deletes a message — sets isDeleted = true, keeps the row.
  void softDeleteMessage(String serverId) {
    final query = _box.query(MessageObx_.serverId.equals(serverId)).build();
    final existing = query.findFirst();
    query.close();

    if (existing != null) {
      existing.isDeleted = true;
      _box.put(existing);
    }
  }

  /// Hard-deletes a message row entirely from the local cache.
  void hardDeleteMessage(String serverId) {
    final query = _box.query(MessageObx_.serverId.equals(serverId)).build();
    final existing = query.findFirst();
    query.close();
    if (existing != null) _box.remove(existing.obxId);
  }

  // ── Status updates ────────────────────────────────────────────────────────

  /// Applies a single status update to a cached message in-place.
  ///
  /// Returns true if the message was found and the status was processed.
  /// Returns false if the message was NOT found — caller should fetch from remote.
  ///
  /// CRITICAL: modified MessageStatusObx objects are explicitly put() into
  /// their own box. Relying on parent box.put() is insufficient.
  bool updateMessageStatus(MessageStatusModel status) {
    final message = _getMessageObxByServerId(status.messageId);
    if (message == null) return false;

    final key = '${status.messageId}_${status.userId}';
    final existingIndex = message.messageStatus.indexWhere(
      (s) => s.uniqueKey == key,
    );

    if (existingIndex != -1) {
      final existing = message.messageStatus[existingIndex];
      // Monotonic guard: never downgrade a status.
      if (status.status.index <= existing.statusIndex) return true;

      existing.statusIndex = status.status.index;
      existing.updatedAt = status.updatedAt;

      // Explicitly save the modified child — parent put() won't cascade.
      _objectBoxService.runInTransaction(() {
        _statusBox.put(existing);
        _box.put(message);
      });
    } else {
      message.messageStatus.add(status.toObx());
      _box.put(message);
    }

    return true;
  }

  // ── Read ──────────────────────────────────────────────────────────────────

  List<MessageEntity> getMessages(
    String roomId, {
    int limit = 30,
    DateTime? beforeTimestamp,
    DateTime? afterTimestamp,
    bool includeOptimistic = true,
  }) {
    Condition<MessageObx> condition = MessageObx_.roomId.equals(roomId);

    if (!includeOptimistic) {
      condition = condition & MessageObx_.isSending.equals(false);
    }
    if (beforeTimestamp != null) {
      condition =
          condition &
          MessageObx_.createdAt.lessThan(
            beforeTimestamp.millisecondsSinceEpoch,
          );
    } else if (afterTimestamp != null) {
      condition =
          condition &
          MessageObx_.createdAt.greaterThan(
            afterTimestamp.millisecondsSinceEpoch,
          );
    }

    final query =
        _box
            .query(condition)
            .order(MessageObx_.createdAt, flags: Order.descending)
            .build()
          ..limit = limit;

    final results = query.find();
    query.close();
    return results.map((obx) => obx.toEntity()).toList();
  }

  /// Reactive stream of messages for [roomId], newest first.
  Stream<List<MessageEntity>> watchMessages(
    String roomId, {
    int limit = 30,
    bool includeOptimistic = true,
  }) {
    Condition<MessageObx> condition = MessageObx_.roomId.equals(roomId);

    if (!includeOptimistic) {
      condition = condition & MessageObx_.isSending.equals(false);
    }

    return _box
        .query(condition)
        .order(MessageObx_.createdAt, flags: Order.descending)
        .watch(triggerImmediately: true)
        .map((query) {
          query.limit = limit;
          return query.find().map((obx) => obx.toEntity()).toList();
        });
  }

  MessageEntity? getMessage(String serverId) {
    final query = _box.query(MessageObx_.serverId.equals(serverId)).build();
    final result = query.findFirst();
    query.close();
    return result?.toEntity();
  }

  MessageEntity? getLatestMessage(String roomId) {
    final query =
        _box
            .query(MessageObx_.roomId.equals(roomId))
            .order(MessageObx_.createdAt, flags: Order.descending)
            .build()
          ..limit = 1;
    final result = query.findFirst();
    query.close();
    return result?.toEntity();
  }

  MessageEntity? getOldestMessage(String roomId) {
    final query =
        _box
            .query(
              MessageObx_.roomId.equals(roomId) &
                  MessageObx_.isDeleted.equals(false) &
                  MessageObx_.isSending.equals(false),
            )
            .order(MessageObx_.createdAt)
            .build()
          ..limit = 1;
    final result = query.findFirst();
    query.close();
    return result?.toEntity();
  }

  List<MessageEntity> getFailedMessages(String roomId) {
    final query = _box
        .query(
          MessageObx_.roomId.equals(roomId) &
              MessageObx_.hasFailed.equals(true),
        )
        .build();
    final results = query.find();
    query.close();
    return results.map((obx) => obx.toEntity()).toList();
  }

  List<MessageEntity> getSendingMessages(String roomId) {
    final query = _box
        .query(
          MessageObx_.roomId.equals(roomId) &
              MessageObx_.isSending.equals(true),
        )
        .build();
    final results = query.find();
    query.close();
    return results.map((obx) => obx.toEntity()).toList();
  }

  int getMessageCount(String roomId) {
    final query = _box.query(MessageObx_.roomId.equals(roomId)).build();
    final count = query.count();
    query.close();
    return count;
  }

  bool hasMessagesForRoom(String roomId) => getMessageCount(roomId) > 0;

  List<String> getPendingStatusMessageIds(
    String roomId,
    String currentUserId, {
    MessageStatusType targetStatus = MessageStatusType.read,
    int limit = 50,
  }) {
    final query =
        _box
            .query(
              MessageObx_.roomId.equals(roomId) &
                  MessageObx_.senderId.notEquals(currentUserId) &
                  MessageObx_.isDeleted.equals(false),
            )
            .order(MessageObx_.createdAt, flags: Order.descending)
            .build()
          ..limit = limit;

    final messages = query.find();
    query.close();

    return messages
        .where(
          (m) => !m.messageStatus.any(
            (s) =>
                s.userId == currentUserId &&
                s.statusIndex >= targetStatus.index,
          ),
        )
        .map((m) => m.serverId)
        .toList();
  }

  // ── Delete ────────────────────────────────────────────────────────────────

  void clearRoomMessages(String roomId) {
    final query = _box.query(MessageObx_.roomId.equals(roomId)).build();
    final ids = query.property(MessageObx_.obxId).find();
    query.close();
    if (ids.isNotEmpty) _box.removeMany(ids);
  }
}
