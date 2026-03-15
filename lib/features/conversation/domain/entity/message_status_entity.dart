import 'package:freezed_annotation/freezed_annotation.dart';
import '../../../../../core/utils/enums/message_status_type.dart';

part 'message_status_entity.freezed.dart';

@freezed
sealed class MessageStatusEntity with _$MessageStatusEntity {
  const factory MessageStatusEntity({
    required String messageId,
    required String userId,
    required String roomId,
    required MessageStatusType status,
    required DateTime updatedAt,
  }) = _MessageStatusEntity;
}
