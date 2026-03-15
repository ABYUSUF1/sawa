import 'package:freezed_annotation/freezed_annotation.dart';

part 'message_reaction_entity.freezed.dart';

@freezed
sealed class MessageReactionEntity with _$MessageReactionEntity {
  const factory MessageReactionEntity({
    required String id,
    required String messageId,
    required String userId,
    required String emoji,
    required DateTime createdAt,
  }) = _MessageReactionEntity;
}
