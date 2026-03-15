import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';

import '../../../riverpod/notifier/attachment/attachment_picker_notifier.dart';
import 'attach_button.dart';
import 'emoji_toggle_button.dart';
import 'message_text_field.dart';
import 'send_button.dart';

class InputBar extends ConsumerWidget {
  final TextEditingController controller;
  final FocusNode focusNode;
  final VoidCallback onSend;
  final VoidCallback onEmojiToggle;

  const InputBar({
    super.key,
    required this.controller,
    required this.focusNode,
    required this.onSend,
    required this.onEmojiToggle,
  });

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final theme = Theme.of(context);

    final hasAttachments = ref.watch(
      attachmentPickerProvider.select((s) => s.hasAttachments),
    );

    return Container(
      padding: const EdgeInsetsDirectional.only(end: 8, top: 6, bottom: 6),
      decoration: BoxDecoration(
        color: theme.colorScheme.surfaceContainerHigh,
        border: Border(top: BorderSide(color: theme.dividerColor, width: 0.5)),
      ),
      child: Row(
        crossAxisAlignment: CrossAxisAlignment.end,
        children: [
          EmojiToggleButton(onToggle: onEmojiToggle),
          Expanded(
            child: MessageTextField(
              controller: controller,
              focusNode: focusNode,
              onSend: onSend,
              // Hint changes to guide the user when files are picked
              hint: hasAttachments ? 'Add a caption...' : 'Message',
            ),
          ),
          const AttachButton(),
          const SizedBox(width: 4),
          SendButton(onSend: onSend, controller: controller),
        ],
      ),
    );
  }
}
