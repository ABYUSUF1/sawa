import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import '../../../riverpod/notifier/conversation_input/conversation_input_provider.dart';

class EmojiToggleButton extends ConsumerWidget {
  final VoidCallback onToggle;
  const EmojiToggleButton({super.key, required this.onToggle});

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final showEmoji = ref.watch(
      conversationInputProvider.select((s) => s.showEmojiPicker),
    );
    final theme = Theme.of(context);

    return IconButton(
      icon: AnimatedSwitcher(
        duration: const Duration(milliseconds: 200),
        child: Icon(
          showEmoji
              ? Icons.keyboard_alt_outlined
              : Icons.emoji_emotions_outlined,
          key: ValueKey(showEmoji),
        ),
      ),
      color: showEmoji
          ? theme.colorScheme.primary
          : theme.colorScheme.onSurfaceVariant,
      onPressed: onToggle,
    );
  }
}
