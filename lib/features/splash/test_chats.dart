// import 'dart:async';
// import 'package:flutter/material.dart';
// import 'package:flutter/services.dart';
// import 'package:supabase_flutter/supabase_flutter.dart';

// // ── Model ─────────────────────────────────────────────────────────────────────

// enum TestStatus { idle, running, passed, failed }

// class TestResult {
//   final String name;
//   final String description;
//   TestStatus status;
//   String? detail;
//   Duration? duration;

//   TestResult({
//     required this.name,
//     required this.description,
//     this.status = TestStatus.idle,
//   });
// }

// // ── Screen ────────────────────────────────────────────────────────────────────

// class TestChats extends StatefulWidget {
//   const TestChats({super.key});

//   @override
//   State<TestChats> createState() => _TestChatsState();
// }

// class _TestChatsState extends State<TestChats> {
//   late final SupabaseClient _supabase;
//   late final String _userId;
//   bool _runningAll = false;

//   final _otherUserIdController = TextEditingController();

//   late final List<TestResult> _tests = [
//     TestResult(name: '1. Auth', description: 'Current user is authenticated'),
//     TestResult(
//       name: '2. v_chat_list',
//       description: 'View returns rows for current user',
//     ),
//     TestResult(
//       name: '3. messages',
//       description: 'Can read messages table (RLS)',
//     ),
//     TestResult(
//       name: '4. message_status',
//       description: 'Can read message_status table (RLS)',
//     ),
//     TestResult(
//       name: '5. chat_room_members',
//       description: 'Can read own membership rows (RLS)',
//     ),
//     TestResult(
//       name: '6. chat_rooms',
//       description: 'Can read rooms user belongs to (RLS)',
//     ),
//     TestResult(
//       name: '7. Realtime: messages',
//       description: 'Realtime channel on messages table subscribes successfully',
//     ),
//     TestResult(
//       name: '8. Realtime: message_status',
//       description: 'Realtime channel on message_status subscribes successfully',
//     ),
//     TestResult(
//       name: '9. Realtime: chat_room_members',
//       description:
//           'Realtime channel on chat_room_members subscribes successfully',
//     ),
//     TestResult(
//       name: '10. send_message RPC',
//       description: 'Calling send_message RPC returns a valid message row',
//     ),
//     TestResult(
//       name: '11. Post-send v_chat_list',
//       description: 'After send, v_chat_list contains the new room',
//     ),
//   ];

//   @override
//   void initState() {
//     super.initState();
//     _supabase = Supabase.instance.client;
//     _userId = _supabase.auth.currentUser?.id ?? '';
//   }

//   @override
//   void dispose() {
//     _otherUserIdController.dispose();
//     super.dispose();
//   }

//   // ── Test runners ───────────────────────────────────────────────────────────

//   Future<void> _runAll() async {
//     final otherUserId = _otherUserIdController.text.trim();
//     setState(() => _runningAll = true);
//     for (final test in _tests) {
//       await _runTest(test, otherUserId: otherUserId);
//     }
//     setState(() => _runningAll = false);
//   }

//   Future<void> _runTest(TestResult test, {String? otherUserId}) async {
//     setState(() {
//       test.status = TestStatus.running;
//       test.detail = null;
//       test.duration = null;
//     });

//     final sw = Stopwatch()..start();
//     try {
//       String? detail;
//       switch (test.name.split('.').first) {
//         case '1':
//           detail = await _testAuth();
//         case '2':
//           detail = await _testChatListView();
//         case '3':
//           detail = await _testMessagesRls();
//         case '4':
//           detail = await _testMessageStatusRls();
//         case '5':
//           detail = await _testMembersRls();
//         case '6':
//           detail = await _testChatRoomsRls();
//         case '7':
//           detail = await _testRealtimeMessages();
//         case '8':
//           detail = await _testRealtimeMessageStatus();
//         case '9':
//           detail = await _testRealtimeMembers();
//         case '10':
//           detail = await _testSendMessageRpc(otherUserId);
//         case '11':
//           detail = await _testPostSendChatList();
//       }
//       sw.stop();
//       setState(() {
//         test.status = TestStatus.passed;
//         test.detail = detail;
//         test.duration = sw.elapsed;
//       });
//     } catch (e) {
//       sw.stop();
//       setState(() {
//         test.status = TestStatus.failed;
//         test.detail = e.toString();
//         test.duration = sw.elapsed;
//       });
//     }
//   }

//   // ── Individual tests ───────────────────────────────────────────────────────

//   Future<String> _testAuth() async {
//     final user = _supabase.auth.currentUser;
//     if (user == null) throw Exception('No authenticated user');
//     return 'uid=${user.id.substring(0, 8)}… phone=${user.phone ?? user.email}';
//   }

//   Future<String> _testChatListView() async {
//     final rows = await _supabase
//         .from('v_chat_list')
//         .select()
//         .eq('user_id', _userId);
//     return '${rows.length} room(s) found';
//   }

//   Future<String> _testMessagesRls() async {
//     final rows = await _supabase.from('messages').select('id').limit(5);
//     return '${rows.length} message(s) readable (limit 5)';
//   }

//   Future<String> _testMessageStatusRls() async {
//     final rows = await _supabase
//         .from('message_status')
//         .select('message_id')
//         .limit(5);
//     return '${rows.length} status row(s) readable (limit 5)';
//   }

//   Future<String> _testMembersRls() async {
//     final rows = await _supabase
//         .from('chat_room_members')
//         .select('room_id')
//         .eq('user_id', _userId);
//     return '${rows.length} membership row(s) found';
//   }

//   Future<String> _testChatRoomsRls() async {
//     final rows = await _supabase.from('chat_rooms').select('id').limit(10);
//     return '${rows.length} room(s) readable';
//   }

//   Future<String> _testRealtimeMessages() async {
//     final completer = Completer<String>();
//     late RealtimeChannel channel;
//     channel =
//         _supabase.channel(
//             'test_messages_${DateTime.now().millisecondsSinceEpoch}',
//           )
//           ..onPostgresChanges(
//             event: PostgresChangeEvent.all,
//             schema: 'public',
//             table: 'messages',
//             callback: (_) {},
//           )
//           ..subscribe((status, [err]) {
//             if (status == RealtimeSubscribeStatus.subscribed) {
//               _supabase.removeChannel(channel);
//               completer.complete('Subscribed successfully');
//             } else if (err != null) {
//               _supabase.removeChannel(channel);
//               completer.completeError(Exception('$status: $err'));
//             }
//           });
//     return completer.future.timeout(const Duration(seconds: 8));
//   }

//   Future<String> _testRealtimeMessageStatus() async {
//     final completer = Completer<String>();
//     late RealtimeChannel channel;
//     channel =
//         _supabase.channel(
//             'test_status_${DateTime.now().millisecondsSinceEpoch}',
//           )
//           ..onPostgresChanges(
//             event: PostgresChangeEvent.insert,
//             schema: 'public',
//             table: 'message_status',
//             filter: PostgresChangeFilter(
//               type: PostgresChangeFilterType.eq,
//               column: 'user_id',
//               value: _userId,
//             ),
//             callback: (_) {},
//           )
//           ..subscribe((status, [err]) {
//             if (status == RealtimeSubscribeStatus.subscribed) {
//               _supabase.removeChannel(channel);
//               completer.complete('Subscribed successfully');
//             } else if (err != null) {
//               _supabase.removeChannel(channel);
//               completer.completeError(Exception('$status: $err'));
//             }
//           });
//     return completer.future.timeout(const Duration(seconds: 8));
//   }

//   Future<String> _testRealtimeMembers() async {
//     final completer = Completer<String>();
//     late RealtimeChannel channel;
//     channel =
//         _supabase.channel(
//             'test_members_${DateTime.now().millisecondsSinceEpoch}',
//           )
//           ..onPostgresChanges(
//             event: PostgresChangeEvent.all,
//             schema: 'public',
//             table: 'chat_room_members',
//             filter: PostgresChangeFilter(
//               type: PostgresChangeFilterType.eq,
//               column: 'user_id',
//               value: _userId,
//             ),
//             callback: (_) {},
//           )
//           ..subscribe((status, [err]) {
//             if (status == RealtimeSubscribeStatus.subscribed) {
//               _supabase.removeChannel(channel);
//               completer.complete('Subscribed successfully');
//             } else if (err != null) {
//               _supabase.removeChannel(channel);
//               completer.completeError(Exception('$status: $err'));
//             }
//           });
//     return completer.future.timeout(const Duration(seconds: 8));
//   }

//   Future<String> _testSendMessageRpc(String? otherUserId) async {
//     if (otherUserId == null || otherUserId.isEmpty) {
//       throw Exception(
//         'Enter the other user\'s ID above before running test 10',
//       );
//     }
//     final result = await _supabase.rpc(
//       'send_message',
//       params: {
//         'p_content': '[TEST] Hello from test suite',
//         'p_type': 'text',
//         'p_receiver_id': otherUserId,
//         'p_room_id': null,
//         'p_reply_to_id': null,
//         'p_metadata': <String, dynamic>{},
//       },
//     );
//     if (result == null) throw Exception('RPC returned null');
//     final roomId = result['room_id'] as String?;
//     final messageId = result['id'] as String?;
//     if (roomId == null || messageId == null) {
//       throw Exception('Missing room_id or id in response: $result');
//     }
//     return 'room=${roomId.substring(0, 8)}… msg=${messageId.substring(0, 8)}…';
//   }

//   Future<String> _testPostSendChatList() async {
//     final rows = await _supabase
//         .from('v_chat_list')
//         .select()
//         .eq('user_id', _userId);
//     if (rows.isEmpty) throw Exception('v_chat_list still empty after send');
//     final latest = rows.first;
//     return '${rows.length} room(s) — latest: "${latest['last_message_content'] ?? '(no content)'}"';
//   }

//   // ── Build ──────────────────────────────────────────────────────────────────

//   @override
//   Widget build(BuildContext context) {
//     final passed = _tests.where((t) => t.status == TestStatus.passed).length;
//     final failed = _tests.where((t) => t.status == TestStatus.failed).length;
//     final total = _tests.length;

//     return Scaffold(
//       backgroundColor: const Color(0xFF0F0F0F),
//       appBar: AppBar(
//         backgroundColor: const Color(0xFF0F0F0F),
//         title: const Text(
//           'Chat Diagnostics',
//           style: TextStyle(
//             color: Colors.white,
//             fontWeight: FontWeight.w600,
//             fontSize: 18,
//           ),
//         ),
//         actions: [
//           if (passed > 0 || failed > 0)
//             Padding(
//               padding: const EdgeInsets.only(right: 16),
//               child: Center(
//                 child: Text(
//                   '$passed/$total passed',
//                   style: TextStyle(
//                     color: failed > 0
//                         ? const Color(0xFFFF5555)
//                         : const Color(0xFF50FA7B),
//                     fontWeight: FontWeight.w600,
//                     fontSize: 13,
//                   ),
//                 ),
//               ),
//             ),
//         ],
//       ),
//       body: Column(
//         children: [
//           // ── Other user ID input ──────────────────────────────────────────
//           Container(
//             margin: const EdgeInsets.fromLTRB(16, 8, 16, 0),
//             padding: const EdgeInsets.symmetric(horizontal: 14, vertical: 4),
//             decoration: BoxDecoration(
//               color: const Color(0xFF1E1E1E),
//               borderRadius: BorderRadius.circular(10),
//               border: Border.all(color: const Color(0xFF333333)),
//             ),
//             child: Row(
//               children: [
//                 const Icon(
//                   Icons.person_outline,
//                   color: Color(0xFF888888),
//                   size: 18,
//                 ),
//                 const SizedBox(width: 8),
//                 Expanded(
//                   child: TextField(
//                     controller: _otherUserIdController,
//                     style: const TextStyle(color: Colors.white, fontSize: 13),
//                     decoration: const InputDecoration(
//                       hintText: 'Other user UUID (needed for test 10)',
//                       hintStyle: TextStyle(
//                         color: Color(0xFF555555),
//                         fontSize: 13,
//                       ),
//                       border: InputBorder.none,
//                     ),
//                   ),
//                 ),
//                 GestureDetector(
//                   onTap: () async {
//                     final data = await Clipboard.getData('text/plain');
//                     if (data?.text != null) {
//                       _otherUserIdController.text = data!.text!.trim();
//                     }
//                   },
//                   child: const Text(
//                     'Paste',
//                     style: TextStyle(color: Color(0xFF6272A4), fontSize: 12),
//                   ),
//                 ),
//               ],
//             ),
//           ),

//           // ── Current user ID display ──────────────────────────────────────
//           Padding(
//             padding: const EdgeInsets.fromLTRB(16, 8, 16, 0),
//             child: GestureDetector(
//               onTap: () {
//                 Clipboard.setData(ClipboardData(text: _userId));
//                 ScaffoldMessenger.of(context).showSnackBar(
//                   const SnackBar(
//                     content: Text('User ID copied'),
//                     duration: Duration(seconds: 1),
//                     behavior: SnackBarBehavior.floating,
//                   ),
//                 );
//               },
//               child: Row(
//                 children: [
//                   const Icon(
//                     Icons.fingerprint,
//                     color: Color(0xFF555555),
//                     size: 14,
//                   ),
//                   const SizedBox(width: 6),
//                   Expanded(
//                     child: Text(
//                       'Your ID: $_userId',
//                       style: const TextStyle(
//                         color: Color(0xFF555555),
//                         fontSize: 11,
//                       ),
//                       maxLines: 1,
//                       overflow: TextOverflow.ellipsis,
//                     ),
//                   ),
//                   const Icon(Icons.copy, color: Color(0xFF444444), size: 12),
//                 ],
//               ),
//             ),
//           ),

//           const SizedBox(height: 12),

//           // ── Test list ────────────────────────────────────────────────────
//           Expanded(
//             child: ListView.separated(
//               padding: const EdgeInsets.symmetric(horizontal: 16),
//               itemCount: _tests.length,
//               separatorBuilder: (_, __) => const SizedBox(height: 6),
//               itemBuilder: (context, i) => _TestTile(
//                 test: _tests[i],
//                 onRun: _runningAll
//                     ? null
//                     : () => _runTest(
//                         _tests[i],
//                         otherUserId: _otherUserIdController.text.trim(),
//                       ),
//               ),
//             ),
//           ),

//           // ── Run all button ───────────────────────────────────────────────
//           SafeArea(
//             child: Padding(
//               padding: const EdgeInsets.all(16),
//               child: SizedBox(
//                 width: double.infinity,
//                 height: 50,
//                 child: FilledButton(
//                   onPressed: _runningAll ? null : _runAll,
//                   style: FilledButton.styleFrom(
//                     backgroundColor: const Color(0xFF6272A4),
//                     disabledBackgroundColor: const Color(0xFF333333),
//                     shape: RoundedRectangleBorder(
//                       borderRadius: BorderRadius.circular(12),
//                     ),
//                   ),
//                   child: _runningAll
//                       ? const SizedBox(
//                           width: 20,
//                           height: 20,
//                           child: CircularProgressIndicator(
//                             strokeWidth: 2,
//                             color: Colors.white,
//                           ),
//                         )
//                       : const Text(
//                           'Run All Tests',
//                           style: TextStyle(
//                             fontWeight: FontWeight.w600,
//                             fontSize: 15,
//                           ),
//                         ),
//                 ),
//               ),
//             ),
//           ),
//         ],
//       ),
//     );
//   }
// }

// // ── Test tile ─────────────────────────────────────────────────────────────────

// class _TestTile extends StatelessWidget {
//   final TestResult test;
//   final VoidCallback? onRun;

//   const _TestTile({required this.test, required this.onRun});

//   @override
//   Widget build(BuildContext context) {
//     final (bg, border, icon, iconColor) = switch (test.status) {
//       TestStatus.idle => (
//         const Color(0xFF1A1A1A),
//         const Color(0xFF2A2A2A),
//         Icons.circle_outlined,
//         const Color(0xFF444444),
//       ),
//       TestStatus.running => (
//         const Color(0xFF1A1E2E),
//         const Color(0xFF3A4060),
//         Icons.hourglass_top_rounded,
//         const Color(0xFF8BE9FD),
//       ),
//       TestStatus.passed => (
//         const Color(0xFF0D1F14),
//         const Color(0xFF1A4028),
//         Icons.check_circle_rounded,
//         const Color(0xFF50FA7B),
//       ),
//       TestStatus.failed => (
//         const Color(0xFF1F0D0D),
//         const Color(0xFF402020),
//         Icons.error_rounded,
//         const Color(0xFFFF5555),
//       ),
//     };

//     return Container(
//       decoration: BoxDecoration(
//         color: bg,
//         borderRadius: BorderRadius.circular(10),
//         border: Border.all(color: border),
//       ),
//       child: Material(
//         color: Colors.transparent,
//         child: InkWell(
//           onTap: onRun,
//           borderRadius: BorderRadius.circular(10),
//           child: Padding(
//             padding: const EdgeInsets.symmetric(horizontal: 14, vertical: 12),
//             child: Row(
//               children: [
//                 // Status icon / spinner
//                 test.status == TestStatus.running
//                     ? SizedBox(
//                         width: 18,
//                         height: 18,
//                         child: CircularProgressIndicator(
//                           strokeWidth: 2,
//                           color: iconColor,
//                         ),
//                       )
//                     : Icon(icon, size: 18, color: iconColor),

//                 const SizedBox(width: 12),

//                 // Name + description + detail
//                 Expanded(
//                   child: Column(
//                     crossAxisAlignment: CrossAxisAlignment.start,
//                     children: [
//                       Row(
//                         children: [
//                           Text(
//                             test.name,
//                             style: const TextStyle(
//                               color: Colors.white,
//                               fontWeight: FontWeight.w600,
//                               fontSize: 13,
//                             ),
//                           ),
//                           if (test.duration != null) ...[
//                             const SizedBox(width: 8),
//                             Text(
//                               '${test.duration!.inMilliseconds}ms',
//                               style: const TextStyle(
//                                 color: Color(0xFF555555),
//                                 fontSize: 11,
//                               ),
//                             ),
//                           ],
//                         ],
//                       ),
//                       const SizedBox(height: 2),
//                       Text(
//                         test.description,
//                         style: const TextStyle(
//                           color: Color(0xFF888888),
//                           fontSize: 11,
//                         ),
//                       ),
//                       if (test.detail != null) ...[
//                         const SizedBox(height: 4),
//                         Text(
//                           test.detail!,
//                           style: TextStyle(
//                             color: test.status == TestStatus.failed
//                                 ? const Color(0xFFFF5555)
//                                 : const Color(0xFF50FA7B),
//                             fontSize: 11,
//                             fontFamily: 'monospace',
//                           ),
//                         ),
//                       ],
//                     ],
//                   ),
//                 ),

//                 // Tap to run indicator
//                 if (test.status == TestStatus.idle ||
//                     test.status == TestStatus.passed ||
//                     test.status == TestStatus.failed)
//                   const Icon(
//                     Icons.play_arrow_rounded,
//                     size: 16,
//                     color: Color(0xFF444444),
//                   ),
//               ],
//             ),
//           ),
//         ),
//       ),
//     );
//   }
// }
