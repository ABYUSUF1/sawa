import 'package:objectbox/objectbox.dart';

import 'status_view_obx.dart';

// Represents one row from public.statuses stored locally.
// contact_name and profile_image are cached as flat fields —
// resolved by status_feed_view on the remote side, stored directly here.

@Entity()
class StatusObx {
  @Id()
  int obxId;

  @Unique()
  String statusId;

  String userId;
  String? mediaUrl;
  String mediaType; // raw string: 'image' | 'video' | 'text'
  String? textContent;
  String? backgroundColor;

  @Property(type: PropertyType.date)
  DateTime createdAt;

  @Property(type: PropertyType.date)
  DateTime expiresAt;

  String metadataJson; // JSON-encoded map, empty string = no metadata

  // Resolved by status_feed_view — stored flat, no ToOne relation needed
  String? contactName;
  String? profileImage;

  // All recorded views for this status
  @Backlink('status')
  final views = ToMany<StatusViewObx>();

  bool get isExpired => DateTime.now().isAfter(expiresAt);

  StatusObx({
    this.obxId = 0,
    required this.statusId,
    required this.userId,
    required this.mediaType,
    required this.createdAt,
    required this.expiresAt,
    required this.metadataJson,
    this.mediaUrl,
    this.textContent,
    this.backgroundColor,
    this.contactName,
    this.profileImage,
  });
}
