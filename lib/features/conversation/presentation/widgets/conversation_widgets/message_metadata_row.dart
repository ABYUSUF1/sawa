import 'package:easy_localization/easy_localization.dart';
import 'package:flutter/material.dart';
import '../../../domain/entity/message_entity.dart';
import '../../../domain/entity/message_metadata_entity.dart';
import 'message_status_icon.dart';

class MessageMetadataRow extends StatelessWidget {
  final MessageEntity message;
  final bool isMine;
  final String currentUserId;
  final bool showDuration;

  /// When non-null, overrides the static total duration with the live elapsed
  /// time (e.g. 0:07 while playing). When null, the total duration is shown.
  final Duration? elapsed;

  const MessageMetadataRow({
    super.key,
    required this.message,
    required this.isMine,
    required this.currentUserId,
    this.showDuration = false,
    this.elapsed,
  });

  @override
  Widget build(BuildContext context) {
    final theme = Theme.of(context);
    final metadataColor = theme.colorScheme.onSurfaceVariant;

    return Row(
      mainAxisSize: MainAxisSize.min,
      children: [
        if (showDuration && message.metadata is AudioMetadata) ...[
          Text(
            elapsed != null
                // Playing: count up from 0:00
                ? _formatDuration(elapsed!)
                // Idle: show total duration
                : _formatDuration(
                    Duration(
                      milliseconds:
                          (message.metadata as AudioMetadata).durationMs,
                    ),
                  ),
            style: TextStyle(fontSize: 10, color: metadataColor),
          ),
        ],
        const Spacer(),
        Text(
          DateFormat('h:mm a').format(message.createdAt.toLocal()),
          style: TextStyle(fontSize: 10, color: metadataColor),
        ),
        if (isMine) ...[
          const SizedBox(width: 4),
          MessageStatusIcon(status: message.displayStatus(currentUserId)),
        ],
      ],
    );
  }

  String _formatDuration(Duration d) {
    final minutes = d.inMinutes.toString();
    final seconds = (d.inSeconds % 60).toString().padLeft(2, '0');
    return '$minutes:$seconds';
  }
}
