import 'package:objectbox/objectbox.dart';

@Entity()
class MessageMediaObx {
  @Id()
  int obxId = 0;

  @Unique()
  final String id;

  @Index()
  final String messageId;

  final String url;
  final String? localPath;
  final String mediaType;
  final int sortOrder;
  final int? width;
  final int? height;
  final int? durationMs;

  MessageMediaObx({
    required this.id,
    required this.messageId,
    required this.url,
    this.localPath,
    required this.mediaType,
    required this.sortOrder,
    this.width,
    this.height,
    this.durationMs,
  });
}
