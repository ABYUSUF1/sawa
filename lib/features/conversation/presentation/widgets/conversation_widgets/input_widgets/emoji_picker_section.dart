import 'package:emoji_picker_flutter/emoji_picker_flutter.dart';
import 'package:flutter/material.dart';

class EmojiPickerSection extends StatelessWidget {
  final TextEditingController controller;
  final bool showEmojiPicker;

  const EmojiPickerSection({
    super.key,
    required this.controller,
    required this.showEmojiPicker,
  });

  @override
  Widget build(BuildContext context) {
    final theme = Theme.of(context);

    // AnimatedSize smoothly collapses/expands the height.
    // Offstage keeps the widget alive (preserving scroll & search state)
    // but removes it from the layout when hidden.
    return AnimatedSize(
      duration: const Duration(milliseconds: 250),
      curve: Curves.easeInOut,
      child: Offstage(
        offstage: !showEmojiPicker,
        child: SizedBox(
          height: 280,
          child: EmojiPicker(
            textEditingController: controller,
            config: Config(
              height: 280,
              checkPlatformCompatibility: true,
              emojiViewConfig: EmojiViewConfig(
                backgroundColor: theme.colorScheme.surfaceContainerHigh,
              ),
              categoryViewConfig: CategoryViewConfig(
                backgroundColor: theme.colorScheme.surfaceContainerHigh,
                iconColor: theme.colorScheme.onSurfaceVariant,
                iconColorSelected: theme.colorScheme.primary,
                indicatorColor: theme.colorScheme.primary,
              ),
              bottomActionBarConfig: BottomActionBarConfig(
                backgroundColor: theme.colorScheme.surfaceContainerHigh,
                buttonColor: theme.colorScheme.primary,
                buttonIconColor: theme.colorScheme.onPrimary,
              ),
              searchViewConfig: SearchViewConfig(
                backgroundColor: theme.colorScheme.surfaceContainerHigh,
                buttonIconColor: theme.colorScheme.onSurfaceVariant,
              ),
            ),
          ),
        ),
      ),
    );
  }
}
