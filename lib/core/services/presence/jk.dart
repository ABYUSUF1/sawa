// import 'dart:async';
// import 'package:flutter/material.dart';
// import 'package:supabase_flutter/supabase_flutter.dart';
// import 'package:collection/collection.dart'; // For list comparison

// class PresenceService extends ChangeNotifier {
//   final SupabaseClient _supabase;
//   final String _currentUserId;

//   // --- Internal State ---
//   // Stores active channel subscriptions for other users' presence (user ID -> channel)
//   final Map<String, SupabaseChannel> _activeUserPresenceChannels = {};
//   // Stores active channel subscriptions for ALL relevant conversations (conversation ID -> channel)
//   final Map<String, SupabaseChannel> _activeConversationTypingChannels = {};

//   // Map to hold current online status (user ID -> isOnline)
//   final Map<String, bool> _onlineStatus = {};
//   // Map to hold current typing status (conversation ID -> sender ID of who is typing)
//   final Map<String, String?> _typingStatus = {};
//   // Map to manage typing indicator timeouts
//   final Map<String, Timer> _typingTimers = {};

//   PresenceService(this._supabase, this._currentUserId);

//   // --- Getters for UI to consume ---
//   bool isUserOnline(String userId) => _onlineStatus[userId] ?? false;
//   String? getTypingUserInConversation(String conversationId) => _typingStatus[conversationId];

//   // --- 1. Own Presence (isOnline for Current User) ---
//   /// Initializes the service and declares the current user's own presence.
//   /// This should be called once when the user logs in or the app starts.
//   Future<void> declareOwnPresence() async {
//     // Subscribe to current user's own presence channel
//     // This channel is where *this user* publishes their online status
//     // and where *other users' clients* will subscribe to listen.
//     await _subscribeToUserPresence(_currentUserId, isSelf: true);
//     debugPrint('$_currentUserId declared own presence.');
//   }

//   /// Updates the current user's last_seen_at timestamp in the database.
//   /// Call this on app foreground, significant user activity, etc.
//   Future<void> updateLastSeen() async {
//     try {
//       await _supabase.from('users').update({
//         'last_seen_at': DateTime.now().toIso8601String(),
//       }).eq('id', _currentUserId);
//       debugPrint('$_currentUserId updated last_seen_at.');
//     } catch (e) {
//       debugPrint('Error updating last_seen_at for $_currentUserId: $e');
//     }
//   }

//   // --- 2. Other Users' Presence (isOnline for Others) ---
//   /// Subscribes to the presence channel of a specific user.
//   /// Use this for users visible in the chat list or participants in an active conversation.
//   Future<void> subscribeToUserPresence(String userId) async {
//     if (userId == _currentUserId) return; // Don't subscribe to self via this method
//     await _subscribeToUserPresence(userId, isSelf: false);
//   }

//   /// Unsubscribes from the presence channel of a specific user.
//   /// Use this when a user is no longer visible (e.g., scrolled off screen).
//   Future<void> unsubscribeFromUserPresence(String userId) async {
//     if (userId == _currentUserId) return;
//     await _unsubscribeFromUserPresence(userId);
//   }

//   // Internal helper for (un)subscribing to user presence channels
//   Future<void> _subscribeToUserPresence(String userId, {required bool isSelf}) async {
//     if (_activeUserPresenceChannels.containsKey(userId)) {
//       return; // Already subscribed
//     }

//     final channelName = 'user_presence_$userId';
//     final channel = _supabase.channel(
//       channelName,
//       opts: ChannelOptions(presence: PresenceOptions(key: userId)),
//     );

//     // Listen for presence events on this user's channel
//     channel.onPresence((payload) {
//       final currentPresence = channel.track<Map<String, dynamic>>({});
//       final bool isOnline = currentPresence.isNotEmpty; // If any member is tracking, they're online

//       _onlineStatus[userId] = isOnline;
//       notifyListeners(); // Notify UI consumers
//       debugPrint('Presence for $userId on channel $channelName: $isOnline');
//     }).subscribe();

//     _activeUserPresenceChannels[userId] = channel;
//     debugPrint('Subscribed to presence channel: $channelName');

//     // If this is the current user's own channel, they declare their presence.
//     // Other users' clients will only listen.
//     if (isSelf) {
//       channel.track({'user_id': userId, 'status': 'online'});
//       _onlineStatus[userId] = true; // Mark self as online immediately
//       notifyListeners();
//     }
//   }

//   Future<void> _unsubscribeFromUserPresence(String userId) async {
//     final channel = _activeUserPresenceChannels[userId];
//     if (channel != null) {
//       await channel.unsubscribe();
//       _activeUserPresenceChannels.remove(userId);
//       _onlineStatus.remove(userId); // Remove from online status map
//       notifyListeners();
//       debugPrint('Unsubscribed from presence channel: user_presence_$userId');
//     }
//   }

//   // --- 3. Typing Indicators (isTyping for Others) ---
//   /// Subscribes to typing events for ALL conversations the user is a part of.
//   /// This should be called once after fetching conversations (e.g., in chat list screen's initState).
//   Future<void> subscribeToAllConversationsForTyping(List<String> conversationIds) async {
//     for (final conversationId in conversationIds) {
//       await _subscribeToConversationTyping(conversationId);
//     }
//     debugPrint('Subscribed to typing for ${conversationIds.length} conversations.');
//   }

//   /// Unsubscribes from typing events for a list of conversations.
//   Future<void> unsubscribeFromAllConversationsForTyping(List<String> conversationIds) async {
//     for (final conversationId in conversationIds) {
//       await _unsubscribeFromConversationTyping(conversationId);
//     }
//     debugPrint('Unsubscribed from typing for ${conversationIds.length} conversations.');
//   }

//   // Internal helper for (un)subscribing to conversation typing channels
//   Future<void> _subscribeToConversationTyping(String conversationId) async {
//     if (_activeConversationTypingChannels.containsKey(conversationId)) {
//       return; // Already subscribed
//     }

//     final channelName = 'conversation_$conversationId';
//     final channel = _supabase.channel(channelName);

//     channel.onBroadcast((event) {
//       if (event.event == 'typing_started' && event.payload['sender_id'] != _currentUserId) {
//         final senderId = event.payload['sender_id'] as String;
//         debugPrint('$senderId is typing in $conversationId');

//         _typingStatus[conversationId] = senderId;
//         notifyListeners();

//         // Reset and start typing timeout
//         _typingTimers[conversationId]?.cancel();
//         _typingTimers[conversationId] = Timer(const Duration(seconds: 3), () {
//           if (_typingStatus[conversationId] == senderId) {
//             _typingStatus[conversationId] = null;
//             notifyListeners();
//             debugPrint('Typing indicator cleared for $conversationId');
//           }
//         });
//       }
//     }).subscribe();

//     _activeConversationTypingChannels[conversationId] = channel;
//     debugPrint('Subscribed to typing channel: $channelName');
//   }

//   Future<void> _unsubscribeFromConversationTyping(String conversationId) async {
//     final channel = _activeConversationTypingChannels[conversationId];
//     if (channel != null) {
//       await channel.unsubscribe();
//       _activeConversationTypingChannels.remove(conversationId);
//       _typingStatus.remove(conversationId); // Clear typing status
//       _typingTimers[conversationId]?.cancel(); // Cancel any active timer
//       _typingTimers.remove(conversationId);
//       notifyListeners();
//       debugPrint('Unsubscribed from typing channel: conversation_$conversationId');
//     }
//   }

//   /// Sends a typing event to a specific conversation.
//   /// Call this when the current user starts typing in a conversation input field.
//   /// You should implement debouncing around calls to this method in your UI.
//   void sendTypingEvent(String conversationId) {
//     final channel = _activeConversationTypingChannels[conversationId];
//     if (channel != null) {
//       channel.send(
//         type: 'broadcast',
//         event: 'typing_started',
//         payload: {
//           'sender_id': _currentUserId,
//           'conversation_id': conversationId,
//         },
//       );
//       debugPrint('$_currentUserId sent typing event to $conversationId');
//     }
//   }

//   // --- Cleanup ---
//   @override
//   void dispose() {
//     debugPrint('Disposing PresenceService...');
//     // Unsubscribe from all active channels
//     _activeUserPresenceChannels.values.forEach((channel) => channel.unsubscribe());
//     _activeUserPresenceChannels.clear();
//     _activeConversationTypingChannels.values.forEach((channel) => channel.unsubscribe());
//     _activeConversationTypingChannels.clear();

//     // Cancel all typing timers
//     _typingTimers.values.forEach((timer) => timer.cancel());
//     _typingTimers.clear();

//     super.dispose();
//   }
// }
