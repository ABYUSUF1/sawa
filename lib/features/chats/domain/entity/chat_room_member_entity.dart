class ChatRoomMemberEntity {
  final String roomId;
  final String userId;
  final bool isAdmin;
  final DateTime joinedAt;
  final DateTime? leftAt;

  ChatRoomMemberEntity({
    required this.roomId,
    required this.userId,
    required this.isAdmin,
    required this.joinedAt,
    this.leftAt,
  });
}
