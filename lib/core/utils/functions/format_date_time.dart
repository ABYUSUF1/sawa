import 'package:easy_localization/easy_localization.dart';

String formatDateTime(DateTime dateTime) {
  final localTime = dateTime.toLocal();
  final now = DateTime.now();
  final difference = now.difference(localTime);

  if (difference.inMinutes < 1) return 'Just now';
  if (difference.inHours < 24 && localTime.day == now.day) {
    return DateFormat('h:mm a').format(localTime);
  }
  if (difference.inDays == 1 ||
      (difference.inHours < 48 && localTime.day == now.day - 1)) {
    return 'Yesterday';
  }
  return DateFormat('dd/MM/yyyy').format(localTime);
}
