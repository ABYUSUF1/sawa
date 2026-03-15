import 'package:sawa/core/services/local/objectbox/object_box_service.dart';
import 'package:sawa/features/auth/data/mapper/auth_mapper.dart';
import 'package:sawa/features/contacts/data/mapper/contact_mapper.dart';
import '../../../../../core/services/local/objectbox/objectbox.g.dart';
import '../../../../auth/data/model/user_obx.dart';
import '../../../domain/entities/contact_list_item_entity.dart';
import '../../models/contact/contact_obx.dart';

class ContactsLocalDataSource {
  final ObjectBoxService objectBox;

  ContactsLocalDataSource(this.objectBox);

  /// ==========================
  /// Get all contacts + users as ContactListItemEntity
  /// ==========================
  List<ContactListItemEntity> getAllContactsEntities() {
    final contacts = objectBox.box<ContactObx>().getAll();
    final usersMap = {
      for (var u in objectBox.box<UserObx>().getAll()) u.serverId: u,
    };

    final List<ContactListItemEntity> result = [];

    for (var c in contacts) {
      final userObx = usersMap[c.contactUserId];

      result.add(
        ContactListItemEntity(
          contact: c.toEntity(),
          user: userObx?.toEntity(),
          contactName: c.contactName,
          contactPhone: c.contactPhone,
        ),
      );
    }

    return result;
  }

  /// ==========================
  /// Get contact by user id
  /// ==========================
  ContactListItemEntity? getContactByUserId(String userId) {
    final contact = objectBox
        .box<ContactObx>()
        .query(ContactObx_.contactUserId.equals(userId))
        .build()
        .findFirst();
    if (contact == null) return null;
    final user = objectBox
        .box<UserObx>()
        .query(UserObx_.serverId.equals(contact.contactUserId))
        .build()
        .findFirst();
    return ContactListItemEntity(
      contact: contact.toEntity(),
      user: user?.toEntity(),
      contactName: contact.contactName,
      contactPhone: contact.contactPhone,
    );
  }

  /// ==========================
  /// Save contacts + users
  /// ==========================
  void saveContacts(List<ContactListItemEntity> entities) {
    // Save contacts
    final contactsObx = entities
        .where((e) => e.contact != null)
        .map(
          (e) => ContactObx(
            serverId: e.contact!.id!,
            ownerUserId: e.contact!.ownerUserId,
            contactUserId: e.contact!.contactUserId,
            contactName: e.contact!.contactName,
            contactPhone: e.contact!.contactPhone,
            createdAt: e.contact!.createdAt,
            updatedAt: e.contact!.updatedAt,
          ),
        )
        .toList();
    if (contactsObx.isNotEmpty) {
      objectBox.box<ContactObx>().putMany(contactsObx);
    }

    // Save users
    final usersObx = entities.map((e) => e.user).where((u) => u != null).map((
      u,
    ) {
      // Logic to find existing ID
      final existing = objectBox
          .box<UserObx>()
          .query(UserObx_.serverId.equals(u!.id))
          .build()
          .findFirst();

      final newUser = UserObx(
        serverId: u.id,
        phoneNumber: u.phoneNumber,
        profileName: u.profileName,
        profileImage: u.profileImage,
        bio: u.bio,
        createdAt: u.createdAt,
        updatedAt: u.updatedAt,
        lastSeenAt: u.lastSeenAt,
        isNewUser: u.isNewUser,
      );
      if (existing != null) {
        newUser.obxId = existing.obxId; // CRITICAL: Link to existing record
      }
      return newUser;
    }).toList();
    if (usersObx.isNotEmpty) {
      objectBox.box<UserObx>().putMany(usersObx);
    }
  }

  // add new contact
  void addNewContact(ContactListItemEntity entity) {
    final contactObx = ContactObx(
      serverId: entity.contact!.id!,
      ownerUserId: entity.contact!.ownerUserId,
      contactUserId: entity.contact!.contactUserId,
      contactName: entity.contact!.contactName,
      contactPhone: entity.contact!.contactPhone,
      createdAt: entity.contact!.createdAt,
      updatedAt: entity.contact!.updatedAt,
    );
    if (entity.user != null) {
      final userObx = UserObx(
        serverId: entity.user!.id,
        phoneNumber: entity.user!.phoneNumber,
        profileName: entity.user!.profileName,
        profileImage: entity.user!.profileImage,
        bio: entity.user!.bio,
        createdAt: entity.user!.createdAt,
        updatedAt: entity.user!.updatedAt,
        lastSeenAt: entity.user!.lastSeenAt,
        isNewUser: entity.user!.isNewUser,
      );
      objectBox.box<UserObx>().put(userObx);
    }
    objectBox.box<ContactObx>().put(contactObx);
  }

  /// ==========================
  /// Clear all local contacts + users
  /// ==========================
  void clearAll() {
    objectBox.box<ContactObx>().removeAll();
    objectBox.box<UserObx>().removeAll();
  }
}
