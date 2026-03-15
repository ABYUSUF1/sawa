import 'package:sawa/features/contacts/domain/entities/contact_list_item_entity.dart';

abstract class ContactsRepo {
  Future<List<ContactListItemEntity>> getContactListItems();
  Future<List<ContactListItemEntity>> syncDeviceContactsToServer();
  Future<ContactListItemEntity?> getContactByUserId(String userId);

  Future<void> openAppSettings();
}
