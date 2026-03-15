import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:sawa/features/statuses/domain/entities/status_entity.dart';
import 'package:sawa/features/statuses/presentation/riverpod/providers/status_provider.dart';

// Watches the current user's own non-expired statuses.
// Backed by the OBX cache stream.

class MyStatusesNotifier extends StreamNotifier<List<StatusEntity>> {
  @override
  Stream<List<StatusEntity>> build() {
    final repo = ref.watch(statusRepoProvider);
    return repo.watchMyStatuses();
  }
}
