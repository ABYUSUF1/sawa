import 'package:objectbox/objectbox.dart';

@Entity()
class MessageStatusObx {
  @Id()
  int obxId = 0;

  @Index()
  String messageId;

  String userId;
  String roomId;

  int statusIndex;

  @Property(type: PropertyType.date)
  DateTime updatedAt;

  /// Ensures one status per (messageId + userId)
  @Unique()
  String uniqueKey;

  MessageStatusObx({
    this.obxId = 0,
    required this.messageId,
    required this.userId,
    required this.roomId,
    required this.statusIndex,
    required this.updatedAt,
    required this.uniqueKey,
  });
}
