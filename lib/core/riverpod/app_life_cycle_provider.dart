import 'package:firebase_app_installations/firebase_app_installations.dart';
import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:sawa/core/constants/supabase_tables.dart';
import 'package:sawa/core/riverpod/notification_provider.dart';
import 'package:supabase_flutter/supabase_flutter.dart';
import '../life_cycle/app_life_cycle.dart';
import 'presence_provider.dart';
import 'supabase_provider.dart';

/// Provider that manages the presence service lifecycle.
/// This provider runs side effects when read (call `ref.read(appLifecycleProvider)` once).
final appLifecycleProvider = Provider<void>((ref) {
  final presenceService = ref.read(presenceServiceProvider);
  final supabase = ref.read(supabaseProvider);

  // internal state (kept for the life of the provider)
  bool isInitialized = false;
  DateTime? lastSeenUpdatedAt;
  const Duration lastSeenThrottle = Duration(minutes: 1);

  /// Update last_seen but throttle writes to avoid spamming the DB on quick resume/pause.
  Future<void> updateLastSeen({bool force = false}) async {
    try {
      final user = supabase.auth.currentUser;
      if (user == null) return;

      final installationId = await FirebaseInstallations.instance.getId();
      if (installationId.isEmpty) return;

      final now = DateTime.now();
      if (!force && lastSeenUpdatedAt != null) {
        final elapsed = now.difference(lastSeenUpdatedAt!);
        if (elapsed < lastSeenThrottle) {
          // skip update to reduce writes
          debugPrint('[Lifecycle] Skipping last_seen update (throttled).');
          return;
        }
      }

      final nowIso = now.toIso8601String();
      await supabase
          .from(SupabaseTables.userDevices)
          .update({'last_seen_at': nowIso, 'updated_at': nowIso})
          .eq('installation_id', installationId);

      lastSeenUpdatedAt = now;
      debugPrint('[Lifecycle] last_seen updated for $installationId');
    } catch (e, st) {
      debugPrint('[Lifecycle] updateLastSeen ERROR: $e\n$st');
    }
  }

  // Initialize presence (called on login / resume). Idempotent.
  Future<void> initializePresence() async {
    if (isInitialized) {
      // still update last seen even if presence already initialized
      try {
        // ✅ FIX: Properly await the future instead of using .value
        final notificationService = await ref.read(
          notificationServiceProvider.future,
        );
        await notificationService.syncToken();
      } catch (e) {
        debugPrint('[Lifecycle] Token sync failed during resume: $e');
      }
      await updateLastSeen();
      return;
    }

    final user = supabase.auth.currentUser;
    if (user == null) return;

    await presenceService.initialize();
    isInitialized = true;
    debugPrint('Presence service initialized for user: ${user.id}');

    // initial last seen after presence init
    await updateLastSeen(force: true);
  }

  Future<void> disconnectPresence() async {
    if (!isInitialized) return;
    await presenceService.disconnect();
    isInitialized = false;
    debugPrint('Presence service disconnected');
  }

  // 1) Listen for Auth Changes
  final authSubscription = supabase.auth.onAuthStateChange.listen((data) async {
    final event = data.event;
    debugPrint('Auth state changed: $event');

    if (event == AuthChangeEvent.signedIn ||
        event == AuthChangeEvent.tokenRefreshed ||
        event == AuthChangeEvent.userUpdated) {
      await initializePresence();
    } else if (event == AuthChangeEvent.signedOut) {
      // remove the device row on sign out (safer)
      try {
        final notificationService = await ref.read(
          notificationServiceProvider.future,
        );
        await notificationService.clearDevice();
      } catch (e) {
        debugPrint('[Lifecycle] Clear device failed: $e');
      }
      await disconnectPresence();
    }
  });

  // 2) Lifecycle Observer (app resume / pause)
  final observer = AppLifecycleObserver(
    onResumed: initializePresence,
    onPaused: disconnectPresence,
  );
  WidgetsBinding.instance.addObserver(observer);

  // 3) Initial check (if already logged in)
  WidgetsBinding.instance.addPostFrameCallback((_) {
    initializePresence();
  });

  // Cleanup when provider disposed
  ref.onDispose(() async {
    await authSubscription.cancel();
    WidgetsBinding.instance.removeObserver(observer);
    await disconnectPresence();
  });
});
