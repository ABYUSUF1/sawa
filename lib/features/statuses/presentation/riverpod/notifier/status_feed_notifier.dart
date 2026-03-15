import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:sawa/features/statuses/domain/entities/user_status_group_entity.dart';
import 'package:sawa/features/statuses/presentation/riverpod/providers/status_provider.dart';

// Watches all non-expired statuses from contacts + own, grouped by user.
// Backed by the OBX cache stream — emits immediately from local data,
// then updates as background sync pulls from remote.

class StatusFeedNotifier extends StreamNotifier<List<UserStatusGroupEntity>> {
  @override
  Stream<List<UserStatusGroupEntity>> build() {
    final repo = ref.watch(statusRepoProvider);
    return repo.watchStatuses();
  }
}
