import 'dart:async';
import 'package:flutter/foundation.dart';
import 'package:sawa/features/auth/domain/repo/auth_repo.dart';
import 'package:supabase_flutter/supabase_flutter.dart';

class PresenceService {
  final SupabaseClient _supabase;
  final AuthRepo _authRepo;

  // 1. Global: Only used to track MY status (for last_seen_at)
  RealtimeChannel? _globalChannel;

  // 2. Room: Used only when inside a conversation
  RealtimeChannel? _roomChannel;

  PresenceService(this._supabase, this._authRepo);

  // Getter to expose global channel
  RealtimeChannel? get globalChannel => _globalChannel;

  String get _myUserId => _supabase.auth.currentUser!.id;

  // ===========================================================================
  // 1. GLOBAL LIFECYCLE (Last Seen At)
  // Call in main.dart or your Auth Provider
  // ===========================================================================

  Future<void> initialize() async {
    final user = _supabase.auth.currentUser;
    // SAFETY: If no one is logged in, don't do anything
    if (user == null || _globalChannel != null) return;

    _globalChannel = _supabase.channel(
      'presence:global',
      opts: const RealtimeChannelConfig(key: 'user_id'),
    );

    _globalChannel!
        .onPresenceLeave((payload) async {
          // If I am disconnecting (internet lost/crash), update DB
          final meLeft = payload.leftPresences.any(
            (p) => p.payload['user_id'] == _myUserId,
          );
          if (meLeft) await _updateLastSeenToDB();
        })
        .subscribe((status, [_]) async {
          if (status == RealtimeSubscribeStatus.subscribed) {
            await _globalChannel!.track({
              'user_id': _myUserId,
              'online_at': DateTime.now().toIso8601String(),
            });
          }
        });
  }

  Future<void> disconnect() async {
    // 1. MUST update DB BEFORE unsubscribing
    await _updateLastSeenToDB();

    if (_globalChannel != null) {
      // 2. Unsubscribe AFTER the DB update is sent
      await _globalChannel!.unsubscribe();
      _globalChannel = null;
    }
  }

  Future<void> _updateLastSeenToDB() async {
    try {
      await _authRepo.updateLastSeen();
    } catch (e) {
      debugPrint('Last seen update skipped: Not logged in or network error');
    }
  }

  // ===========================================================================
  // 2. CONVERSATION SCREEN (Online & Typing)
  // Call these inside your Chat Screen
  // ===========================================================================
  // In PresenceService
  Stream<RoomStatus> joinRoom(String roomId) {
    // Clean up previous room channel if exists
    _roomChannel?.unsubscribe();

    _roomChannel = _supabase.channel(
      'room_presence:$roomId',
      opts: const RealtimeChannelConfig(key: 'user_id'),
    );

    final controller = StreamController<RoomStatus>();

    _roomChannel!
        .onPresenceSync((_) {
          final List<SinglePresenceState> states = _roomChannel!
              .presenceState();
          final List<String> onlineIds = [];
          final List<String> typingIds = [];

          for (var state in states) {
            for (var presence in state.presences) {
              final data = presence.payload;
              final userId = data['user_id'] as String?;
              final isTyping = data['is_typing'] as bool? ?? false;

              if (userId != null) {
                if (!onlineIds.contains(userId)) {
                  onlineIds.add(userId);
                }
                if (isTyping && userId != _myUserId) {
                  if (!typingIds.contains(userId)) {
                    typingIds.add(userId);
                  }
                }
              }
            }
          }

          if (!controller.isClosed) {
            controller.add(
              RoomStatus(onlineUserIds: onlineIds, typingUserIds: typingIds),
            );
          }
        })
        .subscribe((status, [_]) async {
          if (status == RealtimeSubscribeStatus.subscribed) {
            // Initial track with is_typing = false
            await _roomChannel!.track({
              'user_id': _myUserId,
              'is_typing': false,
              'online_at': DateTime.now().toIso8601String(),
            });
          }
        });

    // Handle stream cancellation
    controller.onCancel = () {
      // Don't unsubscribe here - let the service manage it
      // The channel should persist while user is in the room
    };

    return controller.stream;
  }

  // Add a method to leave the room
  Future<void> leaveRoom() async {
    await _roomChannel?.unsubscribe();
    _roomChannel = null;
  }

  /// Call this when the TextField changes
  Future<void> updateTypingStatus(bool isTyping) async {
    if (_roomChannel == null) return;

    // Updates my state in the channel
    await _roomChannel!.track({'user_id': _myUserId, 'is_typing': isTyping});
  }
}

// Simple model for the stream
class RoomStatus {
  final List<String> onlineUserIds;
  final List<String> typingUserIds;

  RoomStatus({required this.onlineUserIds, required this.typingUserIds});
}
