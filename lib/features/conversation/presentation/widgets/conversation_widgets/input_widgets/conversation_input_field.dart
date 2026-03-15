// features/conversation/presentation/widgets/conversation_widgets/input_widgets/conversation_input_field.dart
import 'dart:io';
import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:iconsax_plus/iconsax_plus.dart';
import 'package:uuid/uuid.dart';

import 'package:sawa/features/conversation/presentation/args/conversation_args.dart';
import 'package:sawa/features/conversation/presentation/widgets/conversation_widgets/input_widgets/record_wave_widget.dart';
import '../../../../../../core/utils/enums/message_type.dart';
import '../../../../domain/entity/attachment_entity.dart';
import '../../../../domain/entity/message_entity.dart';
import '../../../../domain/entity/message_media_entity.dart';
import '../../../../domain/entity/message_metadata_entity.dart';
import '../../../../domain/entity/message_status_entity.dart';
import '../../../../../../core/utils/enums/message_status_type.dart';
import '../../../riverpod/conversation_provider.dart';
import '../../../riverpod/notifier/attachment/attachment_picker_notifier.dart';
import '../../../riverpod/notifier/conversation_input/conversation_input_provider.dart';
import 'attachment_preview_strip.dart';
import 'emoji_picker_section.dart';
import 'input_bar.dart';

class ConversationInputField extends ConsumerStatefulWidget {
  final ConversationArgs args;
  const ConversationInputField({required this.args, super.key});

  @override
  ConsumerState<ConversationInputField> createState() =>
      _ConversationInputFieldState();
}

class _ConversationInputFieldState
    extends ConsumerState<ConversationInputField> {
  final TextEditingController _controller = TextEditingController();
  final FocusNode _focusNode = FocusNode();
  final _uuid = const Uuid();

  @override
  void dispose() {
    _controller.dispose();
    _focusNode.dispose();
    super.dispose();
  }

  void _handleEmojiToggle() {
    final notifier = ref.read(conversationInputProvider.notifier);
    final isPickerVisible = ref.read(conversationInputProvider).showEmojiPicker;
    if (isPickerVisible) {
      notifier.hideEmoji();
      _focusNode.requestFocus();
    } else {
      _focusNode.unfocus();
      notifier.toggleEmoji();
    }
  }

  Future<void> _sendMessage() async {
    final caption = _controller.text.trim();
    final attachments = ref.read(attachmentPickerProvider).picked;

    if (caption.isEmpty && attachments.isEmpty) return;

    _controller.clear();

    final notifier = ref.read(
      conversationNotifierProvider(widget.args).notifier,
    );
    final attachmentNotifier = ref.read(attachmentPickerProvider.notifier);

    // ── Case 1: plain text, no attachments ────────────────────────────────
    if (attachments.isEmpty) {
      await notifier.sendMessage(
        content: caption,
        type: MessageType.text,
        metadata: EmptyMetadata(),
      );
      return;
    }

    // Split picked items into two buckets
    final mediaItems = attachments
        .whereType<ImageAttachment>()
        .cast<Attachment>()
        .followedBy(attachments.whereType<VideoAttachment>().cast<Attachment>())
        .toList();

    final docItems = attachments.whereType<DocumentAttachment>().toList();

    // ── Case 2: media (images + videos) → ONE message, ONE RPC ───────────
    if (mediaItems.isNotEmpty) {
      final tempId = 'temp_${_uuid.v4()}';

      // Build optimistic media items using local paths so the UI
      // shows the files instantly before the upload finishes.
      final optimisticMedia = mediaItems.mapIndexed((i, a) {
        final file = switch (a) {
          ImageAttachment(:final file) => (file: file, type: 'image'),
          VideoAttachment(:final file) => (file: file, type: 'video'),
          _ => throw StateError('unreachable'),
        };
        return MessageMediaEntity(
          id: 'temp_media_${_uuid.v4()}',
          messageId: tempId,
          url: 'optimistic://${file.file.path}', // sentinel value
          localPath: file.file.path,
          mediaType: file.type,
          sortOrder: i,
        );
      }).toList();

      final optimisticMessage = MessageEntity(
        id: tempId,
        roomId: 'pending',
        senderId: ref
            .read(conversationNotifierProvider(widget.args).notifier)
            .currentUserId, // Add senderId so it appears as mine
        content: caption, // caption = content for media messages
        type: MessageType.media,
        metadata: EmptyMetadata(),
        isDeleted: false,
        createdAt: DateTime.now(),
        messageStatus: [
          MessageStatusEntity(
            messageId: tempId,
            userId: ref
                .read(conversationNotifierProvider(widget.args).notifier)
                .currentUserId,
            roomId: 'pending',
            status: MessageStatusType.sending,
            updatedAt: DateTime.now(),
          ),
        ],
        mediaItems: optimisticMedia,
      );

      // Show immediately in the UI
      notifier.addOptimisticMessage(optimisticMessage);
      attachmentNotifier.clearMediaOnly();

      // Upload + insert in one shot (handled in the notifier/repo)
      await notifier.sendMediaMessage(
        mediaAttachments: mediaItems,
        caption: caption.isNotEmpty ? caption : null,
        tempId: tempId,
      );
    }

    // ── Case 3: documents → one message per file, sequential ─────────────
    // Each appears in the chat as soon as it is confirmed.
    // If the connection drops mid-way, your existing _pendingQueue handles
    // the remaining items automatically.
    // Clear documents from the strip immediately — don't wait for uploads.
    if (docItems.isNotEmpty) {
      attachmentNotifier.clear();
    }

    for (final doc in docItems) {
      await notifier.sendFileMessage(attachment: doc);
    }
  }

  String _formatDuration(Duration d) {
    final minutes = d.inMinutes.toString().padLeft(2, '0');
    final seconds = (d.inSeconds % 60).toString().padLeft(2, '0');
    return '$minutes:$seconds';
  }

  @override
  Widget build(BuildContext context) {
    final theme = Theme.of(context);

    final showEmojiPicker = ref.watch(
      conversationInputProvider.select((s) => s.showEmojiPicker),
    );
    final isRecording = ref.watch(
      conversationInputProvider.select((s) => s.isRecording),
    );
    final inputNotifier = ref.read(conversationInputProvider.notifier);

    if (isRecording) {
      return Column(
        mainAxisSize: MainAxisSize.min,
        children: [
          Padding(
            padding: const EdgeInsets.all(8),
            child: Row(
              children: [
                StreamBuilder<Duration>(
                  stream: inputNotifier.durationStream,
                  initialData: Duration.zero,
                  builder: (_, snap) => Text(
                    _formatDuration(snap.data ?? Duration.zero),
                    style: theme.textTheme.titleMedium,
                  ),
                ),
                const SizedBox(width: 12),
                Expanded(
                  child: RecordWaveWidget(
                    amplitudeStream: inputNotifier.amplitudeStream,
                    sampleCount: 48,
                    height: 48,
                    color: theme.colorScheme.primary,
                    barWidth: 3,
                    gap: 2,
                    smoothing: 0.2,
                  ),
                ),
              ],
            ),
          ),
          Row(
            mainAxisAlignment: MainAxisAlignment.spaceBetween,
            children: [
              IconButton(
                icon: const Icon(IconsaxPlusLinear.trash),
                onPressed: () async {
                  final result = await inputNotifier.stopRecording();
                  if (result.path != null) {
                    final file = File(result.path!);
                    if (await file.exists()) await file.delete();
                  }
                },
              ),
              IconButton(
                icon: Icon(
                  IconsaxPlusLinear.send_1,
                  color: theme.colorScheme.primary,
                ),
                onPressed: () async {
                  final result = await inputNotifier.stopRecording();
                  if (result.path == null) return;
                  await ref
                      .read(conversationNotifierProvider(widget.args).notifier)
                      .sendMessage(
                        content: result.path!,
                        type: MessageType.audio,
                        metadata: AudioMetadata(
                          waveform: result.waveform,
                          durationMs: result.duration.inMilliseconds,
                          localPath: result.path,
                        ),
                      );
                },
              ),
            ],
          ),
        ],
      );
    }

    return Column(
      mainAxisSize: MainAxisSize.min,
      children: [
        const AttachmentPreviewStrip(),
        InputBar(
          controller: _controller,
          focusNode: _focusNode,
          onSend: _sendMessage,
          onEmojiToggle: _handleEmojiToggle,
        ),
        EmojiPickerSection(
          controller: _controller,
          showEmojiPicker: showEmojiPicker,
        ),
      ],
    );
  }
}

// ── Utility ───────────────────────────────────────────────────────────────────

extension _IndexedMap<T> on List<T> {
  List<R> mapIndexed<R>(R Function(int index, T item) f) => [
    for (var i = 0; i < length; i++) f(i, this[i]),
  ];
}
