import 'package:freezed_annotation/freezed_annotation.dart';

part 'message_media_model.freezed.dart';
part 'message_media_model.g.dart';

/// One file inside a media message (image or video).
/// A message with type = media always has at least one of these.
@freezed
sealed class MessageMediaModel with _$MessageMediaModel {
  const factory MessageMediaModel({
    required String id,
    required String messageId,
    required String url, // remote Supabase Storage URL (confirmed)
    @JsonKey(includeToJson: false, includeFromJson: false)
    String? localPath, // local file path used during optimistic display
    required String mediaType, // 'image' | 'video'
    required int sortOrder,
    int? width,
    int? height,
    int? durationMs, // videos only
  }) = _MessageMediaModel;

  factory MessageMediaModel.fromJson(Map<String, dynamic> json) =>
      _$MessageMediaModelFromJson(json);
}
