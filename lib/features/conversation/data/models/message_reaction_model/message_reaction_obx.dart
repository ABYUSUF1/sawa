import 'package:objectbox/objectbox.dart';

@Entity()
class MessageReactionObx {
  @Id()
  int obxId = 0;

  @Unique()
  String serverId;

  @Index()
  String messageId;

  @Index()
  String userId;

  String emoji;

  @Property(type: PropertyType.date)
  DateTime createdAt;

  MessageReactionObx({
    this.obxId = 0,
    required this.serverId,
    required this.messageId,
    required this.userId,
    required this.emoji,
    required this.createdAt,
  });
}
