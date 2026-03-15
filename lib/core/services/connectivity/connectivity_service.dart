import 'dart:async';
import 'package:connectivity_plus/connectivity_plus.dart';

/// Wraps connectivity_plus into a testable, injectable service.
/// Use [isConnected] for a one-time check, or [onConnected] to
/// react to network restoration anywhere in the app.
class ConnectivityService {
  final Connectivity _connectivity;

  ConnectivityService({Connectivity? connectivity})
    : _connectivity = connectivity ?? Connectivity();

  // ── One-time check ────────────────────────────────────────────────────────

  /// Returns true if the device currently has any active connection.
  Future<bool> get isConnected async {
    final results = await _connectivity.checkConnectivity();
    return _hasConnection(results);
  }

  // ── Stream ────────────────────────────────────────────────────────────────

  /// Emits [true] when network becomes available, [false] when it drops.
  Stream<bool> get connectivityStream => _connectivity.onConnectivityChanged
      .map((results) => _hasConnection(results))
      .distinct(); // Only emit when the connected/disconnected state changes

  /// Emits a single event the next time the network is restored.
  /// Useful for racing against a backoff timer.
  Future<void> get onConnected =>
      connectivityStream.firstWhere((connected) => connected);

  // ── Private ───────────────────────────────────────────────────────────────

  bool _hasConnection(List<ConnectivityResult> results) {
    return results.any((r) => r != ConnectivityResult.none);
  }
}
