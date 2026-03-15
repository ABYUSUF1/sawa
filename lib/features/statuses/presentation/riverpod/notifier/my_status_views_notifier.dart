import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:sawa/features/statuses/domain/entities/status_view_entity.dart';

import '../providers/status_provider.dart';

// Watches who has viewed the current user's own statuses.
// Remote-only stream — sourced directly from status_viewer_view.

class MyStatusViewsNotifier extends StreamNotifier<List<StatusViewEntity>> {
  @override
  Stream<List<StatusViewEntity>> build() {
    final repo = ref.watch(statusRepoProvider);
    return repo.watchMyStatusViews();
  }
}
