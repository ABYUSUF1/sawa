import 'package:freezed_annotation/freezed_annotation.dart';

part 'chat_room_member_model.freezed.dart';
part 'chat_room_member_model.g.dart';

@freezed
sealed class ChatRoomMemberModel with _$ChatRoomMemberModel {
  const factory ChatRoomMemberModel({
    required String roomId,
    required String userId,
    @Default(false) bool isAdmin,
    required DateTime joinedAt,
    DateTime? leftAt,
  }) = _ChatRoomMemberModel;

  factory ChatRoomMemberModel.fromJson(Map<String, dynamic> json) =>
      _$ChatRoomMemberModelFromJson(json);
}
