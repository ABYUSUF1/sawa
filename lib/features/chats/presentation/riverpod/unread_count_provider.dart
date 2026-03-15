import 'package:riverpod/riverpod.dart';
import 'chat_rooms_notifier.dart';

/// Total unread non-archived chats — drives the bottom nav badge.
final unreadCountProvider = Provider<int>((ref) {
  return ref
      .watch(chatListNotifierProvider)
      .items
      .where((i) => i.hasUnread && !i.isArchived)
      .length;
});

/// Per-room unread count — for individual chat tile badges.
///
/// Returns 0 if the room is not currently in state (e.g. during initial load
/// or if the room is archived and filtered out) rather than throwing.
final roomUnreadCountProvider = Provider.family<int, String>((ref, roomId) {
  final items = ref.watch(chatListNotifierProvider).items;
  final index = items.indexWhere((i) => i.roomId == roomId);
  return index != -1 ? items[index].unreadCount : 0;
});
