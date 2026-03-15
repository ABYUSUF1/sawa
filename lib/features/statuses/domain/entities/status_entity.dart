import 'package:freezed_annotation/freezed_annotation.dart';

import '../../../../core/utils/enums/status_media_type.dart';
import 'status_view_entity.dart';

part 'status_entity.freezed.dart';

// Represents one row from public.status_feed_view.
// contact_name and profile_image are flat columns resolved by the view —
// no separate uploader entity needed.

@freezed
sealed class StatusEntity with _$StatusEntity {
  const StatusEntity._();

  const factory StatusEntity({
    required String id,
    required String userId,
    required StatusMediaType mediaType,
    required DateTime createdAt,
    required DateTime expiresAt,
    String? mediaUrl,
    String? textContent,
    String? backgroundColor,
    @Default({}) Map<String, dynamic> metadata,

    // Resolved by status_feed_view
    String? contactName,
    String? profileImage,

    // Populated separately from status_viewer_view
    @Default([]) List<StatusViewEntity> views,
  }) = _StatusEntity;

  bool get isExpired => DateTime.now().isAfter(expiresAt);

  bool isViewedBy(String viewerId) => views.any((v) => v.viewerId == viewerId);
}
