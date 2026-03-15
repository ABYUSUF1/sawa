import 'package:freezed_annotation/freezed_annotation.dart';
import 'package:sawa/features/contacts/domain/entities/contact_list_item_entity.dart';

part 'sync_contacts_state.freezed.dart';

@freezed
sealed class SyncContactsState with _$SyncContactsState {
  const factory SyncContactsState.initial() = _Initial;

  const factory SyncContactsState.loading() = _Loading;

  const factory SyncContactsState.success(
    List<ContactListItemEntity> contactListItems,
  ) = _Success;

  const factory SyncContactsState.error(String errMessage) = _Error;
}
