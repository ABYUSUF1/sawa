import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import '../../../domain/entity/message_entity.dart';
import '../../args/conversation_args.dart';
import '../../riverpod/conversation_provider.dart';
import 'conversation_list.dart';

class ConversationBody extends ConsumerWidget {
  final ConversationArgs args;
  final String currentUserId;
  final List<MessageEntity> messages;
  final bool isLoadingMore;
  final bool isRefreshing; // ← add
  final bool hasMore;

  const ConversationBody({
    super.key,
    required this.args,
    required this.currentUserId,
    required this.messages,
    required this.isLoadingMore,
    required this.isRefreshing,
    required this.hasMore,
  });

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final notifier = ref.read(conversationNotifierProvider(args).notifier);

    return ConversationList(
      messages: messages,
      isLoadingMore: isLoadingMore,
      isRefreshing: isRefreshing,
      hasMore: hasMore,
      currentUserId: currentUserId,
      onLoadMore: notifier.loadMore,
      onRetry: notifier.retryMessage,
    );
  }
}
