import 'package:animate_do/animate_do.dart';
import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:iconsax_plus/iconsax_plus.dart';
import 'package:path_provider/path_provider.dart';

import '../../../riverpod/notifier/attachment/attachment_picker_notifier.dart';
import '../../../riverpod/notifier/conversation_input/conversation_input_provider.dart';
import '../../../riverpod/notifier/conversation_input/conversation_input_state.dart';

class SendButton extends ConsumerStatefulWidget {
  final VoidCallback onSend;
  final TextEditingController controller;

  const SendButton({super.key, required this.onSend, required this.controller});

  @override
  ConsumerState<SendButton> createState() => _SendButtonState();
}

class _SendButtonState extends ConsumerState<SendButton> {
  @override
  void initState() {
    super.initState();
    widget.controller.addListener(_onChanged);
  }

  @override
  void dispose() {
    widget.controller.removeListener(_onChanged);
    super.dispose();
  }

  void _onChanged() {
    ref
        .read(conversationInputProvider.notifier)
        .updateText(widget.controller.text);
  }

  Future<String> _buildTempFilePath() async {
    final dir = await getTemporaryDirectory();
    final fileName = 'voice_${DateTime.now().millisecondsSinceEpoch}.m4a';
    return '${dir.path}/$fileName';
  }

  @override
  Widget build(BuildContext context) {
    final hasText = ref.watch(
      conversationInputProvider.select((s) => s.canSend),
    );
    final isSending = ref.watch(
      conversationInputProvider.select((s) => s.isSending),
    );
    final isRecording = ref.watch(
      conversationInputProvider.select((s) => s.isRecording),
    );

    final hasAttachments = ref.watch(
      attachmentPickerProvider.select((s) => s.hasAttachments),
    );

    final canSend = hasText || hasAttachments;

    final theme = Theme.of(context);

    return GestureDetector(
      onTap: () async {
        // If there's content to send, send it
        if (canSend) {
          widget.onSend();
          return;
        }

        // No text → toggle recording
        final notifier = ref.read(conversationInputProvider.notifier);

        if (isRecording) {
          // stop recording
          await notifier.stopRecording();
        } else {
          // build temp path and start recording
          final path = await _buildTempFilePath();
          await notifier.startRecording(path);
        }
      },
      child: AnimatedContainer(
        duration: const Duration(milliseconds: 200),
        width: 44,
        height: 44,
        decoration: BoxDecoration(
          color: isSending
              ? theme.colorScheme.primary.withAlpha(120)
              : theme.colorScheme.primary,
          shape: BoxShape.circle,
        ),
        child: Center(
          child: isSending
              ? const SizedBox(
                  width: 20,
                  height: 20,
                  child: CircularProgressIndicator(
                    strokeWidth: 2,
                    color: Colors.white,
                  ),
                )
              : FadeInLeft(
                  key: ValueKey(canSend),
                  from: 8,
                  duration: const Duration(milliseconds: 200),
                  child: Icon(
                    canSend
                        ? IconsaxPlusBold.send_2
                        : IconsaxPlusBold.microphone,
                    color: theme.colorScheme.onPrimary,
                    size: 20,
                  ),
                ),
        ),
      ),
    );
  }
}
