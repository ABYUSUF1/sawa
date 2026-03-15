import 'package:flutter_riverpod/legacy.dart';
import 'package:sawa/core/utils/functions/get_friendly_failure.dart';
import 'package:sawa/features/contacts/domain/repo/contacts_repo.dart';

import '../../../../domain/entities/contact_list_item_entity.dart';
import 'app_contacts_state.dart';

class AppContactsNotifier extends StateNotifier<AppContactsState> {
  AppContactsNotifier(super.state, this.contactsRepo) {
    fetchContacts();
  }

  final ContactsRepo contactsRepo;
  List<ContactListItemEntity> _allContacts = [];

  // Use phone numbers as unique ids for selection
  final Set<String> _selectedPhones = {};

  // -------------------------
  // Helpers
  // -------------------------
  List<ContactListItemEntity> _selectedContactsFromCache() {
    if (_selectedPhones.isEmpty) return [];
    return _allContacts
        .where((c) => _selectedPhones.contains(c.contactPhone))
        .toList();
  }

  void _emitSelectionState({required bool isSelectionMode}) {
    if (state is! AppContactsSuccess) return;
    final cur = state as AppContactsSuccess;
    state = cur.copyWith(
      selectedContacts: _selectedContactsFromCache(),
      isSelectionMode: isSelectionMode,
    );
  }

  // -------------------------
  // Get Contacts
  // -------------------------
  Future<void> fetchContacts() async {
    state = const AppContactsState.loading();

    try {
      final List<ContactListItemEntity> appUserContacts = await contactsRepo
          .getContactListItems();

      _allContacts = appUserContacts;

      // clear selection when reloading
      _selectedPhones.clear();

      state = AppContactsState.success(
        appUserContacts: appUserContacts,
        searchQuery: '',
        filteredAppUsers: [],
        filteredNonAppUsers: [],
        selectedContacts: [],
        isSelectionMode: false,
      );
    } catch (e) {
      final failure = getFriendlyFailure(e);
      state = AppContactsState.error(failure.errMessage);
    }
  }

  // Refresh (Re Sync contacts)
  Future<void> refreshSyncContacts() async {
    state = const AppContactsState.loading();

    try {
      final List<ContactListItemEntity> contactList = await contactsRepo
          .syncDeviceContactsToServer();

      _allContacts = contactList;

      state = AppContactsState.success(
        appUserContacts: contactList,
        searchQuery: '',
        filteredAppUsers: [],
        filteredNonAppUsers: [],
        selectedContacts: [],
        isSelectionMode: false,
      );
    } catch (e) {
      final failure = getFriendlyFailure(e);
      state = AppContactsState.error(failure.errMessage);
    }
  }

  ContactListItemEntity? getContactByPhoneNumber(String phoneNumber) {
    if (state is! AppContactsSuccess) return null;
    final cur = state as AppContactsSuccess;
    return cur.appUserContacts.firstWhere((c) => c.contactPhone == phoneNumber);
  }

  Future<ContactListItemEntity?> getContactByUserId(String userId) async {
    return await contactsRepo.getContactByUserId(userId);
  }

  // SET CONTACTS by updating the state
  void setContacts(List<ContactListItemEntity> contacts) {
    _allContacts = contacts;
    _selectedPhones.clear();

    state = AppContactsState.success(
      appUserContacts: contacts,
      searchQuery: '',
      filteredAppUsers: [],
      filteredNonAppUsers: [],
      selectedContacts: [],
      isSelectionMode: false,
    );
  }

  // -------------------------
  // Search Contacts
  // -------------------------
  void searchContacts(String query) {
    if (state is! AppContactsSuccess) return;
    final cur = state as AppContactsSuccess;

    if (query.isEmpty) {
      state = cur.copyWith(
        searchQuery: '',
        filteredAppUsers: [],
        filteredNonAppUsers: [],
      );
      return;
    }

    final filteredContacts = _allContacts.where((appContact) {
      return appContact.contactName.toLowerCase().contains(
            query.toLowerCase(),
          ) ||
          appContact.contactPhone.contains(query);
    }).toList();

    final filteredAppUsers = filteredContacts
        .where((c) => c.isAppUser)
        .toList();
    final filteredNonAppUsers = filteredContacts
        .where((c) => !c.isAppUser)
        .toList();

    state = cur.copyWith(
      searchQuery: query,
      filteredAppUsers: filteredAppUsers,
      filteredNonAppUsers: filteredNonAppUsers,
    );
  }

  // -------------------------
  // Clear Search
  // -------------------------
  void clearSearch() {
    if (state is! AppContactsSuccess) return;
    final cur = state as AppContactsSuccess;
    state = cur.copyWith(
      searchQuery: '',
      filteredAppUsers: [],
      filteredNonAppUsers: [],
    );
  }

  // -------------------------
  // Selection API (simplified)
  // -------------------------

  /// Enter selection mode with no selections (used by NewGroupView).
  void enableSelectionMode() {
    _selectedPhones.clear();
    _emitSelectionState(isSelectionMode: true);
  }

  /// Enter selection mode and select the supplied contact
  /// (keeps compatibility with earlier UI calls that used enterSelectionMode).
  void enterSelectionMode(ContactListItemEntity appContact) {
    _selectedPhones.clear();
    _selectedPhones.add(appContact.contactPhone);
    _emitSelectionState(isSelectionMode: true);
  }

  /// Toggle the selection of [appContact].
  /// If we are not in selection mode, we automatically enter it and select the item.
  void toggleContactSelection(ContactListItemEntity appContact) {
    // ensure we only operate in success state
    if (state is! AppContactsSuccess) return;

    final cur = state as AppContactsSuccess;

    // If not in selection mode, start it and select the contact
    if (!cur.isSelectionMode) {
      _selectedPhones.clear();
      _selectedPhones.add(appContact.contactPhone);
      _emitSelectionState(isSelectionMode: true);
      return;
    }

    // Already in selection mode: toggle membership
    if (_selectedPhones.contains(appContact.contactPhone)) {
      _selectedPhones.remove(appContact.contactPhone);
    } else {
      _selectedPhones.add(appContact.contactPhone);
    }

    // If nothing selected, exit selection mode automatically
    final stillHasSelection = _selectedPhones.isNotEmpty;
    _emitSelectionState(isSelectionMode: stillHasSelection);
  }

  /// Exit selection mode and clear selections.
  void exitSelectionMode() {
    if (state is! AppContactsSuccess) return;
    _selectedPhones.clear();
    _emitSelectionState(isSelectionMode: false);
  }

  void clearSelection() => exitSelectionMode();

  // -------------------------
  // Utilities exposed for convenience
  // -------------------------

  /// Returns a copy of currently selected contacts (read-only).
  List<ContactListItemEntity> get selectedContacts =>
      List.unmodifiable(_selectedContactsFromCache());

  int get selectedCount => _selectedPhones.length;
}
