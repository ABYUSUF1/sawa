import 'package:freezed_annotation/freezed_annotation.dart';

import 'status_entity.dart';

part 'user_status_group_entity.freezed.dart';

// UI-level grouping — not a DB table.
// contactName and profileImage come directly from StatusEntity
// (resolved by status_feed_view), no separate uploader entity needed.

@freezed
sealed class UserStatusGroupEntity with _$UserStatusGroupEntity {
  const UserStatusGroupEntity._();

  const factory UserStatusGroupEntity({
    required String userId,
    required List<StatusEntity> statuses,
    String? contactName,
    String? profileImage,
  }) = _UserStatusGroupEntity;

  StatusEntity get latest =>
      statuses.reduce((a, b) => a.createdAt.isAfter(b.createdAt) ? a : b);

  bool hasUnViewedBy(String viewerId) =>
      statuses.any((s) => !s.isViewedBy(viewerId));

  int get totalViews => statuses.fold(0, (sum, s) => sum + s.views.length);
}
