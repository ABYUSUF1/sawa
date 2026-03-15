import 'package:objectbox/objectbox.dart';

@Entity()
class ContactObx {
  @Id()
  int obxId = 0; // ObjectBox local id

  String serverId;

  String ownerUserId;
  String contactUserId;
  String contactName;
  String contactPhone;

  @Property(type: PropertyType.date)
  DateTime createdAt;

  @Property(type: PropertyType.date)
  DateTime updatedAt;

  ContactObx({
    this.obxId = 0,
    required this.serverId,
    required this.ownerUserId,
    required this.contactUserId,
    required this.contactName,
    required this.contactPhone,
    required this.createdAt,
    required this.updatedAt,
  });
}
