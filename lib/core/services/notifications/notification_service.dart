// import 'dart:convert';
// import 'package:flutter/foundation.dart';
// import 'package:awesome_notifications/awesome_notifications.dart';
// import 'package:awesome_notifications_fcm/awesome_notifications_fcm.dart';
// import 'package:sawa/main.dart';
// import 'package:supabase/supabase.dart';

// import '../../constants/supabase_tables.dart';
// import 'notification_handlers.dart';

// class NotificationService {
//   final SupabaseClient supabase;
//   final String installationId;

//   NotificationService({required this.supabase, required this.installationId});

//   Future<void> initialize() async {
//     await AwesomeNotifications().initialize(null, [
//       NotificationChannel(
//         channelKey: 'high_importance_channel',
//         channelName: 'Basic Notifications',
//         channelDescription: 'Notification channel for basic tests',
//         importance: NotificationImportance.High,
//         playSound: true,
//       ),
//     ], debug: kDebugMode);

//     bool isAllowed = await AwesomeNotifications().isNotificationAllowed();
//     if (!isAllowed) {
//       await AwesomeNotifications().requestPermissionToSendNotifications();
//     }

//     await AwesomeNotifications().setListeners(
//       onActionReceivedMethod: onActionReceivedHandler,
//     );

//     await AwesomeNotificationsFcm().initialize(
//       onFcmTokenHandle: onFcmTokenHandler,
//       onFcmSilentDataHandle: onSilentDataHandler,
//       debug: kDebugMode,
//     );
//   }

//   Future<void> forceTokenSync() async {
//     String token = await AwesomeNotificationsFcm().requestFirebaseAppToken();
//     if (token.isNotEmpty) {
//       await onFcmTokenHandler(token);
//     }
//   }

//   // helper used in your UI for testing
//   // Future<void> sendTestNotification() async {
//   //   final user = supabase.auth.currentUser;
//   //   if (user == null) return;

//   //   final payload = {
//   //     'record': {
//   //       'user_id': user.id,
//   //       'title': 'Test Notification',
//   //       'body': 'This should appear immediately on your device!',
//   //       'sender_name': 'Tester',
//   //       'id': 'test-record-001',
//   //     },
//   //   };

//   //   final jwt = supabase.auth.currentSession?.accessToken;
//   //   print('JWT: $jwt');

//   //   final response = await supabase.functions.invoke(
//   //     'push-notification',
//   //     body: jsonEncode(payload),
//   //     headers: {
//   //       'Authorization':
//   //           'Bearer eyJhbGciOiJIUzI1NiIsInR5cCI6IkpXVCJ9.eyJpc3MiOiJzdXBhYmFzZSIsInJlZiI6ImtwemlnYm16cnNsZnFzbXp0YW13Iiwicm9sZSI6ImFub24iLCJpYXQiOjE3Njc0NTMzNzAsImV4cCI6MjA4MzAyOTM3MH0.FFsIx_fCZ4x5Nd5PxA9f_R-I5_r3UrQm7Bc9AA8by3M',
//   //       'Content-Type': 'application/json',
//   //     },
//   //   );

//   //   print('Edge function returned: ${response.data}');
//   // }
//   Future<void> sendTestNotification() async {
//     final user = supabase.auth.currentUser;
//     if (user == null) return;

//     final payload = {
//       'record': {
//         'room_id': 'ec1a769f-fe20-4929-930b-7ff2c2c0fc65',
//         'sender_id': user.id,
//         'content': 'Test silent message',
//         'type': 'text',
//         'id': 'test-uuid-${DateTime.now().millisecondsSinceEpoch}',
//       },
//     };

//     try {
//       // Supabase client automatically adds the user's JWT when using .invoke
//       final response = await supabase.functions.invoke(
//         'push-notification',
//         body: jsonEncode(payload),
//         headers: {
//           'Authorization':
//               'Bearer eyJhbGciOiJIUzI1NiIsInR5cCI6IkpXVCJ9.eyJpc3MiOiJzdXBhYmFzZSIsInJlZiI6ImtwemlnYm16cnNsZnFzbXp0YW13Iiwicm9sZSI6ImFub24iLCJpYXQiOjE3Njc0NTMzNzAsImV4cCI6MjA4MzAyOTM3MH0.FFsIx_fCZ4x5Nd5PxA9f_R-I5_r3UrQm7Bc9AA8by3M',
//           'Content-Type': 'application/json',
//         },
//       );
//       print('Response: ${response.data}');
//     } on FunctionException catch (e) {
//       print('Error: ${e.status} - ${e.details}');
//     }
//   }

//   Future<void> clearDevice() async {
//     await supabase
//         .from(SupabaseTables.userDevices)
//         .delete()
//         .eq('installation_id', installationId);
//   }
// }

import 'dart:io';
import 'package:firebase_app_installations/firebase_app_installations.dart';
import 'package:flutter/foundation.dart';
import 'package:awesome_notifications/awesome_notifications.dart';
import 'package:awesome_notifications_fcm/awesome_notifications_fcm.dart';
import 'package:flutter/material.dart';
import 'package:supabase_flutter/supabase_flutter.dart';

class NotificationService {
  final SupabaseClient supabase;
  final String installationId;

  NotificationService({required this.supabase, required this.installationId});

  /// Initialize notification system
  Future<void> initialize() async {
    // 1. Initialize Awesome Notifications
    await AwesomeNotifications().initialize(null, [
      NotificationChannel(
        channelKey: 'high_importance_channel',
        channelName: 'Chat Messages',
        channelDescription: 'Notification channel for chat messages',
        importance: NotificationImportance.High,
        defaultColor: const Color(0xFF25D366),
        ledColor: Colors.white,
        playSound: true,
        enableVibration: true,
      ),
    ], debug: kDebugMode);

    // 2. Request permissions
    bool isAllowed = await AwesomeNotifications().isNotificationAllowed();
    if (!isAllowed) {
      await AwesomeNotifications().requestPermissionToSendNotifications();
    }

    // 3. Set up listeners
    await AwesomeNotifications().setListeners(
      onActionReceivedMethod: onActionReceivedHandler,
      onNotificationCreatedMethod: onNotificationCreatedHandler,
      onNotificationDisplayedMethod: onNotificationDisplayedHandler,
      onDismissActionReceivedMethod: onDismissActionReceivedHandler,
    );

    // 4. Initialize FCM
    await AwesomeNotificationsFcm().initialize(
      onFcmTokenHandle: onFcmTokenHandler,
      onFcmSilentDataHandle: onSilentDataHandler,
      onNativeTokenHandle: onNativeTokenHandler,
      licenseKeys: null, // Only for enterprise
      debug: kDebugMode,
    );

    if (kDebugMode) {
      print('✅ NotificationService initialized');
    }
  }

  /// Force sync FCM token (call after login)
  Future<void> syncToken() async {
    try {
      String token = await AwesomeNotificationsFcm().requestFirebaseAppToken();
      if (token.isNotEmpty) {
        await onFcmTokenHandler(token);
        if (kDebugMode) {
          print('✅ FCM token synced: ${token.substring(0, 20)}...');
        }
      }
    } catch (e) {
      if (kDebugMode) {
        print('❌ Error syncing FCM token: $e');
      }
    }
  }

  /// Clear device from database (call on logout)
  Future<void> clearDevice() async {
    try {
      await supabase
          .from('user_devices')
          .delete()
          .eq('installation_id', installationId);

      if (kDebugMode) {
        print('✅ Device cleared from database');
      }
    } catch (e) {
      if (kDebugMode) {
        print('❌ Error clearing device: $e');
      }
    }
  }

  /// Disable push notifications for this device
  Future<void> disablePush() async {
    try {
      await supabase
          .from('user_devices')
          .update({'push_enabled': false})
          .eq('installation_id', installationId);

      if (kDebugMode) {
        print('✅ Push notifications disabled');
      }
    } catch (e) {
      if (kDebugMode) {
        print('❌ Error disabling push: $e');
      }
    }
  }

  /// Enable push notifications for this device
  Future<void> enablePush() async {
    try {
      await supabase
          .from('user_devices')
          .update({'push_enabled': true})
          .eq('installation_id', installationId);

      await syncToken(); // Re-sync token

      if (kDebugMode) {
        print('✅ Push notifications enabled');
      }
    } catch (e) {
      if (kDebugMode) {
        print('❌ Error enabling push: $e');
      }
    }
  }
}

/// Handle FCM token updates
Future<void> onFcmTokenHandler(String token) async {
  try {
    final supabase = Supabase.instance.client;
    final user = supabase.auth.currentUser;

    if (user == null) {
      if (kDebugMode) {
        print('⚠️ No user logged in, skipping token registration');
      }
      return;
    }

    final installationId = await FirebaseInstallations.instance.getId();

    await supabase.from('user_devices').upsert({
      'user_id': user.id,
      'installation_id': installationId,
      'fcm_token': token,
      'platform': Platform.isAndroid ? 'android' : 'ios',
      'push_enabled': true,
      'last_seen_at': DateTime.now().toIso8601String(),
      'updated_at': DateTime.now().toIso8601String(),
    });

    if (kDebugMode) {
      print('✅ FCM token registered: ${token.substring(0, 20)}...');
    }
  } catch (e) {
    if (kDebugMode) {
      print('❌ Error registering FCM token: $e');
    }
  }
}

/// Handle silent data messages (background notifications)
Future<void> onSilentDataHandler(FcmSilentData data) async {
  try {
    if (kDebugMode) {
      print('📩 Silent data received: ${data.data}');
    }

    final type = data.data?['type'];

    if (type == 'chat_message') {
      final title = data.data?['title'] ?? 'New Message';
      final body = data.data?['body'] ?? '';
      final roomId = data.data?['room_id'];
      final senderId = data.data?['sender_id'];
      final messageId = data.data?['message_id'];

      await AwesomeNotifications().createNotification(
        content: NotificationContent(
          id: DateTime.now().millisecondsSinceEpoch.remainder(100000),
          channelKey: 'high_importance_channel',
          title: title,
          body: body,
          payload: {
            'room_id': roomId ?? '',
            'sender_id': senderId ?? '',
            'message_id': messageId ?? '',
            'type': 'chat_message',
          },
          notificationLayout: NotificationLayout.Messaging,
          category: NotificationCategory.Message,
        ),
      );

      if (kDebugMode) {
        print('✅ Notification created for message: $messageId');
      }
    }
  } catch (e) {
    if (kDebugMode) {
      print('❌ Error handling silent data: $e');
    }
  }
}

/// Handle native token (iOS APNS)
Future<void> onNativeTokenHandler(String token) async {
  if (kDebugMode) {
    print('📱 Native token received: ${token.substring(0, 20)}...');
  }
}

/// Called when notification is created
Future<void> onNotificationCreatedHandler(
  ReceivedNotification notification,
) async {
  if (kDebugMode) {
    print('📬 Notification created: ${notification.id}');
  }
}

/// Called when notification is displayed
Future<void> onNotificationDisplayedHandler(
  ReceivedNotification notification,
) async {
  if (kDebugMode) {
    print('👁️ Notification displayed: ${notification.title}');
  }
}

/// Called when user taps notification
@pragma('vm:entry-point')
Future<void> onActionReceivedHandler(ReceivedAction action) async {
  try {
    if (kDebugMode) {
      print('👆 Notification tapped: ${action.payload}');
    }

    final roomId = action.payload?['room_id'];
    final messageId = action.payload?['message_id'];

    if (roomId != null && roomId.isNotEmpty) {
      // TODO: Navigate to chat room
      // Example: navigatorKey.currentState?.pushNamed(
      //   '/chat',
      //   arguments: {'room_id': roomId, 'message_id': messageId},
      // );

      if (kDebugMode) {
        print('🚀 Should navigate to room: $roomId');
      }
    }
  } catch (e) {
    if (kDebugMode) {
      print('❌ Error handling notification action: $e');
    }
  }
}

/// Called when notification is dismissed
Future<void> onDismissActionReceivedHandler(ReceivedAction action) async {
  if (kDebugMode) {
    print('🗑️ Notification dismissed: ${action.id}');
  }
}
