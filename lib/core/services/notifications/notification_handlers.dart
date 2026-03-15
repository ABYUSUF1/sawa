// import 'dart:io';
// import 'package:awesome_notifications/awesome_notifications.dart';
// import 'package:awesome_notifications_fcm/awesome_notifications_fcm.dart';
// import 'package:firebase_app_installations/firebase_app_installations.dart';
// import 'package:flutter/foundation.dart';
// import 'package:supabase_flutter/supabase_flutter.dart';

// /// 🔑 REQUIRED
// @pragma('vm:entry-point')
// Future<void> onFcmTokenHandler(String token) async {
//   final supabase = Supabase.instance.client;
//   final user = supabase.auth.currentUser;
//   if (user == null) return;

//   final installationId = await FirebaseInstallations.instance.getId();
//   final now = DateTime.now().toIso8601String();

//   await supabase.from('user_devices').upsert({
//     'user_id': user.id,
//     'installation_id': installationId,
//     'fcm_token': token,
//     'platform': Platform.operatingSystem,
//     'push_enabled': true,
//     'updated_at': now,
//     'last_seen_at': now,
//   }, onConflict: 'installation_id');

//   debugPrint('[FCM] Token saved');
// }

// /// 🔥 THIS IS THE MOST IMPORTANT ONE
// @pragma('vm:entry-point')
// Future<void> onSilentDataHandler(FcmSilentData data) async {
//   // ADD THIS LINE TO DEBUG
//   debugPrint('--- SILENT DATA RECEIVED ---');
//   debugPrint('Data: ${data.data}');

//   // Map keys from the Edge Function
//   final String title = data.data?['title'] ?? 'New Message';
//   final String body = data.data?['body'] ?? '';
//   final String roomId = data.data?['room_id'] ?? '';
//   final String messageId = data.data?['message_id'] ?? '';

//   await AwesomeNotifications().createNotification(
//     content: NotificationContent(
//       id: messageId.hashCode, // Unique ID based on message UUID
//       channelKey: 'high_importance_channel',
//       title: title,
//       body: body,
//       category: NotificationCategory.Message,
//       // Pass everything to the payload for the action handler
//       payload: Map<String, String>.from(data.data ?? {}),
//     ),
//     actionButtons: [
//       NotificationActionButton(
//         key: 'REPLY',
//         label: 'Reply',
//         requireInputText: true,
//       ),
//       NotificationActionButton(
//         key: 'MARK_READ',
//         label: 'Mark as read',
//         actionType: ActionType.SilentAction, // Doesn't open the app
//       ),
//     ],
//   );
// }

// @pragma('vm:entry-point')
// Future<void> onActionReceivedHandler(ReceivedAction action) async {
//   final supabase = Supabase.instance.client;
//   final String? roomId = action.payload?['room_id'];
//   final String? messageId = action.payload?['message_id'];

//   if (action.buttonKeyPressed == 'MARK_READ' && roomId != null) {
//     // Call your existing RPC function
//     await supabase.rpc(
//       'mark_room_as_read',
//       params: {'p_room_id': roomId, 'p_last_message_id': messageId},
//     );
//     // Dismiss the notification
//     AwesomeNotifications().dismiss(action.id!);
//   }

//   if (action.buttonKeyPressed == 'REPLY' &&
//       roomId != null &&
//       action.buttonKeyInput.isNotEmpty) {
//     // You can call your send_message RPC here directly!
//     await supabase.rpc(
//       'send_message',
//       params: {
//         'p_room_id': roomId,
//         'p_content': action.buttonKeyInput,
//         'p_type': 'text',
//       },
//     );
//   }
// }
