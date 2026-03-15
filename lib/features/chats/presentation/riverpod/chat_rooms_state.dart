import '../../domain/entity/chat_list_item_entity.dart';

enum ChatListStatus { initial, loading, loaded, loadingMore, error }

class ChatListState {
  final List<ChatListItemEntity> items;
  final ChatListStatus status;
  final bool hasMore;
  final bool includeArchived;
  final String? errorMessage;

  const ChatListState({
    this.items = const [],
    this.status = ChatListStatus.initial,
    this.hasMore = true,
    this.includeArchived = false,
    this.errorMessage,
  });

  bool get isLoading => status == ChatListStatus.loading;
  bool get isLoadingMore => status == ChatListStatus.loadingMore;
  bool get hasError => status == ChatListStatus.error;

  ChatListState copyWith({
    List<ChatListItemEntity>? items,
    ChatListStatus? status,
    bool? hasMore,
    bool? includeArchived,
    String? errorMessage,
  }) {
    return ChatListState(
      items: items ?? this.items,
      status: status ?? this.status,
      hasMore: hasMore ?? this.hasMore,
      includeArchived: includeArchived ?? this.includeArchived,
      errorMessage: errorMessage, // always replaced, null clears it
    );
  }
}
