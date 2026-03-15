import 'package:freezed_annotation/freezed_annotation.dart';

import '../../../../../core/utils/enums/room_event_type.dart';

part 'chat_room_events_model.freezed.dart';
part 'chat_room_events_model.g.dart';

@freezed
sealed class ChatRoomEventModel with _$ChatRoomEventModel {
  const factory ChatRoomEventModel({
    required String id,
    required String roomId,
    String? actorId,
    required RoomEventType eventType,
    String? targetUserId,
    String? oldValue,
    String? newValue,
    Map<String, dynamic>? metadata,
    required DateTime createdAt,
  }) = _ChatRoomEventModel;

  factory ChatRoomEventModel.fromJson(Map<String, dynamic> json) =>
      _$ChatRoomEventModelFromJson(json);
}
