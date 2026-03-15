import 'package:riverpod/riverpod.dart';
import 'package:sawa/core/riverpod/supabase_provider.dart';
import '../../../../core/services/connectivity/connectivity_provider.dart';
import '../../data/data_source/chats_local_data_source.dart';
import '../../data/data_source/chats_remote_data_source.dart';
import '../../data/repo_impl/chat_rooms_repo_impl.dart';
import '../../domain/repo/chat_rooms_repo.dart';

// ── Auth ──────────────────────────────────────────────────────────────────────

/// Current authenticated user ID — read-only, throws if unauthenticated.
/// Exposed so notifiers can read it without going through the full repo.
final currentUserIdProvider = Provider<String>((ref) {
  final id = ref.read(supabaseProvider).auth.currentUser?.id;
  if (id == null)
    throw StateError('currentUserIdProvider: no authenticated user');
  return id;
});

// ── Data sources ──────────────────────────────────────────────────────────────

final chatRoomsRemoteDataSourceProvider = Provider<ChatRoomsRemoteDataSource>((
  ref,
) {
  // Use ref.read — supabase client is stable for the lifetime of the app.
  final supabase = ref.read(supabaseProvider);
  return ChatRoomsRemoteDataSource(supabase);
});

/// Override this in ProviderScope after ObjectBox is initialised:
///
/// ```dart
/// ProviderScope(
///   overrides: [
///     chatRoomsLocalDataSourceProvider.overrideWithValue(
///       ChatRoomsLocalDataSource(objectBoxService),
///     ),
///   ],
/// )
/// ```
final chatRoomsLocalDataSourceProvider = Provider<ChatRoomsLocalDataSource>((
  ref,
) {
  throw UnimplementedError(
    'chatRoomsLocalDataSourceProvider must be overridden in ProviderScope '
    'after ObjectBox is initialised.',
  );
});

// ── Repository ────────────────────────────────────────────────────────────────

final chatRoomsRepoProvider = Provider<ChatRoomsRepo>((ref) {
  return ChatRoomsRepoImpl(
    remoteDataSource: ref.read(chatRoomsRemoteDataSourceProvider),
    localDataSource: ref.read(chatRoomsLocalDataSourceProvider),
    currentUserId: ref.read(currentUserIdProvider),
    connectivity: ref.read(connectivityServiceProvider),
  );
});
