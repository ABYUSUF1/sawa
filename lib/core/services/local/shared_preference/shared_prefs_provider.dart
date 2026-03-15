import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:shared_preferences/shared_preferences.dart';

import 'app_preference.dart';
import 'shared_preference_service.dart';

/// ------------------------------------------------------------
/// SharedPreferences instance (must be overridden in main)
/// ------------------------------------------------------------
final sharedPreferencesProvider = Provider<SharedPreferences>((ref) {
  throw UnimplementedError(
    'sharedPreferencesProvider must be overridden in main()',
  );
});

/// ------------------------------------------------------------
/// SharedPrefsService provider
/// ------------------------------------------------------------
final sharedPrefsServiceProvider = Provider<SharedPrefsService>((ref) {
  final prefs = ref.watch(sharedPreferencesProvider);
  return SharedPrefsService(prefs);
});

/// ------------------------------------------------------------
/// AppPreferences provider
/// ------------------------------------------------------------
final appPreferencesProvider = Provider<AppPreferences>((ref) {
  final storage = ref.watch(sharedPrefsServiceProvider);
  return AppPreferences(storage);
});
