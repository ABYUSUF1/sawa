import 'package:freezed_annotation/freezed_annotation.dart';

part 'message_media_entity.freezed.dart';

@freezed
sealed class MessageMediaEntity with _$MessageMediaEntity {
  const MessageMediaEntity._();

  const factory MessageMediaEntity({
    required String id,
    required String messageId,
    required String url,
    String? localPath,
    required String mediaType,
    required int sortOrder,
    int? width,
    int? height,
    int? durationMs,
  }) = _MessageMediaEntity;

  bool get isImage => mediaType == 'image';
  bool get isVideo => mediaType == 'video';
  bool get isOptimistic => url.startsWith('optimistic://');
}
