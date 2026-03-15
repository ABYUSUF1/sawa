import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:sawa/features/statuses/domain/entities/status_entity.dart';
import '../providers/status_provider.dart';

class StatusActionsNotifier extends AsyncNotifier<void> {
  @override
  Future<void> build() async {}

  Future<void> createStatus(StatusEntity status) async {
    state = const AsyncLoading();
    state = await AsyncValue.guard(
      () => ref.read(statusRepoProvider).createStatus(status),
    );
  }

  Future<void> viewStatus(String statusId) async {
    // viewStatus is fire-and-forget in the UI — no loading state needed.
    // Errors are silently swallowed since failing to record a view is
    // non-critical and should not surface to the user.
    try {
      await ref.read(statusRepoProvider).viewStatus(statusId);
    } catch (_) {}
  }

  Future<void> deleteStatus(String statusId) async {
    state = const AsyncLoading();
    state = await AsyncValue.guard(
      () => ref.read(statusRepoProvider).deleteStatus(statusId),
    );
  }

  void purgeExpired() {
    ref.read(statusRepoProvider).purgeExpired();
  }
}
