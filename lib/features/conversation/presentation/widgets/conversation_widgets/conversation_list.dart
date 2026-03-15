import 'package:flutter/material.dart';
import '../../../domain/entity/message_entity.dart';
import 'date_separator.dart';
import 'message_bubble.dart';
// conversation_list.dart — replace the entire class with this

class ConversationList extends StatefulWidget {
  final List<MessageEntity> messages;
  final bool isLoadingMore;
  final bool isRefreshing;
  final bool hasMore;
  final String currentUserId;
  final VoidCallback onLoadMore;
  final void Function(String messageId) onRetry;

  const ConversationList({
    super.key,
    required this.messages,
    required this.isLoadingMore,
    required this.isRefreshing,
    required this.hasMore,
    required this.currentUserId,
    required this.onLoadMore,
    required this.onRetry,
  });

  @override
  State<ConversationList> createState() => _ConversationListState();
}

class _ConversationListState extends State<ConversationList> {
  final ScrollController _scrollController = ScrollController();
  bool _scrollToBottomOnNextBuild = false;

  @override
  void initState() {
    super.initState();
    _scrollController.addListener(_onScroll);
    // Scroll to bottom on first build
    _scrollToBottomOnNextBuild = true;
  }

  @override
  void didUpdateWidget(ConversationList old) {
    super.didUpdateWidget(old);

    final newCount = widget.messages.length;
    final oldCount = old.messages.length;
    if (newCount <= oldCount) return;

    final firstChanged =
        widget.messages.isNotEmpty &&
        (old.messages.isEmpty ||
            widget.messages.first.id != old.messages.first.id);

    if (firstChanged) {
      // A new message was prepended (visually at bottom in reversed list)
      final isMyMessage =
          widget.messages.first.senderId == widget.currentUserId;
      if (isMyMessage || _isNearBottom) {
        _scrollToBottomOnNextBuild = true;
      }
    }
    // For pagination (items appended at the end = visually top):
    // reverse:true ListView with physics handles this correctly — items
    // added below the viewport don't move the current viewport at all
    // as long as we don't manually interfere with the scroll position.
  }

  @override
  Widget build(BuildContext context) {
    if (_scrollToBottomOnNextBuild) {
      _scrollToBottomOnNextBuild = false;
      WidgetsBinding.instance.addPostFrameCallback((_) {
        if (_scrollController.hasClients) {
          _scrollController.jumpTo(_scrollController.position.minScrollExtent);
        }
      });
    }

    return Expanded(
      child: Stack(
        children: [
          ListView.builder(
            controller: _scrollController,
            reverse: true,
            padding: const EdgeInsets.symmetric(horizontal: 8, vertical: 8),
            itemCount: widget.messages.length + (widget.isLoadingMore ? 1 : 0),
            itemBuilder: (context, index) {
              if (index == widget.messages.length) {
                return const Padding(
                  padding: EdgeInsets.all(16),
                  child: Center(
                    child: CircularProgressIndicator(strokeWidth: 2),
                  ),
                );
              }

              final message = widget.messages[index];
              final prevMessage = index > 0 ? widget.messages[index - 1] : null;
              final nextMessage = index + 1 < widget.messages.length
                  ? widget.messages[index + 1]
                  : null;

              final showDateSeparator =
                  nextMessage == null ||
                  !_isSameDay(message.createdAt, nextMessage.createdAt);

              final sameSenderAsPrev =
                  prevMessage != null &&
                  prevMessage.senderId == message.senderId;
              final sameSenderAsNext =
                  nextMessage != null &&
                  nextMessage.senderId == message.senderId;

              return Column(
                children: [
                  if (showDateSeparator) DateSeparator(date: message.createdAt),
                  Padding(
                    padding: EdgeInsets.only(
                      top: sameSenderAsNext ? 2 : 8,
                      bottom: 2,
                    ),
                    child: MessageBubble(
                      message: message,
                      currentUserId: widget.currentUserId,
                      isFirst: !sameSenderAsNext,
                      isLast: !sameSenderAsPrev,
                      maxWidth: MediaQuery.of(context).size.width * 0.75,
                      onRetry: message.hasFailed
                          ? () => widget.onRetry(message.id)
                          : null,
                    ),
                  ),
                ],
              );
            },
          ),
          if (widget.isRefreshing)
            Positioned(
              top: 0,
              left: 0,
              right: 0,
              child: LinearProgressIndicator(
                minHeight: 2,
                backgroundColor: Colors.transparent,
                color: Theme.of(context).colorScheme.primary.withAlpha(120),
              ),
            ),
          _ScrollToBottomButton(
            controller: _scrollController,
            onTap: () => _scrollController.animateTo(
              _scrollController.position.minScrollExtent,
              duration: const Duration(milliseconds: 250),
              curve: Curves.easeOut,
            ),
          ),
        ],
      ),
    );
  }

  bool get _isNearBottom {
    if (!_scrollController.hasClients) return true;
    return _scrollController.position.pixels >
        _scrollController.position.minScrollExtent + 150;
  }

  void _onScroll() {
    // In reverse list: maxScrollExtent = top (oldest messages)
    if (_scrollController.hasClients &&
        _scrollController.position.pixels >=
            _scrollController.position.maxScrollExtent - 200 &&
        widget.hasMore &&
        !widget.isLoadingMore) {
      widget.onLoadMore();
    }
  }

  bool _isSameDay(DateTime a, DateTime b) =>
      a.year == b.year && a.month == b.month && a.day == b.day;

  @override
  void dispose() {
    _scrollController.dispose();
    super.dispose();
  }
}

class _ScrollToBottomButton extends StatefulWidget {
  final ScrollController controller;
  final VoidCallback onTap;

  const _ScrollToBottomButton({required this.controller, required this.onTap});

  @override
  State<_ScrollToBottomButton> createState() => _ScrollToBottomButtonState();
}

class _ScrollToBottomButtonState extends State<_ScrollToBottomButton> {
  bool _show = false;

  @override
  void initState() {
    super.initState();
    widget.controller.addListener(_onScroll);
  }

  void _onScroll() {
    final shouldShow =
        widget.controller.hasClients && widget.controller.position.pixels > 300;
    if (shouldShow != _show) setState(() => _show = shouldShow);
  }

  @override
  void dispose() {
    widget.controller.removeListener(_onScroll);
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    if (!_show) return const SizedBox.shrink();
    return Positioned(
      bottom: 8,
      right: 8,
      child: FloatingActionButton.small(
        onPressed: widget.onTap,
        child: const Icon(Icons.keyboard_arrow_down),
      ),
    );
  }
}
