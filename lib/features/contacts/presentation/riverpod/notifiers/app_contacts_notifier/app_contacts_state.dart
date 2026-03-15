import 'package:freezed_annotation/freezed_annotation.dart';
import 'package:sawa/features/contacts/domain/entities/contact_list_item_entity.dart';

part 'app_contacts_state.freezed.dart';

@freezed
sealed class AppContactsState with _$AppContactsState {
  const factory AppContactsState.loading() = _Loading;

  const factory AppContactsState.success({
    required List<ContactListItemEntity> appUserContacts,
    @Default('') String searchQuery,
    @Default([]) List<ContactListItemEntity> filteredAppUsers,
    @Default([]) List<ContactListItemEntity> filteredNonAppUsers,
    @Default([]) List<ContactListItemEntity> selectedContacts,
    @Default(false) bool isSelectionMode,
  }) = AppContactsSuccess;

  const factory AppContactsState.error(String message) = _Error;
}
