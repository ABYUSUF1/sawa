import '../../../../core/utils/enums/room_event_type.dart';

class ChatRoomEventEntity {
  final String id;
  final String roomId;
  final String? actorId;
  final RoomEventType eventType;
  final String? targetUserId;
  final String? oldValue;
  final String? newValue;
  final Map<String, dynamic>? metadata;
  final DateTime createdAt;

  ChatRoomEventEntity({
    required this.id,
    required this.roomId,
    this.actorId,
    required this.eventType,
    this.targetUserId,
    this.oldValue,
    this.newValue,
    this.metadata,
    required this.createdAt,
  });
}
