import 'dart:async';
import 'package:flutter/foundation.dart';
import 'package:supabase_flutter/supabase_flutter.dart';
import '../../../../../core/constants/supabase_functions.dart';
import '../../../../../core/constants/supabase_tables.dart';
import '../../domain/repo/chat_rooms_repo.dart';
import '../models/chat_list_item_model/chat_list_item_model.dart';
import '../models/chat_list_update_model.dart';

class ChatRoomsRemoteDataSource {
  final SupabaseClient _supabase;

  static const int _pageSize = 30;
  static const Duration _dedupeWindow = Duration(milliseconds: 80);

  ChatRoomsRemoteDataSource(this._supabase);

  String get _currentUserId {
    final user = _supabase.auth.currentUser;
    if (user == null) throw StateError('No authenticated user found.');
    return user.id;
  }

  // ── Fetch ─────────────────────────────────────────────────────────────────

  Future<List<ChatListItemModel>> fetchChatList({
    ChatListCursor? cursor,
    bool includeArchived = false,
  }) async {
    var query = _supabase
        .from(SupabaseTables.vChatList)
        .select()
        .eq('user_id', _currentUserId);

    if (!includeArchived) query = query.eq('is_archived', false);

    if (cursor != null) {
      query = query
          .eq('is_pinned', false)
          .or(
            'updated_at.lt.${cursor.updatedAt.toUtc().toIso8601String()},'
            'and(updated_at.eq.${cursor.updatedAt.toUtc().toIso8601String()},'
            'room_id.lt.${cursor.roomId})',
          );
    }

    final response = await query
        .order('is_pinned', ascending: false)
        .order('updated_at', ascending: false)
        .order('room_id', ascending: false)
        .limit(_pageSize);

    return (response as List)
        .map((j) => ChatListItemModel.fromJson(j as Map<String, dynamic>))
        .toList();
  }

  Future<ChatListItemModel?> fetchChatListItem(String roomId) async {
    debugPrint('🌐 [REMOTE] fetchChatListItem START room=$roomId');
    final sw = Stopwatch()..start();
    try {
      final response = await _supabase
          .from(SupabaseTables.vChatList)
          .select()
          .eq('user_id', _currentUserId)
          .eq('room_id', roomId)
          .maybeSingle();
      sw.stop();
      if (response == null) {
        debugPrint(
          '🌐 [REMOTE] fetchChatListItem NULL room=$roomId '
          'elapsed=${sw.elapsedMilliseconds}ms',
        );
        return null;
      }
      debugPrint(
        '🌐 [REMOTE] fetchChatListItem OK room=$roomId '
        'elapsed=${sw.elapsedMilliseconds}ms',
      );
      return ChatListItemModel.fromJson(response);
    } catch (e, st) {
      sw.stop();
      debugPrint(
        '🌐 [REMOTE] fetchChatListItem ERROR room=$roomId '
        'elapsed=${sw.elapsedMilliseconds}ms: $e\n$st',
      );
      return null;
    }
  }

  Future<ChatListItemModel?> getDirectRoomByUserId(String otherUserId) async {
    final response = await _supabase
        .rpc(
          SupabaseFunctions.getDirectRoomByUserId,
          params: {'other_user_id': otherUserId},
        )
        .maybeSingle();
    return response != null ? ChatListItemModel.fromJson(response) : null;
  }

  // ── Realtime ──────────────────────────────────────────────────────────────

  /// [onConnected] — pass `connectivityService.onConnected` from the repo.
  /// When the stream fires, any pending backoff timer is immediately cancelled
  /// and we reconnect now instead of waiting up to 30 seconds.
  Stream<ChatListUpdateModel> watchChatListUpdates({bool isReconnect = false}) {
    debugPrint('👂 [REMOTE] watchChatListUpdates() called');

    final Map<String, Timer> pendingFetches = {};
    late StreamController<ChatListUpdateModel> controller;
    RealtimeChannel? channel;
    bool isDisposed = false;
    Timer? reconnectTimer;
    int reconnectAttempt = 0;

    // Forward declaration so the connectivity closure can call subscribe().
    late void Function() subscribeNow;

    // ── Debounced single-room fetch ───────────────────────────────────────
    void scheduleFetch(String roomId, String source) {
      if (isDisposed || controller.isClosed) return;
      debugPrint('⏱️  [REMOTE] scheduleFetch room=$roomId source=$source');
      pendingFetches[roomId]?.cancel();
      pendingFetches[roomId] = Timer(_dedupeWindow, () async {
        pendingFetches.remove(roomId);
        if (isDisposed || controller.isClosed) return;
        final model = await fetchChatListItem(roomId);
        if (isDisposed || controller.isClosed) return;
        if (model != null) {
          debugPrint('📤 [REMOTE] controller.add(upsert) room=$roomId');
          controller.add(ChatListUpdateModel.upsert(model));
        } else {
          Future.delayed(const Duration(milliseconds: 200), () async {
            if (isDisposed || controller.isClosed) return;
            final retry = await fetchChatListItem(roomId);
            if (retry != null && !isDisposed && !controller.isClosed) {
              controller.add(ChatListUpdateModel.upsert(retry));
            } else {
              debugPrint(
                '❌ [REMOTE] fetch still null room=$roomId '
                '— check RLS on v_chat_list',
              );
            }
          });
        }
      });
    }

    // ── Payload handler ───────────────────────────────────────────────────
    void handlePayload(PostgresChangePayload payload, String table) {
      debugPrint(
        '⚡ [REALTIME] event=${payload.eventType} table=$table '
        'new=${payload.newRecord}',
      );
      if (isDisposed || controller.isClosed) return;
      try {
        if (payload.eventType == PostgresChangeEvent.delete) {
          final roomId = payload.oldRecord['room_id'] as String?;
          if (roomId == null) return;
          pendingFetches[roomId]?.cancel();
          pendingFetches.remove(roomId);
          controller.add(ChatListUpdateModel.delete(roomId));
          return;
        }
        final roomId = payload.newRecord['room_id'] as String?;
        if (roomId != null) scheduleFetch(roomId, table);
      } catch (e, st) {
        debugPrint('⚡ [REALTIME] handlePayload ERROR: $e\n$st');
      }
    }

    // ── Subscribe ─────────────────────────────────────────────────────────
    subscribeNow = () {
      if (isDisposed) return;
      try {
        channel?.unsubscribe();
      } catch (_) {}

      final uid = _currentUserId;
      final channelName =
          'chat_list_${uid}_${DateTime.now().millisecondsSinceEpoch}';
      debugPrint('🔌 [REALTIME] subscribing channel=$channelName');

      channel = _supabase
          .channel(channelName)
          .onPostgresChanges(
            event: PostgresChangeEvent.all,
            schema: 'public',
            table: SupabaseTables.chatRoomReadState,
            filter: PostgresChangeFilter(
              type: PostgresChangeFilterType.eq,
              column: 'user_id',
              value: uid,
            ),
            callback: (p) {
              debugPrint('🔔 [REALTIME] chatRoomReadState fired');
              handlePayload(p, SupabaseTables.chatRoomReadState);
            },
          )
          .onPostgresChanges(
            event: PostgresChangeEvent.insert,
            schema: 'public',
            table: SupabaseTables.messageStatus,
            filter: PostgresChangeFilter(
              type: PostgresChangeFilterType.eq,
              column: 'user_id',
              value: uid,
            ),
            callback: (p) {
              debugPrint('🔔 [REALTIME] messageStatus fired');
              handlePayload(p, SupabaseTables.messageStatus);
            },
          )
          .subscribe((status, [error]) {
            debugPrint('📡 [REALTIME] status=$status error=$error');
            if (isDisposed) return;

            if (status == RealtimeSubscribeStatus.subscribed) {
              reconnectAttempt = 0;
              reconnectTimer?.cancel();
              reconnectTimer = null;

              if (isReconnect) {
                // Supabase never replays missed events — fetch everything
                // now to catch messages that arrived while offline.
                debugPrint(
                  '🔄 [REALTIME] RECONNECTED (isReconnect=true) — '
                  'fetching all rooms for catch-up',
                );
                _fetchAllAndEmit(controller, () => isDisposed);
              } else {
                debugPrint('✅ [REALTIME] SUBSCRIBED and ready');
              }
              return;
            }

            if (status == RealtimeSubscribeStatus.channelError ||
                status == RealtimeSubscribeStatus.timedOut) {
              // Close the stream with an error so the repo's startRemote()
              // retry loop takes over. That loop already handles connectivity-
              // aware reconnect via _connectivity.onConnected — no need to
              // duplicate backoff logic here.
              debugPrint(
                '🔄 [REALTIME] channel error — closing stream so '
                'repo retry loop can reconnect (it handles connectivity)',
              );
              reconnectTimer?.cancel();
              if (!controller.isClosed) {
                controller.addError(
                  Exception('Realtime channel error: $status error=$error'),
                );
              }
            }
          });
    };

    // ── Controller ────────────────────────────────────────────────────────
    controller = StreamController<ChatListUpdateModel>(
      onListen: () {
        debugPrint('👂 [REMOTE] first listener attached');
        subscribeNow();
      },
      onCancel: () async {
        debugPrint('🛑 [REMOTE] stream cancelled');
        isDisposed = true;
        reconnectTimer?.cancel();
        for (final t in pendingFetches.values) {
          t.cancel();
        }
        pendingFetches.clear();
        try {
          await channel?.unsubscribe();
        } catch (_) {}
      },
    );

    return controller.stream;
  }

  // ── Reconnect catch-up ────────────────────────────────────────────────────

  void _fetchAllAndEmit(
    StreamController<ChatListUpdateModel> controller,
    bool Function() disposed,
  ) {
    Future.microtask(() async {
      if (disposed() || controller.isClosed) return;
      try {
        debugPrint('🔄 [REMOTE] _fetchAllAndEmit: fetching full chat list');
        final models = await fetchChatList(includeArchived: true);
        if (disposed() || controller.isClosed) return;
        debugPrint(
          '🔄 [REMOTE] _fetchAllAndEmit: emitting ${models.length} rooms',
        );
        for (final model in models) {
          if (disposed() || controller.isClosed) return;
          controller.add(ChatListUpdateModel.upsert(model));
        }
      } catch (e) {
        debugPrint('🔄 [REMOTE] _fetchAllAndEmit error: $e');
      }
    });
  }

  // ── Mutations ─────────────────────────────────────────────────────────────

  Future<void> updatePinStatus(String roomId, bool isPinned) => _supabase.rpc(
    SupabaseFunctions.updateChatPreferences,
    params: {'p_room_id': roomId, 'p_is_pinned': isPinned},
  );

  Future<void> updateArchiveStatus(String roomId, bool isArchived) =>
      _supabase.rpc(
        SupabaseFunctions.updateChatPreferences,
        params: {'p_room_id': roomId, 'p_is_archived': isArchived},
      );

  Future<void> updateMuteStatus(String roomId, bool isMuted) => _supabase.rpc(
    SupabaseFunctions.updateChatPreferences,
    params: {'p_room_id': roomId, 'p_is_muted': isMuted},
  );

  Future<void> markMessagesAsDelivered(String roomId) async {
    try {
      await _supabase.rpc(
        SupabaseFunctions.markMessagesAsDelivered,
        params: {'p_room_id': roomId},
      );
    } catch (e) {
      debugPrint('[REMOTE] markMessagesAsDelivered failed room=$roomId: $e');
    }
  }
}
