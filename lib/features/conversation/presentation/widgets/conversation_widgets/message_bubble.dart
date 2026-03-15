import 'package:flutter/material.dart';
import '../../../domain/entity/message_entity.dart';
import '../../../../../core/utils/enums/message_type.dart';
import 'message_content.dart';
import 'retry_button.dart';

class MessageBubble extends StatelessWidget {
  final MessageEntity message;
  final double maxWidth;
  final String currentUserId;
  final bool isFirst;
  final bool isLast;
  final VoidCallback? onRetry;

  const MessageBubble({
    super.key,
    required this.message,
    required this.maxWidth,
    required this.currentUserId,
    this.isFirst = true,
    this.isLast = true,
    this.onRetry,
  });

  // Media messages have no padding — the image fills the bubble edge-to-edge.
  // Caption and meta row are padded inside MessageContent itself.
  bool get _isMedia => message.type == MessageType.media;

  @override
  Widget build(BuildContext context) {
    final theme = Theme.of(context);
    final isMine = message.senderId == currentUserId;
    final isDark = theme.brightness == Brightness.dark;

    final bubbleColor = isMine
        ? (isDark
              ? theme.colorScheme.primary.withAlpha(70)
              : theme.colorScheme.primaryContainer)
        : theme.colorScheme.surfaceContainerHigh;

    final textColor = isMine
        ? theme.colorScheme.onPrimaryContainer
        : theme.colorScheme.onSurface;

    final radius = _borderRadius(isMine);

    return Align(
      alignment: isMine ? Alignment.centerRight : Alignment.centerLeft,
      child: Column(
        crossAxisAlignment: isMine
            ? CrossAxisAlignment.end
            : CrossAxisAlignment.start,
        mainAxisSize: MainAxisSize.min,
        children: [
          Container(
            constraints: BoxConstraints(maxWidth: maxWidth),
            // For media: no padding — the grid clips to the bubble shape.
            // For everything else: standard symmetric padding.
            padding: _isMedia
                ? EdgeInsets.zero
                : const EdgeInsets.symmetric(vertical: 8, horizontal: 12),
            decoration: BoxDecoration(color: bubbleColor, borderRadius: radius),
            // ClipRRect so the image grid is clipped by the bubble corners.
            child: ClipRRect(
              borderRadius: radius,
              child: IntrinsicWidth(
                child: MessageContent(
                  message: message,
                  textColor: textColor,
                  currentUserId: currentUserId,
                  isMine: isMine,
                ),
              ),
            ),
          ),
          if (message.hasFailed && onRetry != null)
            RetryButton(onRetry: onRetry!, theme: theme),
        ],
      ),
    );
  }

  BorderRadius _borderRadius(bool isMine) {
    const r = Radius.circular(16);
    const s = Radius.circular(4);
    return isMine
        ? BorderRadius.only(
            topLeft: r,
            topRight: isFirst ? r : s,
            bottomLeft: r,
            bottomRight: isLast ? s : s,
          )
        : BorderRadius.only(
            topLeft: isFirst ? r : s,
            topRight: r,
            bottomLeft: isLast ? s : s,
            bottomRight: r,
          );
  }
}
