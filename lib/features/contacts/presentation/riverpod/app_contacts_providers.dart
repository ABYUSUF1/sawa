import 'package:flutter_riverpod/legacy.dart';
import 'package:riverpod/riverpod.dart';
import 'package:sawa/core/services/local/shared_preference/shared_prefs_provider.dart';
import 'package:sawa/features/contacts/presentation/riverpod/notifiers/sync_contacts_notifier/sync_contacts_state.dart';

import '../../../../core/services/local/objectbox/object_box_provider.dart';
import '../../../../core/services/contacts/contacts_service.dart';
import '../../data/data_sources/local/contacts_local_data_source.dart';
import '../../data/data_sources/remote/contacts_remote_data_source.dart';
import '../../data/repo/contacts_repo_impl.dart';
import '../../domain/repo/contacts_repo.dart';
import 'notifiers/app_contacts_notifier/app_contacts_notifier.dart';
import 'notifiers/app_contacts_notifier/app_contacts_state.dart';
import 'notifiers/sync_contacts_notifier/sync_contacts_notifier.dart';

final appContactsRemoteProvider = Provider<ContactsRemoteDataSource>((ref) {
  // Return an instance of ContactsRemoteDataSource implementation
  return ContactsRemoteDataSource();
});

final appContactsLocalProvider = Provider<ContactsLocalDataSource>((ref) {
  final obx = ref.watch(objectBoxProvider);
  return ContactsLocalDataSource(obx);
});

final appContactsRepoProvider = Provider<ContactsRepo>((ref) {
  // Return an instance of ContactsRepo implementation
  return ContactsRepoImpl(
    remote: ref.read(appContactsRemoteProvider),
    local: ref.read(appContactsLocalProvider),
    contactsService: ref.read(contactsServiceProvider),
    appPreferences: ref.read(appPreferencesProvider),
  );
});

final appContactsNotifierProvider =
    StateNotifierProvider<AppContactsNotifier, AppContactsState>((ref) {
      final contactsRepo = ref.watch(appContactsRepoProvider);
      return AppContactsNotifier(
        const AppContactsState.loading(),
        contactsRepo,
      );
    });

final syncContactsProvider =
    StateNotifierProvider<SyncContactsNotifier, SyncContactsState>((ref) {
      final contactsRepo = ref.watch(appContactsRepoProvider);
      return SyncContactsNotifier(contactsRepo);
    });
