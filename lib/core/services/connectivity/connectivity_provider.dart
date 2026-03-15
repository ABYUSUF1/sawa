import 'package:connectivity_plus/connectivity_plus.dart';
import 'package:riverpod/riverpod.dart';
import 'connectivity_service.dart';

/// Provides the raw Connectivity instance so it can be overridden in tests.
final connectivityProvider = Provider<Connectivity>((_) => Connectivity());

/// Main service provider — use this throughout the app.
final connectivityServiceProvider = Provider<ConnectivityService>((ref) {
  return ConnectivityService(connectivity: ref.watch(connectivityProvider));
});

/// Convenience stream provider — watch this in UI to react to
/// network changes (e.g. show a "No internet" banner).
///
/// Usage: ref.watch(isConnectedProvider)
final isConnectedProvider = StreamProvider<bool>((ref) {
  return ref.watch(connectivityServiceProvider).connectivityStream;
});
