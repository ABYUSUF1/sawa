import 'package:sawa/features/contacts/data/models/contact/contact_model.dart';

import '../../../../auth/data/model/user_model.dart';

class ContactListItemModel {
  final ContactModel? contact;
  final UserModel? user;
  final String contactName;
  final String contactPhone;

  ContactListItemModel({
    this.contact,
    this.user,
    required this.contactName,
    required this.contactPhone,
  });
}
