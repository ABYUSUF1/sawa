import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:sawa/core/riverpod/notification_provider.dart';
import 'package:supabase_flutter/supabase_flutter.dart';

class TestView extends ConsumerWidget {
  const TestView({super.key});

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final provider = ref.watch(notificationServiceProvider);
    return Scaffold(body: Center(child: TestNotificationButton()));
  }
}

class TestNotificationButton extends StatelessWidget {
  const TestNotificationButton({super.key});

  Future<void> _testNotification(BuildContext context) async {
    final supabase = Supabase.instance.client;
    final user = supabase.auth.currentUser;

    if (user == null) {
      ScaffoldMessenger.of(
        context,
      ).showSnackBar(const SnackBar(content: Text('Please login first')));
      return;
    }

    try {
      // Get a room where you're a member
      final rooms = await supabase
          .from('chat_room_members')
          .select('room_id')
          .eq('user_id', user.id)
          .limit(1);

      if (rooms.isEmpty) {
        ScaffoldMessenger.of(
          context,
        ).showSnackBar(const SnackBar(content: Text('No chat rooms found')));
        return;
      }

      final roomId = rooms.first['room_id'];

      // Call edge function directly
      final response = await supabase.functions.invoke(
        'push-notification',
        body: {
          'record': {
            'id': 'test-${DateTime.now().millisecondsSinceEpoch}',
            'room_id': roomId,
            'sender_id': user.id,
            'content': 'Test notification from Flutter',
            'type': 'text',
          },
        },
        // headers: {
        //   'Authorization':
        //       'Bearer eyJhbGciOiJIUzI1NiIsInR5cCI6IkpXVCJ9.eyJpc3MiOiJzdXBhYmFzZSIsInJlZiI6ImtwemlnYm16cnNsZnFzbXp0YW13Iiwicm9sZSI6ImFub24iLCJpYXQiOjE3Njc0NTMzNzAsImV4cCI6MjA4MzAyOTM3MH0.FFsIx_fCZ4x5Nd5PxA9f_R-I5_r3UrQm7Bc9AA8by3M',
        //   'Content-Type': 'application/json',
        // },
      );

      print('✅ Response: ${response.data}');

      ScaffoldMessenger.of(context).showSnackBar(
        SnackBar(
          content: Text('Notification sent! Check your device.'),
          backgroundColor: Colors.green,
        ),
      );
    } catch (e) {
      print('❌ Error: $e');
      ScaffoldMessenger.of(context).showSnackBar(
        SnackBar(content: Text('Error: $e'), backgroundColor: Colors.red),
      );
    }
  }

  @override
  Widget build(BuildContext context) {
    return ElevatedButton.icon(
      onPressed: () => fullEndToEndTest(),
      icon: const Icon(Icons.notifications_active),
      label: const Text('Test Push Notification'),
      style: ElevatedButton.styleFrom(
        backgroundColor: Colors.orange,
        padding: const EdgeInsets.symmetric(horizontal: 20, vertical: 12),
      ),
    );
  }

  Future<void> sendTestNotification() async {
    final supabase = Supabase.instance.client;
    final user = supabase.auth.currentUser;

    if (user == null) {
      print('❌ No user logged in');
      return;
    }

    try {
      // Get a room where you're a member
      final rooms = await supabase
          .from('chat_room_members')
          .select('room_id')
          .eq('user_id', user.id)
          .limit(1);

      if (rooms.isEmpty) {
        print('❌ No chat rooms found');
        return;
      }

      final roomId = rooms.first['room_id'];

      // Call the TEST function (not the actual push-notification function)
      final response = await supabase.functions.invoke(
        'test-notification', // ← Different function for testing
        body: {'room_id': roomId},
      );

      print('✅ Response: ${response.data}');
      print('📱 Check your device for notification!');
    } catch (e) {
      print('❌ Error: $e');
    }
  }

  // This is the REAL test - send an actual message
  Future<void> testRealFlow() async {
    final supabase = Supabase.instance.client;

    try {
      print('📤 Sending real message...');

      // This triggers: send_message → webhook → push-notification → FCM
      final result = await supabase.rpc(
        'send_message',
        params: {
          'p_room_id': 'ec1a769f-fe20-4929-930b-7ff2c2c0fc65',
          'p_content': 'Real message test - ${DateTime.now()}',
          'p_type': 'text',
        },
      );

      print('✅ Message sent: ${result['id']}');
      print('⏳ Notification should arrive in 2-5 seconds...');
    } catch (e) {
      print('❌ Error: $e');
    }
  }

  Future<void> fullEndToEndTest() async {
    print('🚀 FULL END-TO-END TEST');
    print('========================');

    final supabase = Supabase.instance.client;
    final user = supabase.auth.currentUser;

    if (user == null) {
      print('❌ Not logged in');
      return;
    }

    // 1. Verify device registered
    final devices = await supabase
        .from('user_devices')
        .select('fcm_token, push_enabled')
        .eq('user_id', user.id);

    print('1. ✅ User logged in: ${user.id}');
    print(
      '2. ${devices.isNotEmpty ? "✅" : "❌"} Device registered: ${devices.length} device(s)',
    );

    if (devices.isEmpty) {
      print('   ⚠️  Run: await notificationService.syncToken()');
      return;
    }

    print('3. ✅ FCM token: ${devices.first['fcm_token']?.substring(0, 20)}...');
    print('4. ✅ Push enabled: ${devices.first['push_enabled']}');

    // 2. Get a test room
    final rooms = await supabase
        .from('chat_room_members')
        .select('room_id')
        .eq('user_id', user.id)
        .limit(1);

    if (rooms.isEmpty) {
      print('❌ No rooms found');
      return;
    }

    final roomId = rooms.first['room_id'];
    print('5. ✅ Test room: $roomId');

    // 3. Send message
    print('');
    print('📤 Sending message...');

    final result = await supabase.rpc(
      'send_message',
      params: {
        'p_room_id': roomId,
        'p_content': 'Full test: ${DateTime.now().toIso8601String()}',
        'p_type': 'text',
      },
    );

    print('✅ Message ID: ${result['id']}');
    print('');
    print('⏳ Waiting for notification...');
    print('   → Webhook triggers in ~1 second');
    print('   → Edge function processes');
    print('   → FCM sends notification');
    print('   → Device receives (2-5 seconds total)');
    print('');
    print('📱 CHECK YOUR DEVICE NOW!');
    print('');
    print('🔍 If nothing arrives, check:');
    print('   1. Database → Webhooks → Recent Invocations (should show 200)');
    print(
      '   2. Edge Functions → push-notification → Logs (should show processing)',
    );
    print('   3. Firebase Console → Cloud Messaging (check quota)');

    print('========================');
  }
}
