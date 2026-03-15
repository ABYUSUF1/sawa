import 'package:freezed_annotation/freezed_annotation.dart';
import '../../../../../core/utils/enums/message_status_type.dart';

part 'message_status_model.freezed.dart';
part 'message_status_model.g.dart';

@freezed
sealed class MessageStatusModel with _$MessageStatusModel {
  const factory MessageStatusModel({
    required String messageId,
    required String userId,
    required String roomId,
    required MessageStatusType status,
    required DateTime updatedAt,
  }) = _MessageStatusModel;

  factory MessageStatusModel.fromJson(Map<String, dynamic> json) =>
      _$MessageStatusModelFromJson(json);
}
