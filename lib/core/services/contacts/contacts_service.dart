import 'package:app_settings/app_settings.dart';
import 'package:flutter_contacts/flutter_contacts.dart';
import 'package:permission_handler/permission_handler.dart';
import 'package:riverpod/riverpod.dart';

final contactsServiceProvider = Provider<ContactsService>((ref) {
  return ContactsService();
});

class ContactsService {
  Future<List<Contact>> getAllContacts() async {
    var status = await Permission.contacts.status;

    if (status.isDenied) {
      status = await Permission.contacts.request();
    }

    if (status.isPermanentlyDenied) {
      throw 'Permission permanently denied.';
    }

    if (!status.isGranted) {
      throw 'Contacts permission is required.';
    }

    try {
      final allContacts = await FlutterContacts.getContacts(
        withProperties: true,
      );

      return allContacts;
    } catch (e) {
      print("From Contacts Service");
      print(e);
      rethrow;
    }
  }

  Future<void> openAppSettings() async {
    await AppSettings.openAppSettings(type: AppSettingsType.settings);
  }
}
