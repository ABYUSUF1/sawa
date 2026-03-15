import 'package:flutter_riverpod/legacy.dart';
import 'package:riverpod/riverpod.dart';
import '../../../../core/utils/enums/chat_room_type.dart';
import '../../domain/entity/chat_list_item_entity.dart';
import 'chat_rooms_notifier.dart';
import 'chat_search_provider.dart';

enum ChatFilter { all, unread, groups, direct }

final chatFilterProvider = StateProvider<ChatFilter>((ref) => ChatFilter.all);

/// Single provider the list UI consumes.
///
/// Applies the active filter chip and the search query in one pass — avoids
/// two separate where() loops over the full list.
///
/// Search matches on:
///   - chatName (resolved server-side: contact_name ?? phone_number for direct,
///               group_name for groups)
///   - lastMessageContent preview
///   - otherUserId is NOT used for search — it's a UUID, not human-readable.
///     If you need phone search, add a `otherUserPhone` field to the entity
///     and the view.
final filteredChatListProvider = Provider<List<ChatListItemEntity>>((ref) {
  final query = ref.watch(chatSearchQueryProvider).trim().toLowerCase();
  final filter = ref.watch(chatFilterProvider);
  final items = ref.watch(chatListNotifierProvider).items;

  Iterable<ChatListItemEntity> result = items;

  switch (filter) {
    case ChatFilter.unread:
      result = result.where((i) => i.hasUnread);
    case ChatFilter.groups:
      result = result.where((i) => i.roomType == ChatRoomType.group);
    case ChatFilter.direct:
      result = result.where((i) => i.roomType == ChatRoomType.direct);
    case ChatFilter.all:
      break;
  }

  if (query.isNotEmpty) {
    result = result.where((i) {
      final nameMatch = i.chatName.toLowerCase().contains(query);
      final contentMatch =
          i.lastMessageContent?.toLowerCase().contains(query) ?? false;
      return nameMatch || contentMatch;
    });
  }

  return result.toList();
});

/// Number of archived chats that have unread messages.
/// Drives the "Archived" row badge in the chat list.
final archivedCountProvider = Provider<int>((ref) {
  return ref
      .watch(chatListNotifierProvider)
      .items
      .where((i) => i.isArchived && i.hasUnread)
      .length;
});
