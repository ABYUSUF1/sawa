import 'package:freezed_annotation/freezed_annotation.dart';
import 'package:sawa/core/utils/enums/status_media_type.dart';

part 'status_model.freezed.dart';
part 'status_model.g.dart';

// Maps one row from public.status_feed_view.
// The view resolves contact_name and profile_image as flat columns —
// no nested users join needed. StatusUploaderModel is no longer required.

@freezed
sealed class StatusModel with _$StatusModel {
  const factory StatusModel({
    required String id,
    required String userId,
    String? mediaUrl,
    required StatusMediaType mediaType,
    String? textContent,
    String? backgroundColor,
    required DateTime createdAt,
    required DateTime expiresAt,
    @Default({}) Map<String, dynamic> metadata,

    // Resolved by the view — flat columns, no nested object
    String? contactName,
    String? profileImage,
  }) = _StatusModel;

  factory StatusModel.fromJson(Map<String, dynamic> json) =>
      _$StatusModelFromJson(json);
}
