// chat_room_obx.dart
import 'package:objectbox/objectbox.dart';
import '../../../../../core/utils/enums/chat_room_type.dart';

@Entity()
class ChatRoomObx {
  @Id()
  int obxId = 0;

  @Unique()
  String serverId;

  String typeStr;

  String? groupName;
  String? groupAvatar;
  String? groupDescription;
  String? groupCreatedBy;

  @Property(type: PropertyType.date)
  DateTime createdAt;

  @Property(type: PropertyType.date)
  DateTime updatedAt;

  @Transient()
  ChatRoomType get type => ChatRoomType.values.firstWhere(
    (e) => e.name == typeStr,
    orElse: () => ChatRoomType.direct,
  );

  ChatRoomObx({
    this.obxId = 0,
    required this.serverId,
    required this.typeStr,
    this.groupName,
    this.groupAvatar,
    this.groupDescription,
    this.groupCreatedBy,
    required this.createdAt,
    required this.updatedAt,
  });
}
