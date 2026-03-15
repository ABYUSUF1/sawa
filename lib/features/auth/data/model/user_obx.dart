import 'package:objectbox/objectbox.dart';

@Entity()
class UserObx {
  @Id()
  int obxId = 0; // ObjectBox local id

  /// Server-side id (Supabase user id)
  String serverId;

  String phoneNumber;
  String? profileName;
  String? profileImage; // remote URL
  String? bio;

  @Property(type: PropertyType.date)
  DateTime lastSeenAt;
  @Property(type: PropertyType.date)
  DateTime createdAt;
  @Property(type: PropertyType.date)
  DateTime? updatedAt;
  bool isNewUser;

  UserObx({
    this.obxId = 0,
    required this.serverId,
    required this.phoneNumber,
    this.profileName,
    this.profileImage,
    this.bio,
    required this.lastSeenAt,
    required this.createdAt,
    this.updatedAt,
    required this.isNewUser,
  });
}
