enum ChatRoomType {
  direct,
  group;

  static ChatRoomType fromString(String value) =>
      ChatRoomType.values.firstWhere(
        (e) => e.name == value,
        orElse: () => throw ArgumentError('Unknown ChatRoomType: $value'),
      );
}
