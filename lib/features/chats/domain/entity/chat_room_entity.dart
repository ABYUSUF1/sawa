import '../../../../core/utils/enums/chat_room_type.dart';

class ChatRoomEntity {
  final String id;
  final ChatRoomType type;
  final String? groupName;
  final String? groupAvatar;
  final String? groupDescription;
  final String? groupCreatedBy;
  final DateTime createdAt;
  final DateTime updatedAt;

  ChatRoomEntity({
    required this.id,
    required this.type,
    this.groupName,
    this.groupAvatar,
    this.groupDescription,
    this.groupCreatedBy,
    required this.createdAt,
    required this.updatedAt,
  });

  // Business Logic inside the Entity
  bool get isGroup => type == ChatRoomType.group;

  String get initialLetter =>
      isGroup ? (groupName?.isNotEmpty == true ? groupName![0] : '?') : '';
}
