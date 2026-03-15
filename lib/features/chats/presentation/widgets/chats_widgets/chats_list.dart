import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import '../../riverpod/chat_filter_provider.dart';
import '../../riverpod/chat_rooms_notifier.dart';
import 'chat_list_item.dart';

class ChatsList extends ConsumerWidget {
  const ChatsList({super.key});

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    debugPrint('🖼️  [UI] ChatsList build() called');

    final state = ref.watch(chatListNotifierProvider);
    final items = ref.watch(filteredChatListProvider);
    final notifier = ref.read(chatListNotifierProvider.notifier);

    debugPrint(
      '🖼️  [UI] ChatsList build() — '
      'status=${state.status} '
      'state.items=${state.items.length} '
      'filteredItems=${items.length}',
    );

    if (state.isLoading && items.isEmpty) {
      return const SliverFillRemaining(
        child: Center(child: CircularProgressIndicator()),
      );
    }

    if (state.hasError && items.isEmpty) {
      return SliverFillRemaining(
        child: Center(
          child: Column(
            mainAxisSize: MainAxisSize.min,
            children: [
              Text(state.errorMessage ?? 'Something went wrong'),
              const SizedBox(height: 12),
              FilledButton(
                onPressed: notifier.refresh,
                child: const Text('Retry'),
              ),
            ],
          ),
        ),
      );
    }

    if (items.isEmpty) {
      return const SliverFillRemaining(
        child: Center(child: Text('No chats found')),
      );
    }

    return SliverMainAxisGroup(
      slivers: [
        SliverList.builder(
          itemCount: items.length,
          itemBuilder: (context, index) {
            if (index == items.length - 5 && state.hasMore) {
              WidgetsBinding.instance.addPostFrameCallback((_) {
                notifier.loadMore();
              });
            }
            final item = items[index];
            return ChatListItem(
              key: ValueKey(item.roomId),
              chatListItem: item,
              index: index,
              onPin: () =>
                  notifier.pinChat(item.roomId, isPinned: !item.isPinned),
              onArchive: () => notifier.archiveChat(
                item.roomId,
                isArchived: !item.isArchived,
              ),
              onMute: () =>
                  notifier.muteChat(item.roomId, isMuted: !item.isMuted),
            );
          },
        ),
        if (state.isLoadingMore)
          const SliverToBoxAdapter(
            child: Padding(
              padding: EdgeInsets.symmetric(vertical: 16),
              child: Center(child: CircularProgressIndicator()),
            ),
          ),
      ],
    );
  }
}
