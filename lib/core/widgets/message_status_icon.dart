import 'package:flutter/material.dart';

import '../utils/enums/message_status_type.dart';

Widget messageStatusIcon(MessageStatusType status) {
  switch (status) {
    case MessageStatusType.sending:
      return const Icon(Icons.access_time, size: 16, color: Colors.grey);
    case MessageStatusType.failed:
      return const Icon(Icons.error_outline, size: 16, color: Colors.red);
    case MessageStatusType.sent:
      return const Icon(Icons.check, size: 16, color: Colors.grey);
    case MessageStatusType.delivered:
      return const Icon(Icons.done_all, size: 16, color: Colors.grey);
    case MessageStatusType.read:
      return const Icon(Icons.done_all, size: 16, color: Colors.blue);
  }
}
