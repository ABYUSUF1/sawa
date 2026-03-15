import 'package:objectbox/objectbox.dart';

import 'status_obx.dart';

// Represents one row from public.status_views stored locally.
// contact_name and profile_image are cached as flat fields —
// resolved by status_viewer_view on the remote side, stored directly here.

@Entity()
class StatusViewObx {
  @Id()
  int obxId;

  String statusId; // UUID — kept for direct querying
  String viewerUserId; // renamed from viewerId to avoid OBX ToOne target clash

  @Property(type: PropertyType.date)
  DateTime viewedAt;

  // Resolved by status_viewer_view — stored flat, no ToOne relation needed
  String? contactName;
  String? profileImage;

  // ToOne to parent — required for @Backlink('status') on StatusObx.views
  // @TargetIdProperty renames OBX's internal field to avoid clashing with statusId
  @TargetIdProperty('statusObxTargetId')
  final status = ToOne<StatusObx>();

  StatusViewObx({
    this.obxId = 0,
    required this.statusId,
    required this.viewerUserId,
    required this.viewedAt,
    this.contactName,
    this.profileImage,
  });
}
