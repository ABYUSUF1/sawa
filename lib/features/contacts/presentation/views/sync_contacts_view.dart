import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:go_router/go_router.dart';
import 'package:sawa/core/router/app_route_name.dart';
import 'package:sawa/core/utils/constant/layout_constant.dart';
import 'package:sawa/features/contacts/presentation/riverpod/app_contacts_providers.dart';
import 'package:sawa/features/contacts/presentation/riverpod/notifiers/sync_contacts_notifier/sync_contacts_state.dart';

import '../widgets/sync_contacts_widgets/sync_contacts_error_widget.dart';
import '../widgets/sync_contacts_widgets/sync_contacts_loading_widget.dart';

class SyncContactsView extends ConsumerStatefulWidget {
  const SyncContactsView({super.key});

  @override
  ConsumerState<SyncContactsView> createState() => _SyncContactsViewState();
}

class _SyncContactsViewState extends ConsumerState<SyncContactsView>
    with WidgetsBindingObserver {
  @override
  void initState() {
    super.initState();
    // Start listening to App Lifecycle changes
    WidgetsBinding.instance.addObserver(this);
  }

  @override
  void dispose() {
    WidgetsBinding.instance.removeObserver(this);
    super.dispose();
  }

  @override
  void didChangeAppLifecycleState(AppLifecycleState state) {
    // If user comes back to the app (Resumed)
    if (state == AppLifecycleState.resumed) {
      final currentState = ref.read(syncContactsProvider);

      currentState.maybeWhen(
        error: (msg) {
          // Only auto-retry if we were stuck on a permission error
          if (msg.toLowerCase().contains("denied")) {
            ref
                .read(syncContactsProvider.notifier)
                .syncDeviceContactsToServer();
          }
        },
        orElse: () {},
      );
    }
  }

  @override
  Widget build(BuildContext context) {
    // Listen for Success -> Navigate
    ref.listen(syncContactsProvider, (previous, next) {
      next.maybeWhen(
        success: (contacts) {
          ref.read(appContactsNotifierProvider.notifier).setContacts(contacts);
          context.goNamed(AppRouteNames.chats);
        },
        orElse: () {},
      );
    });

    final syncContactsState = ref.watch(syncContactsProvider);
    final theme = Theme.of(context);

    return Scaffold(
      backgroundColor: theme.colorScheme.surfaceContainerHigh,
      body: Center(
        child: ConstrainedBox(
          constraints: const BoxConstraints(maxWidth: kMobileWidth),
          child: syncContactsState.maybeWhen(
            error: (errMessage) => SyncContactsErrorWidget(
              errMessage: errMessage,
              // Pass the notifier logic to the button
              onRetry: () =>
                  ref.read(syncContactsProvider.notifier).retrySync(),
            ),
            // Default to loading (Initial/Loading states)
            orElse: () => const SyncContactsLoadingWidget(),
          ),
        ),
      ),
    );
  }
}
