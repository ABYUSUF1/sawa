import 'package:flutter_riverpod/legacy.dart';
import 'package:sawa/core/utils/functions/get_friendly_failure.dart';
import 'package:sawa/features/contacts/domain/repo/contacts_repo.dart';
import 'package:sawa/features/contacts/presentation/riverpod/notifiers/sync_contacts_notifier/sync_contacts_state.dart';

class SyncContactsNotifier extends StateNotifier<SyncContactsState> {
  final ContactsRepo _repo;

  SyncContactsNotifier(this._repo) : super(const SyncContactsState.initial()) {
    syncDeviceContactsToServer();
  }

  Future<void> syncDeviceContactsToServer() async {
    state = const SyncContactsState.loading();
    try {
      final contacts = await _repo.syncDeviceContactsToServer();
      state = SyncContactsState.success(contacts);
    } catch (e) {
      final errorStr = e.toString();

      // Check for specific permission keywords
      if (errorStr.contains("permanently denied")) {
        state = SyncContactsState.error(errorStr);
      } else if (errorStr.contains("Contacts permission is required")) {
        state = SyncContactsState.error(errorStr);
      } else {
        // Handle generic/network failures
        final failure = getFriendlyFailure(e);
        state = SyncContactsState.error(failure.errMessage);
      }
    }
  }

  Future<void> retrySync() async {
    final currentErr = state.maybeWhen(error: (msg) => msg, orElse: () => '');

    if (currentErr.contains("permanently denied")) {
      // If permanent, open settings and do NOT change state to loading yet
      // (The Observer in the View will trigger the retry when user returns)
      await _repo.openAppSettings();
    } else {
      // Normal retry (Network error or simple denial)
      await syncDeviceContactsToServer();
    }
  }
}
