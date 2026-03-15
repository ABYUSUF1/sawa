import 'package:freezed_annotation/freezed_annotation.dart';

part 'status_view_entity.freezed.dart';

// Represents one row from public.status_viewer_view.
// contact_name and profile_image are flat columns resolved by the view —
// no separate viewer entity needed.

@freezed
sealed class StatusViewEntity with _$StatusViewEntity {
  const factory StatusViewEntity({
    required String statusId,
    required String viewerId,
    required DateTime viewedAt,

    // Resolved by status_viewer_view
    String? contactName,
    String? profileImage,
  }) = _StatusViewEntity;
}
