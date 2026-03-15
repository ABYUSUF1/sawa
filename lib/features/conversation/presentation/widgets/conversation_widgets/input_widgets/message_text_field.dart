import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import '../../../riverpod/notifier/conversation_input/conversation_input_provider.dart';

class MessageTextField extends ConsumerWidget {
  final TextEditingController controller;
  final FocusNode focusNode;
  final VoidCallback onSend;
  final String? hint;

  const MessageTextField({
    super.key,
    required this.controller,
    required this.focusNode,
    required this.onSend,
    this.hint,
  });

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final theme = Theme.of(context);

    return ConstrainedBox(
      constraints: const BoxConstraints(maxHeight: 120),
      child: TextField(
        controller: controller,
        focusNode: focusNode,
        minLines: 1,
        maxLines: 5,
        textCapitalization: TextCapitalization.sentences,
        onTap: () => ref.read(conversationInputProvider.notifier).hideEmoji(),
        // Unfocus when tapping anywhere outside the text field
        onTapOutside: (_) => focusNode.unfocus(),
        onSubmitted: (_) => onSend(),
        decoration: InputDecoration(
          hintText: hint ?? 'Type a message...',
          border: InputBorder.none,
          hintStyle: TextStyle(
            color: theme.colorScheme.onSurfaceVariant.withAlpha(150),
          ),
        ),
      ),
    );
  }
}
