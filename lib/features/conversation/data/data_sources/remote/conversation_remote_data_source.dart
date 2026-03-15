import 'dart:async';
import 'package:flutter/foundation.dart';
import 'package:supabase_flutter/supabase_flutter.dart';
import '../../../../../core/constants/supabase_functions.dart';
import '../../../../../core/constants/supabase_tables.dart';
import '../../../../../core/utils/enums/message_status_type.dart';
import '../../../../../core/utils/enums/message_update_type.dart';
import '../../models/message_model/message_model.dart';
import '../../models/message_status_model/message_status_model.dart';
import '../../models/message_update_model.dart';
import '../../repo_impl/conversation_repo_impl.dart';

class ConversationRemoteDataSource {
  final SupabaseClient _supabase;

  static const Duration _enrichmentDedupeWindow = Duration(milliseconds: 400);

  ConversationRemoteDataSource(this._supabase);

  // ── Fetch ─────────────────────────────────────────────────────────────────

  Future<List<MessageModel>> fetchMessages({
    required String roomId,
    int limit = 30,
    DateTime? beforeTimestamp,
  }) async {
    var query = _supabase
        .from(SupabaseTables.messages)
        .select('*, message_status(*), message_reactions(*), message_media(*)')
        .eq('room_id', roomId)
        .eq('is_deleted', false);

    if (beforeTimestamp != null) {
      query = query.lt('created_at', beforeTimestamp.toUtc().toIso8601String());
    }

    final response = await query
        .order('created_at', ascending: false)
        .limit(limit);

    return response.map((j) => MessageModel.fromJson(j)).toList();
  }

  Future<MessageModel> fetchSingleMessage(String messageId) async {
    final response = await _supabase
        .from(SupabaseTables.messages)
        .select('*, message_status(*), message_reactions(*), message_media(*)')
        .eq('id', messageId)
        .single();

    return MessageModel.fromJson(response);
  }

  // ── Send ──────────────────────────────────────────────────────────────────

  Future<MessageModel> sendMessage({
    required String content,
    required String type,
    String? roomId,
    String? receiverId,
    Map<String, dynamic>? metadata,
    String? replyToId,
  }) async {
    // Always pass all params — omitting optional ones causes Supabase to fail
    // to match the function signature in its schema cache.
    final response = await _supabase.rpc(
      SupabaseFunctions.sendMessage,
      params: {
        'p_room_id': roomId,
        'p_receiver_id': receiverId,
        'p_content': content,
        'p_type': type,
        'p_metadata': metadata ?? {},
        'p_reply_to_id': replyToId,
      },
    );
    return MessageModel.fromJson(response as Map<String, dynamic>);
  }

  Future<MessageModel> sendMediaMessage({
    required String? roomId,
    required String? receiverId,
    required List<MediaUploadItem> mediaItems,
    String? caption,
    String? replyToId,
  }) async {
    // Always pass all params for the same reason.
    final response = await _supabase.rpc(
      SupabaseFunctions.sendMediaMessage,
      params: {
        'p_room_id': roomId,
        'p_receiver_id': receiverId,
        'p_caption': caption ?? '',
        'p_reply_to_id': replyToId,
        'p_media': mediaItems
            .map(
              (item) => {
                'url': item.url,
                'media_type': item.mediaType,
                'sort_order': item.sortOrder,
              },
            )
            .toList(),
      },
    );
    return MessageModel.fromJson(response as Map<String, dynamic>);
  }

  // ── Status RPCs ───────────────────────────────────────────────────────────

  Future<void> markRoomAsRead({
    required String roomId,
    required String lastMessageId,
  }) async {
    await _supabase.rpc(
      SupabaseFunctions.markRoomAsRead,
      params: {'p_room_id': roomId, 'p_last_message_id': lastMessageId},
    );
  }

  Future<void> markMessagesAsDelivered(String roomId) async {
    await _supabase.rpc(
      SupabaseFunctions.markMessagesAsDelivered,
      params: {'p_room_id': roomId},
    );
  }

  Future<void> syncMessageStatuses({
    required String roomId,
    required List<String> messageIds,
    required MessageStatusType status,
  }) async {
    assert(
      status.isServerState,
      'syncMessageStatuses: cannot sync client-only status "$status" to server',
    );
    if (messageIds.isEmpty) return;

    await _supabase.rpc(
      SupabaseFunctions.syncMessageStatuses,
      params: {
        'p_room_id': roomId,
        'p_message_ids': messageIds,
        'p_status': status.name,
      },
    );
  }

  // ── Realtime: messages ────────────────────────────────────────────────────

  Stream<MessageUpdateModel> watchMessages(String roomId) {
    final Map<String, Timer> pendingEnrichments = {};
    final Map<String, int> messageEventCounter = {};

    return _buildRealtimeStream<MessageUpdateModel>(
      channelPrefix: 'msg',
      table: SupabaseTables.messages,
      filterColumn: 'room_id',
      filterValue: roomId,
      onDispose: () {
        for (final t in pendingEnrichments.values) {
          t.cancel();
        }
        pendingEnrichments.clear();
        messageEventCounter.clear();
      },
      onEvent: (payload, emit, isDisposed) async {
        if (payload.eventType == PostgresChangeEvent.delete) {
          final model = MessageModel.fromJson(payload.oldRecord);
          messageEventCounter[model.id] =
              (messageEventCounter[model.id] ?? 0) + 1;
          pendingEnrichments.remove(model.id)?.cancel();
          emit(
            MessageUpdateModel(type: MessageUpdateType.delete, message: model),
          );
          return;
        }

        final isInsert = payload.eventType == PostgresChangeEvent.insert;
        final basic = MessageModel.fromJson(payload.newRecord);

        messageEventCounter[basic.id] =
            (messageEventCounter[basic.id] ?? 0) + 1;
        final currentCounter = messageEventCounter[basic.id]!;

        // Phase 1 — immediate emit with partial data
        emit(
          MessageUpdateModel(
            type: isInsert
                ? MessageUpdateType.insert
                : MessageUpdateType.update,
            message: basic,
          ),
        );

        // Phase 2 — debounced enrichment fetch (also pulls message_media rows)
        pendingEnrichments[basic.id]?.cancel();
        pendingEnrichments[basic.id] = Timer(_enrichmentDedupeWindow, () async {
          pendingEnrichments.remove(basic.id);
          if (isDisposed()) return;

          try {
            final enriched = await fetchSingleMessage(basic.id);

            final latestCounter = messageEventCounter[basic.id] ?? 0;
            if (latestCounter != currentCounter) {
              debugPrint(
                'ConversationRemoteDataSource: discarding stale enrichment for ${basic.id} '
                '(counter $currentCounter -> $latestCounter)',
              );
              return;
            }

            if (!isDisposed()) {
              emit(
                MessageUpdateModel(
                  type: MessageUpdateType.update,
                  message: enriched,
                ),
              );
            }
          } catch (e, st) {
            debugPrint(
              'ConversationRemoteDataSource: enrichment failed for ${basic.id}: $e\n$st',
            );
          }
        });
      },
    );
  }

  // ── Realtime: statuses ────────────────────────────────────────────────────

  Stream<MessageStatusModel> watchMessageStatuses(String roomId) {
    return _buildRealtimeStream<MessageStatusModel>(
      channelPrefix: 'status',
      table: SupabaseTables.messageStatus,
      filterColumn: 'room_id',
      filterValue: roomId,
      onEvent: (payload, emit, isDisposed) async {
        if (payload.eventType == PostgresChangeEvent.delete) return;
        try {
          emit(MessageStatusModel.fromJson(payload.newRecord));
        } catch (e, st) {
          debugPrint(
            'ConversationRemoteDataSource: failed to parse status payload: $e\n$st',
          );
        }
      },
    );
  }

  // ── Generic realtime stream builder ──────────────────────────────────────

  Stream<T> _buildRealtimeStream<T>({
    required String channelPrefix,
    required String table,
    required String filterColumn,
    required String filterValue,
    required Future<void> Function(
      PostgresChangePayload payload,
      void Function(T) emit,
      bool Function() isDisposed,
    )
    onEvent,
    void Function()? onDispose,
  }) {
    late StreamController<T> controller;
    RealtimeChannel? channel;
    bool disposed = false;
    Timer? retryTimer;
    int attempt = 0;

    void subscribe() {
      if (disposed) return;
      try {
        channel?.unsubscribe();
      } catch (_) {}

      final name = '${channelPrefix}_$filterValue';

      channel = _supabase
          .channel(name)
          .onPostgresChanges(
            event: PostgresChangeEvent.all,
            schema: 'public',
            table: table,
            filter: PostgresChangeFilter(
              type: PostgresChangeFilterType.eq,
              column: filterColumn,
              value: filterValue,
            ),
            callback: (payload) async {
              if (disposed || controller.isClosed) return;
              try {
                await onEvent(payload, (value) {
                  if (!disposed && !controller.isClosed) {
                    controller.add(value);
                  }
                }, () => disposed);
              } catch (e, st) {
                debugPrint(
                  'ConversationRemoteDataSource: realtime event error '
                  '[$channelPrefix/$filterValue]: $e\n$st',
                );
              }
            },
          )
          .subscribe((status, [error]) {
            if (disposed) return;
            if (status == RealtimeSubscribeStatus.subscribed) {
              attempt = 0;
            } else if (status == RealtimeSubscribeStatus.channelError ||
                status == RealtimeSubscribeStatus.timedOut) {
              attempt++;
              retryTimer?.cancel();
              retryTimer = Timer(_backoff(attempt), () {
                if (!disposed) subscribe();
              });
            }
          });
    }

    controller = StreamController<T>(
      onListen: subscribe,
      onCancel: () async {
        disposed = true;
        retryTimer?.cancel();
        try {
          onDispose?.call();
        } catch (_) {}
        try {
          await channel?.unsubscribe();
        } catch (_) {}
      },
    );

    return controller.stream;
  }

  // ── Private helpers ───────────────────────────────────────────────────────

  static Duration _backoff(int attempt) {
    const base = 5;
    const max = 60;
    final seconds = (base * (1 << attempt.clamp(0, 10))).clamp(base, max);
    return Duration(seconds: seconds);
  }
}
