import 'package:freezed_annotation/freezed_annotation.dart';
import 'package:sawa/features/conversation/data/models/message_media/message_media_model.dart';
import 'package:sawa/features/conversation/data/models/message_reaction_model/message_reaction_model.dart';
import 'package:sawa/features/conversation/data/models/message_status_model/message_status_model.dart';

import '../../../../../core/utils/enums/message_type.dart';

part 'message_model.freezed.dart';
part 'message_model.g.dart';

@freezed
sealed class MessageModel with _$MessageModel {
  const factory MessageModel({
    required String id,
    required String roomId,
    required String senderId,
    required String content,
    required MessageType type,
    String? replyToId,
    Map<String, dynamic>? metadata,
    @Default(false) bool isDeleted,
    required DateTime createdAt,
    @JsonKey(includeToJson: false, includeFromJson: true)
    @Default([])
    List<MessageStatusModel> messageStatus,
    @JsonKey(includeToJson: false, includeFromJson: true)
    @Default([])
    List<MessageReactionModel> messageReactions,

    //* Populated only for type = media. Key is 'media' in the RPC response.
    @JsonKey(name: 'media', includeToJson: false, includeFromJson: true)
    @Default([])
    List<MessageMediaModel> mediaItems,
  }) = _MessageModel;

  factory MessageModel.fromJson(Map<String, dynamic> json) =>
      _$MessageModelFromJson(json);
}
