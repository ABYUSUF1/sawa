import 'package:flutter_riverpod/flutter_riverpod.dart';
import '../../features/auth/presentation/riverpod/auth_providers.dart';
import '../services/presence/presence_service.dart';
import 'supabase_provider.dart';

// 1. The Service Provider
final presenceServiceProvider = Provider<PresenceService>((ref) {
  final supabase = ref.watch(supabaseProvider);
  final authRepo = ref.watch(authRepoProvider);
  return PresenceService(supabase, authRepo);
});

// 2. The Room Status Provider (Auto-disposes when you leave the chat screen)
final roomStatusProvider = StreamProvider.family<RoomStatus, String>((
  ref,
  roomId,
) {
  final presenceService = ref.read(presenceServiceProvider);
  return presenceService.joinRoom(roomId);
});
