import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:flutter_riverpod/legacy.dart';
import 'package:sawa/core/services/storage/storage_service.dart';
import 'package:sawa/features/chats/presentation/riverpod/chat_rooms_providers.dart';
import '../../../../core/riverpod/supabase_provider.dart';
import '../../../../core/services/connectivity/connectivity_provider.dart';
import '../../../../core/services/local/objectbox/object_box_provider.dart';
import '../../data/data_sources/local/conversation_local_data_source.dart';
import '../../data/data_sources/remote/conversation_remote_data_source.dart';
import '../../data/repo_impl/conversation_repo_impl.dart';
import '../../domain/repo/conversation_repo.dart';
import '../../presentation/args/conversation_args.dart';
import 'notifier/conversation_notifier.dart';
import 'notifier/conversation_state.dart';

// ── Data sources ──────────────────────────────────────────────────────────────

final conversationRemoteDataSourceProvider =
    Provider<ConversationRemoteDataSource>((ref) {
      // ref.read — supabase client is stable for the app's lifetime.
      return ConversationRemoteDataSource(ref.read(supabaseProvider));
    });

final conversationLocalDataSourceProvider =
    Provider<ConversationLocalDataSource>((ref) {
      // ref.read — ObjectBox store is stable for the app's lifetime.
      return ConversationLocalDataSource(ref.read(objectBoxProvider));
    });

// ── Repository ────────────────────────────────────────────────────────────────

final conversationRepoProvider = Provider<ConversationRepo>((ref) {
  final currentUserId = ref.read(supabaseProvider).auth.currentUser?.id;
  if (currentUserId == null) {
    throw StateError('conversationRepoProvider: no authenticated user');
  }
  return ConversationRepoImpl(
    remoteDataSource: ref.read(conversationRemoteDataSourceProvider),
    localDataSource: ref.read(conversationLocalDataSourceProvider),
    chatListLocalDataSource: ref.read(chatRoomsLocalDataSourceProvider),
    chatListRemoteDataSource: ref.read(chatRoomsRemoteDataSourceProvider),
    connectivityService: ref.read(connectivityServiceProvider),
    currentUserId: currentUserId,
    storageService: ref.read(supabaseStorageServiceProvider),
  );
});

// ── Notifier ──────────────────────────────────────────────────────────────────
//
// autoDispose — the notifier is tied to the conversation screen. When the
// user navigates away the subscriptions are cancelled and resources freed.
//
// family<ConversationArgs> — each unique ConversationArgs creates its own
// notifier instance, so multiple conversations can be alive simultaneously
// in the navigation stack without sharing state.

final conversationNotifierProvider = StateNotifierProvider.autoDispose
    .family<ConversationNotifier, ConversationState, ConversationArgs>((
      ref,
      args,
    ) {
      final currentUserId = ref.read(supabaseProvider).auth.currentUser?.id;
      if (currentUserId == null) {
        throw StateError('conversationNotifierProvider: no authenticated user');
      }
      return ConversationNotifier(
        repo: ref.read(conversationRepoProvider),
        connectivityService: ref.read(connectivityServiceProvider),
        currentUserId: currentUserId,
        args: args,
      );
    });
