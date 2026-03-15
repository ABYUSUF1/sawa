import 'package:flutter/material.dart';
import 'package:flutter_riverpod/legacy.dart';
import 'package:sawa/core/services/local/shared_preference/shared_prefs_provider.dart';

import '../services/local/shared_preference/app_preference.dart';

final themeModeProvider = StateNotifierProvider<ThemeModeNotifier, ThemeMode>(
  (ref) => ThemeModeNotifier(ref.read(appPreferencesProvider)),
);

class ThemeModeNotifier extends StateNotifier<ThemeMode> {
  final AppPreferences _prefs;

  ThemeModeNotifier(this._prefs) : super(ThemeMode.system) {
    _loadInitialTheme();
  }

  void _loadInitialTheme() {
    state = _prefs.isDarkMode ? ThemeMode.dark : ThemeMode.light;
  }

  Future<void> setLight() async {
    state = ThemeMode.light;
    await _prefs.setDarkMode(false);
  }

  Future<void> setDark() async {
    state = ThemeMode.dark;
    await _prefs.setDarkMode(true);
  }

  Future<void> toggle() async {
    if (state == ThemeMode.dark) {
      await setLight();
    } else {
      await setDark();
    }
  }
}
