import 'package:riverpod/riverpod.dart';
import '../../domain/entity/chat_list_item_entity.dart';
import 'chat_rooms_providers.dart';

/// Async provider that looks up (or confirms) a direct room with [otherUserId].
/// Family-keyed so each contact has its own independent AsyncValue.
///
/// Usage: ref.watch(directRoomProvider('some-user-id'))
final directRoomProvider = FutureProvider.family<ChatListItemEntity?, String>((
  ref,
  otherUserId,
) {
  return ref.watch(chatRoomsRepoProvider).findDirectRoomByUserId(otherUserId);
});
