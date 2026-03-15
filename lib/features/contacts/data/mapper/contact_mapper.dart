import 'package:sawa/features/auth/data/mapper/auth_mapper.dart';

import '../../domain/entities/contact_entity.dart';
import '../../domain/entities/contact_list_item_entity.dart';
import '../models/contact/contact_list_item_model.dart';
import '../models/contact/contact_model.dart';
import '../models/contact/contact_obx.dart';

extension ContactModelX on ContactModel {
  ContactEntity toEntity() => ContactEntity(
    id: id,
    ownerUserId: ownerUserId,
    contactUserId: contactUserId,
    contactName: contactName,
    contactPhone: contactPhone,
    createdAt: createdAt,
    updatedAt: updatedAt,
  );
}

extension ContactEntityX on ContactEntity {
  ContactModel toModel() => ContactModel(
    id: id,
    ownerUserId: ownerUserId,
    contactUserId: contactUserId,
    contactName: contactName,
    contactPhone: contactPhone,
    createdAt: createdAt,
    updatedAt: updatedAt,
  );
}

extension ContactObxX on ContactObx {
  ContactEntity toEntity() => ContactEntity(
    id: serverId,
    ownerUserId: ownerUserId,
    contactUserId: contactUserId,
    contactName: contactName,
    contactPhone: contactPhone,
    createdAt: createdAt,
    updatedAt: updatedAt,
  );
}

extension ContactListItemModelX on ContactListItemModel {
  ContactListItemEntity toEntity() {
    return ContactListItemEntity(
      contact: contact?.toEntity(),
      user: user?.toEntity(),
      contactName: contactName,
      contactPhone: contactPhone,
    );
  }
}

extension ContactListItemEntityX on ContactListItemEntity {
  ContactListItemModel toModel() {
    return ContactListItemModel(
      contact: contact?.toModel(),
      user: user?.toModel(),
      contactName: contactName,
      contactPhone: contactPhone,
    );
  }
}
