import 'dart:convert';
import 'package:flutter/material.dart';
import 'package:sawa/features/conversation/data/models/message_media/message_media_model.dart';
import 'package:sawa/features/conversation/data/models/message_media/message_media_obx.dart';
import 'package:sawa/features/conversation/domain/entity/message_metadata_entity.dart';

import '../../../../../core/utils/enums/message_status_type.dart';
import '../../../../../core/utils/enums/message_type.dart';
import '../../domain/entity/message_entity.dart';
import '../../domain/entity/message_media_entity.dart';
import '../../domain/entity/message_reaction_entity.dart';
import '../../domain/entity/message_status_entity.dart';
import '../models/message_model/message_model.dart';
import '../models/message_model/message_obx.dart';
import '../models/message_reaction_model/message_reaction_model.dart';
import '../models/message_reaction_model/message_reaction_obx.dart';
import '../models/message_status_model/message_status_model.dart';
import '../models/message_status_model/message_status_obx.dart';

// ── Model → Entity ────────────────────────────────────────────────────────────

extension MessageModelToEntity on MessageModel {
  MessageEntity toEntity() => MessageEntity(
    id: id,
    roomId: roomId,
    senderId: senderId,
    content: content,
    type: type,
    replyToId: replyToId,
    metadata: _parseMetadata(type, metadata),
    isDeleted: isDeleted,
    createdAt: createdAt,
    messageStatus: messageStatus.map((s) => s.toEntity()).toList(),
    messageReactions: messageReactions.map((r) => r.toEntity()).toList(),
    mediaItems: mediaItems.map((m) => m.toEntity()).toList(),
  );
}

extension MessageStatusModelToEntity on MessageStatusModel {
  MessageStatusEntity toEntity() => MessageStatusEntity(
    messageId: messageId,
    userId: userId,
    roomId: roomId,
    status: status,
    updatedAt: updatedAt,
  );
}

extension MessageReactionModelToEntity on MessageReactionModel {
  MessageReactionEntity toEntity() => MessageReactionEntity(
    id: id,
    messageId: messageId,
    userId: userId,
    emoji: emoji,
    createdAt: createdAt,
  );
}

// ── Model → Obx ───────────────────────────────────────────────────────────────

extension MessageModelToObx on MessageModel {
  MessageObx toObx() => MessageObx(
    serverId: id,
    roomId: roomId,
    senderId: senderId,
    content: content,
    isDeleted: isDeleted,
    createdAt: createdAt,
    replyToId: replyToId,
    typeIndex: type.index,
    metadataJson: jsonEncode(metadata),
  );
}

extension MessageStatusModelToObx on MessageStatusModel {
  MessageStatusObx toObx() {
    return MessageStatusObx(
      messageId: messageId,
      userId: userId,
      roomId: roomId,
      statusIndex: status.index,
      updatedAt: updatedAt,
      uniqueKey: "${messageId}_$userId",
    );
  }
}

extension MessageReactionModelToObx on MessageReactionModel {
  MessageReactionObx toObx() => MessageReactionObx(
    serverId: id,
    messageId: messageId,
    userId: userId,
    emoji: emoji,
    createdAt: createdAt,
  );
}

// ── Obx → Model/Entity ────────────────────────────────────────────────────────

extension MessageObxToModel on MessageObx {
  MessageModel toModel() {
    final type = _parseMessageType(typeIndex);
    return MessageModel(
      id: serverId,
      roomId: roomId,
      senderId: senderId,
      content: content,
      isDeleted: isDeleted,
      createdAt: createdAt,
      replyToId: replyToId,
      type: type,
      metadata: _jsonToMap(metadataJson),
      messageStatus: messageStatus.map((s) => s.toModel()).toList(),
      messageReactions: messageReactions.map((r) => r.toModel()).toList(),
      // media rows are stored separately in ObjectBox via ToMany —
      // map them through so the model carries the full picture.
      mediaItems: messageMedias.map((m) => m.toModel()).toList()
        ..sort((a, b) => a.sortOrder.compareTo(b.sortOrder)),
    );
  }

  MessageEntity toEntity() {
    final type = _parseMessageType(typeIndex);
    return MessageEntity(
      id: serverId,
      roomId: roomId,
      senderId: senderId,
      content: content,
      isDeleted: isDeleted,
      createdAt: createdAt,
      replyToId: replyToId,
      type: type,
      metadata: _parseMetadata(type, _jsonToMap(metadataJson)),
      messageStatus: messageStatus.map((s) => s.toEntity()).toList(),
      messageReactions: messageReactions.map((r) => r.toEntity()).toList(),
      // media rows come from the ToMany<MessageMediaObx> relation.
      mediaItems: messageMedias.map((m) => m.toEntity()).toList()
        ..sort((a, b) => a.sortOrder.compareTo(b.sortOrder)),
    );
  }
}

extension MessageStatusObxToModel on MessageStatusObx {
  MessageStatusModel toModel() => MessageStatusModel(
    messageId: messageId,
    userId: userId,
    roomId: roomId,
    status: _parseMessageStatus(statusIndex),
    updatedAt: updatedAt,
  );

  MessageStatusEntity toEntity() => MessageStatusEntity(
    messageId: messageId,
    userId: userId,
    roomId: roomId,
    status: _parseMessageStatus(statusIndex),
    updatedAt: updatedAt,
  );
}

extension MessageReactionObxToModel on MessageReactionObx {
  MessageReactionModel toModel() => MessageReactionModel(
    id: serverId,
    messageId: messageId,
    userId: userId,
    emoji: emoji,
    createdAt: createdAt,
  );

  MessageReactionEntity toEntity() => MessageReactionEntity(
    id: serverId,
    messageId: messageId,
    userId: userId,
    emoji: emoji,
    createdAt: createdAt,
  );
}

extension MediaItemObxToModel on MessageMediaObx {
  MessageMediaModel toModel() => MessageMediaModel(
    id: id,
    messageId: messageId,
    url: url,
    localPath: localPath,
    mediaType: mediaType,
    sortOrder: sortOrder,
    width: width,
    height: height,
    durationMs: durationMs,
  );

  MessageMediaEntity toEntity() => MessageMediaEntity(
    id: id,
    messageId: messageId,
    url: url,
    localPath: localPath,
    mediaType: mediaType,
    sortOrder: sortOrder,
    width: width,
    height: height,
    durationMs: durationMs,
  );
}

extension MediaItemModelToObx on MessageMediaModel {
  MessageMediaObx toObx() => MessageMediaObx(
    id: id,
    messageId: messageId,
    url: url,
    localPath: localPath,
    mediaType: mediaType,
    sortOrder: sortOrder,
    width: width,
    height: height,
    durationMs: durationMs,
  );

  MessageMediaEntity toEntity() => MessageMediaEntity(
    id: id,
    messageId: messageId,
    url: url,
    localPath: localPath,
    mediaType: mediaType,
    sortOrder: sortOrder,
    width: width,
    height: height,
    durationMs: durationMs,
  );
}

// ── Private helpers ───────────────────────────────────────────────────────────

MessageType _parseMessageType(int index) {
  if (index >= 0 && index < MessageType.values.length) {
    return MessageType.values[index];
  }
  return MessageType.text;
}

MessageStatusType _parseMessageStatus(int index) {
  if (index >= 0 && index < MessageStatusType.values.length) {
    return MessageStatusType.values[index];
  }
  return MessageStatusType.sent;
}

MessageMetadata _parseMetadata(MessageType type, Map<String, dynamic>? meta) {
  if (meta == null || meta.isEmpty) return EmptyMetadata();

  try {
    switch (type) {
      case MessageType.audio:
        return AudioMetadata(
          waveform:
              (meta['waveform'] as List<dynamic>?)
                  ?.map((e) => (e as num).toDouble())
                  .toList() ??
              List.filled(40, 0.05),
          durationMs: meta['durationMs'] as int? ?? 0,
          localPath: meta['localPath'] as String?,
        );

      case MessageType.file:
        return FileMetadata(
          fileName: meta['fileName'] as String? ?? 'Unknown',
          fileSize: meta['fileSize'] as int? ?? 0,
          mimeType: meta['mimeType'] as String? ?? 'application/octet-stream',
          localFilePath: meta['localFilePath'] as String?,
        );

      default:
        return EmptyMetadata();
    }
  } catch (e) {
    debugPrint('Mapper Error: Failed to parse metadata: $e');
    return EmptyMetadata();
  }
}

Map<String, dynamic>? _jsonToMap(String? jsonStr) {
  if (jsonStr == null || jsonStr.isEmpty) return null;
  try {
    return jsonDecode(jsonStr) as Map<String, dynamic>;
  } catch (e) {
    return null;
  }
}
