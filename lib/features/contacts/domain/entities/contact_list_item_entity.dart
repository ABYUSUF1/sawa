import '../../../auth/domain/entity/user_entity.dart';
import 'contact_entity.dart';

class ContactListItemEntity {
  final ContactEntity? contact;
  final UserEntity? user;
  final String contactName;
  final String contactPhone;

  bool get isAppUser => contact != null;

  ContactListItemEntity({
    this.contact,
    this.user,
    required this.contactName,
    required this.contactPhone,
  });

  // Copy with
  ContactListItemEntity copyWith({
    ContactEntity? contact,
    UserEntity? user,
    String? contactName,
    String? contactPhone,
  }) {
    return ContactListItemEntity(
      contact: contact ?? this.contact,
      user: user ?? this.user,
      contactName: contactName ?? this.contactName,
      contactPhone: contactPhone ?? this.contactPhone,
    );
  }
}
