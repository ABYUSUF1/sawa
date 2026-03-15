import 'package:flutter/material.dart';
import '../../../../../core/utils/enums/message_status_type.dart';

class MessageStatusIcon extends StatelessWidget {
  final MessageStatusType status;
  const MessageStatusIcon({super.key, required this.status});

  @override
  Widget build(BuildContext context) {
    return switch (status) {
      MessageStatusType.sending => const SizedBox(
        width: 12,
        height: 12,
        child: CircularProgressIndicator(strokeWidth: 1.5, color: Colors.grey),
      ),
      MessageStatusType.sent => const Icon(
        Icons.check,
        size: 15,
        color: Colors.grey,
      ),
      MessageStatusType.delivered => const Icon(
        Icons.done_all,
        size: 15,
        color: Colors.grey,
      ),
      MessageStatusType.read => const Icon(
        Icons.done_all,
        size: 15,
        color: Colors.blue,
      ),
      MessageStatusType.failed => const Icon(
        Icons.error_outline,
        size: 15,
        color: Colors.red,
      ),
    };
  }
}
