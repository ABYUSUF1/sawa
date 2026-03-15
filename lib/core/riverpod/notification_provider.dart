import 'package:flutter_riverpod/flutter_riverpod.dart';
import '../services/notifications/notification_service.dart';
import 'firebase_installation_provider.dart';
import 'supabase_provider.dart';

final notificationServiceProvider = FutureProvider<NotificationService>((
  ref,
) async {
  // 1. Wait for the ID to actually be ready
  final installationId = await ref.watch(firebaseInstallationIdProvider.future);
  final supabase = ref.watch(supabaseProvider);

  return NotificationService(
    supabase: supabase,
    installationId: installationId,
  );
});

final notificationInitializerProvider = FutureProvider<void>((ref) async {
  // 2. Wait for the service to be created, then initialize it
  final service = await ref.watch(notificationServiceProvider.future);
  await service.initialize();
});
