import 'package:sawa/core/services/contacts/contacts_service.dart';
import 'package:sawa/core/utils/functions/format_phone_number.dart';
import 'package:sawa/features/auth/data/mapper/auth_mapper.dart';
import 'package:sawa/features/contacts/data/mapper/contact_mapper.dart';
import 'package:sawa/features/contacts/data/models/contact/contact_list_item_model.dart';
import '../../../../core/services/local/shared_preference/app_preference.dart';
import '../../domain/entities/contact_list_item_entity.dart';
import '../../domain/repo/contacts_repo.dart';
import '../data_sources/local/contacts_local_data_source.dart';
import '../data_sources/remote/contacts_remote_data_source.dart';

class ContactsRepoImpl implements ContactsRepo {
  final ContactsService contactsService;
  final ContactsRemoteDataSource remote;
  final ContactsLocalDataSource local;
  final AppPreferences appPreferences;

  ContactsRepoImpl({
    required this.contactsService,
    required this.remote,
    required this.local,
    required this.appPreferences,
  });

  @override
  Future<List<ContactListItemEntity>> getContactListItems() async {
    // 1️⃣ Fetch remote & phone contacts
    final phoneContacts = await contactsService.getAllContacts();

    late List<ContactListItemModel> appContacts;
    final localContacts = local.getAllContactsEntities();
    if (localContacts.isNotEmpty) {
      appContacts = localContacts.map((e) => e.toModel()).toList();
    } else {
      appContacts = await remote.getAllAppContacts();
    }

    // 2️⃣ Map for processed numbers
    final Map<String, ContactListItemEntity> mergedMap = {};

    // 3️⃣ Add app contacts first
    for (var appItem in appContacts) {
      final normalized = normalizePhoneToE164(appItem.contactPhone);
      if (normalized == null) continue;

      mergedMap[normalized] = ContactListItemEntity(
        contact: appItem.contact?.toEntity(),
        user: appItem.user?.toEntity(),
        contactName: appItem.contactName,
        contactPhone: formatPhoneForUI(normalized),
      );
    }

    // 5️⃣ Merge local phone contacts
    for (var localItem in phoneContacts) {
      for (var phone in localItem.phones) {
        final normalized = normalizePhoneToE164(phone.number);
        if (normalized == null || mergedMap.containsKey(normalized)) continue;

        mergedMap[normalized] = ContactListItemEntity(
          contact: null,
          user: null,
          contactName: localItem.displayName,
          contactPhone: formatPhoneForUI(normalized),
        );
      }
    }

    final result = mergedMap.values.toList();

    // 6️⃣ Save locally (non-blocking)
    local.saveContacts(result);

    await appPreferences.setContactsSynced(true);
    return result;
  }

  @override
  Future<List<ContactListItemEntity>> syncDeviceContactsToServer() async {
    final phoneContacts = await contactsService.getAllContacts();
    final appModels = await remote.syncDeviceContactsToServer(phoneContacts);

    final Map<String, ContactListItemEntity> mergedMap = {};

    // Add app users
    for (var model in appModels) {
      final normalized = normalizePhoneToE164(model.contactPhone);
      if (normalized == null) continue;

      mergedMap[normalized] = model.toEntity();
    }

    // Merge local contacts
    for (var localItem in phoneContacts) {
      for (var phone in localItem.phones) {
        final normalized = normalizePhoneToE164(phone.number);
        if (normalized == null || mergedMap.containsKey(normalized)) continue;

        mergedMap[normalized] = ContactListItemEntity(
          contact: null,
          user: null,
          contactName: localItem.displayName,
          contactPhone: formatPhoneForUI(normalized),
        );
      }
    }

    final result = mergedMap.values.toList();

    // Save locally (non-blocking)
    local.saveContacts(result);

    await appPreferences.setContactsSynced(true);
    return result;
  }

  @override
  Future<void> openAppSettings() async {
    return contactsService.openAppSettings();
  }

  @override
  Future<ContactListItemEntity?> getContactByUserId(String userId) async {
    final contact = local.getContactByUserId(userId);
    if (contact != null) return contact;
    final contactModel = await remote.getContactByUserId(userId);
    if (contactModel != null) {
      local.addNewContact(contactModel.toEntity());
      return contactModel.toEntity();
    }
    return null;
  }
}
