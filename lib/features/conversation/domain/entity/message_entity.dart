// message_entity.dart

import 'package:freezed_annotation/freezed_annotation.dart';
import '../../../../core/utils/enums/message_status_type.dart';
import '../../../../core/utils/enums/message_type.dart';
import 'message_media_entity.dart';
import 'message_metadata_entity.dart';
import 'message_reaction_entity.dart';
import 'message_status_entity.dart';

part 'message_entity.freezed.dart';

@freezed
sealed class MessageEntity with _$MessageEntity {
  const MessageEntity._(); // enables custom getters & methods

  const factory MessageEntity({
    required String id,
    required String roomId,
    String? senderId,
    required String content,
    required MessageType type,
    String? replyToId,
    required MessageMetadata metadata,
    required bool isDeleted,
    required DateTime createdAt,
    @Default([]) List<MessageStatusEntity> messageStatus,
    @Default([]) List<MessageReactionEntity> messageReactions,
    @Default([]) List<MessageMediaEntity> mediaItems,
  }) = _MessageEntity;

  // ── Derived ─────────────────────────────

  bool get isOptimistic => id.startsWith('temp_');

  bool get hasFailed =>
      messageStatus.any((s) => s.status == MessageStatusType.failed);

  bool get hasCaption => type == MessageType.media && content.isNotEmpty;

  bool get isAlbum => type == MessageType.media && mediaItems.length > 1;

  MessageStatusType displayStatus(String currentUserId) {
    if (isOptimistic) {
      return hasFailed ? MessageStatusType.failed : MessageStatusType.sending;
    }

    final recipientStatuses = messageStatus
        .where((s) => s.userId != currentUserId)
        .map((s) => s.status)
        .toList();

    if (recipientStatuses.isEmpty) {
      return MessageStatusType.sent;
    }

    recipientStatuses.sort((a, b) => a.index.compareTo(b.index));

    return recipientStatuses.first;
  }

  // ── Loading placeholder ─────────────────

  static List<MessageEntity> loadingMessages({int count = 5}) {
    return List.generate(
      count,
      (index) => MessageEntity(
        id: 'loading_$index',
        roomId: '',
        senderId: index.isEven ? 'loading_other' : 'loading_me',
        content: '',
        type: MessageType.text,
        isDeleted: false,
        createdAt: DateTime.now(),
        metadata: EmptyMetadata(),
      ),
    );
  }
}
