import 'package:objectbox/objectbox.dart';
import 'package:sawa/features/conversation/data/models/message_media/message_media_obx.dart';
import '../message_reaction_model/message_reaction_obx.dart';
import '../message_status_model/message_status_obx.dart';

@Entity()
class MessageObx {
  @Id()
  int obxId = 0;

  @Unique()
  String serverId;

  @Index()
  String roomId;

  String senderId;
  String? senderName;

  String content;
  bool isDeleted;

  @Property(type: PropertyType.date)
  @Index()
  DateTime createdAt;

  String? replyToId;
  int typeIndex;
  String? metadataJson;

  bool isSending;
  bool hasFailed;
  String? optimisticId;

  final messageStatus = ToMany<MessageStatusObx>();
  final messageReactions = ToMany<MessageReactionObx>();
  final messageMedias = ToMany<MessageMediaObx>();

  MessageObx({
    this.obxId = 0,
    required this.serverId,
    required this.roomId,
    required this.senderId,
    this.senderName,
    required this.content,
    this.isDeleted = false,
    required this.createdAt,
    this.replyToId,
    this.typeIndex = 0,
    this.metadataJson,
    this.isSending = false,
    this.hasFailed = false,
    this.optimisticId,
  });

  bool get isOptimistic => optimisticId != null || isSending;
}
