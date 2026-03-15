import 'package:freezed_annotation/freezed_annotation.dart';

import '../../../../../core/utils/enums/chat_room_type.dart';

part 'chat_room_model.freezed.dart';
part 'chat_room_model.g.dart';

@freezed
sealed class ChatRoomModel with _$ChatRoomModel {
  const factory ChatRoomModel({
    required String id,
    required ChatRoomType type,
    String? groupName,
    String? groupAvatar,
    String? groupDescription,
    String? groupCreatedBy,
    required DateTime createdAt,
    required DateTime updatedAt,
  }) = _ChatRoomModel;

  factory ChatRoomModel.fromJson(Map<String, dynamic> json) =>
      _$ChatRoomModelFromJson(json);
}
