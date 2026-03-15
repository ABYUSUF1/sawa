import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:sawa/core/services/local/objectbox/object_box_provider.dart';
import 'package:sawa/core/services/storage/storage_service.dart';
import 'package:sawa/features/statuses/domain/entities/status_entity.dart';
import 'package:sawa/features/statuses/domain/entities/status_view_entity.dart';
import 'package:sawa/features/statuses/domain/entities/user_status_group_entity.dart';
import 'package:sawa/features/statuses/domain/repo/status_repo.dart';

import '../../../../../core/riverpod/supabase_provider.dart';
import '../../../data/data_source/status_local_data_source.dart';
import '../../../data/data_source/status_remote_data_source.dart';
import '../../../data/repo_impl/status_repo_impl.dart';
import '../notifier/my_status_views_notifier.dart';
import '../notifier/my_statuses_notifier.dart';
import '../notifier/status_actions_notifier.dart';
import '../notifier/status_feed_notifier.dart';

// ── Infrastructure ─────────────────────────────────────────────────────────
final statusRemoteDataSourceProvider = Provider<StatusRemoteDataSource>(
  (ref) => StatusRemoteDataSource(client: ref.watch(supabaseProvider)),
);

final statusLocalDataSourceProvider = Provider<StatusLocalDataSource>(
  (ref) => StatusLocalDataSource(obx: ref.watch(objectBoxProvider)),
);

// ── Repository ─────────────────────────────────────────────────────────────

final statusRepoProvider = Provider<StatusRepo>(
  (ref) => StatusRepoImpl(
    remote: ref.watch(statusRemoteDataSourceProvider),
    local: ref.watch(statusLocalDataSourceProvider),
    supabase: ref.watch(supabaseProvider),
    storage: ref.watch(supabaseStorageServiceProvider),
  ),
);

// ── Notifiers ──────────────────────────────────────────────────────────────

final statusFeedProvider =
    StreamNotifierProvider<StatusFeedNotifier, List<UserStatusGroupEntity>>(
      StatusFeedNotifier.new,
    );

final myStatusesProvider =
    StreamNotifierProvider<MyStatusesNotifier, List<StatusEntity>>(
      MyStatusesNotifier.new,
    );

final myStatusViewsProvider =
    StreamNotifierProvider<MyStatusViewsNotifier, List<StatusViewEntity>>(
      MyStatusViewsNotifier.new,
    );

final statusActionsProvider =
    AsyncNotifierProvider<StatusActionsNotifier, void>(
      StatusActionsNotifier.new,
    );
