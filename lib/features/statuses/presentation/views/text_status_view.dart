import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:go_router/go_router.dart';
import 'package:sawa/features/statuses/domain/entities/status_entity.dart';
import 'package:sawa/core/utils/enums/status_media_type.dart';
import 'package:sawa/features/statuses/presentation/riverpod/providers/status_provider.dart';
import '../riverpod/notifier/text_status_notifier/text_status_notifier.dart';
import '../widgets/text_status_widgets/color_picker_panel.dart';
import '../widgets/text_status_widgets/status_text_field.dart';
import '../widgets/text_status_widgets/text_status_top_bar.dart';

class TextStatusView extends ConsumerStatefulWidget {
  const TextStatusView({super.key});

  @override
  ConsumerState<TextStatusView> createState() => _TextStatusViewState();
}

class _TextStatusViewState extends ConsumerState<TextStatusView> {
  late final TextEditingController _controller;
  late final FocusNode _focusNode;

  @override
  void initState() {
    super.initState();
    final initialText = ref.read(textStatusProvider).text;
    _controller = TextEditingController(text: initialText);
    _focusNode = FocusNode();

    _controller.addListener(() {
      ref.read(textStatusProvider.notifier).updateText(_controller.text);
    });

    WidgetsBinding.instance.addPostFrameCallback((_) {
      _focusNode.requestFocus();
    });
  }

  @override
  void dispose() {
    _controller.dispose();
    _focusNode.dispose();
    super.dispose();
  }

  Future<void> _send() async {
    final textState = ref.read(textStatusProvider);
    final text = textState.text.trim();
    if (text.isEmpty) return;

    _focusNode.unfocus();

    final status = StatusEntity(
      id: '',
      userId: '', // repo fills from current session
      mediaType: StatusMediaType.text,
      createdAt: DateTime.now(),
      expiresAt: DateTime.now().add(const Duration(hours: 24)),
      textContent: text,
      backgroundColor:
          '#${textState.backgroundColor.value.toRadixString(16).padLeft(8, '0').substring(2)}',
    );

    await ref.read(statusActionsProvider.notifier).createStatus(status);

    if (!mounted) return;

    // Check if creation failed
    final actionState = ref.read(statusActionsProvider);
    if (actionState.hasError) {
      ScaffoldMessenger.of(context).showSnackBar(
        SnackBar(
          content: Text(actionState.error.toString()),
          behavior: SnackBarBehavior.floating,
        ),
      );
      return;
    }

    // Clear state and pop back to feed
    ref.read(textStatusProvider.notifier).updateText('');
    context.pop();
  }

  @override
  Widget build(BuildContext context) {
    final notifier = ref.read(textStatusProvider.notifier);

    final displayColor = ref.watch(
      textStatusProvider.select((s) => s.previewColor ?? s.backgroundColor),
    );
    final showColorPicker = ref.watch(
      textStatusProvider.select((s) => s.showColorPicker),
    );
    final hasText = ref.watch(
      textStatusProvider.select((s) => s.text.isNotEmpty),
    );
    final charCount = ref.watch(
      textStatusProvider.select((s) => s.text.length),
    );

    // Watch action state to drive loading on the FAB
    final isSending = ref.watch(statusActionsProvider).isLoading;

    final stateText = ref.read(textStatusProvider).text;
    if (_controller.text != stateText) {
      _controller.value = TextEditingValue(
        text: stateText,
        selection: TextSelection.collapsed(offset: stateText.length),
      );
    }

    return AnimatedContainer(
      duration: const Duration(milliseconds: 300),
      curve: Curves.easeInOut,
      color: displayColor,
      child: Scaffold(
        backgroundColor: Colors.transparent,
        resizeToAvoidBottomInset: true,
        floatingActionButton: AnimatedSwitcher(
          duration: const Duration(milliseconds: 220),
          transitionBuilder: (child, animation) => ScaleTransition(
            scale: CurvedAnimation(
              parent: animation,
              curve: Curves.easeOutBack,
            ),
            child: FadeTransition(opacity: animation, child: child),
          ),
          child: hasText
              ? FloatingActionButton(
                  key: const ValueKey('sendBtn'),
                  onPressed: isSending ? null : _send,
                  backgroundColor: Colors.white,
                  foregroundColor: displayColor,
                  elevation: 4,
                  child: isSending
                      ? SizedBox(
                          width: 22,
                          height: 22,
                          child: CircularProgressIndicator(
                            strokeWidth: 2.5,
                            color: displayColor,
                          ),
                        )
                      : const Icon(Icons.send_rounded),
                )
              : const SizedBox.shrink(),
        ),
        body: GestureDetector(
          behavior: HitTestBehavior.translucent,
          onTap: () => showColorPicker
              ? notifier.cancelColor()
              : _focusNode.requestFocus(),
          child: SafeArea(
            child: Column(
              children: [
                TextStatusTopBar(
                  charCount: charCount,
                  onClose: () => context.pop(),
                  onColorPicker: notifier.toggleColorPicker,
                ),

                Expanded(
                  child: StatusTextField(
                    controller: _controller,
                    focusNode: _focusNode,
                  ),
                ),

                AnimatedSwitcher(
                  duration: const Duration(milliseconds: 250),
                  transitionBuilder: (child, animation) => FadeTransition(
                    opacity: animation,
                    child: SlideTransition(
                      position:
                          Tween<Offset>(
                            begin: const Offset(0, 1),
                            end: Offset.zero,
                          ).animate(
                            CurvedAnimation(
                              parent: animation,
                              curve: Curves.easeOutCubic,
                            ),
                          ),
                      child: child,
                    ),
                  ),
                  child: showColorPicker
                      ? ColorPickerPanel(
                          key: const ValueKey('colorPicker'),
                          colors: notifier.colors,
                          selectedColor: displayColor,
                          onColorTap: notifier.previewColor,
                          onCancel: notifier.cancelColor,
                          onDone: notifier.confirmColor,
                        )
                      : const SizedBox.shrink(),
                ),
              ],
            ),
          ),
        ),
      ),
    );
  }
}
