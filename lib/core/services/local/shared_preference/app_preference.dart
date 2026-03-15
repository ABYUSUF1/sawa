import 'package:sawa/core/services/local/shared_preference/shared_preference_service.dart';

class AppPreferences {
  final SharedPrefsService _storage;

  AppPreferences(this._storage);

  /* ------------------------------------------------------------
   * KEYS (PRIVATE – NEVER used outside this file)
   * ---------------------------------------------------------- */

  static const _firstLaunchKey = 'is_first_launch';
  static const _darkModeKey = 'is_dark_mode';
  static const _contactsSyncedKey = 'is_contacts_synced';
  static const _notificationsEnabledKey = 'is_notifications_enabled';
  static const _languageCodeKey = 'language_code';

  /* ------------------------------------------------------------
   * THEME
   * ---------------------------------------------------------- */

  bool get isDarkMode => _storage.getBool(_darkModeKey) ?? false;

  Future<void> setDarkMode(bool value) async {
    await _storage.setBool(_darkModeKey, value);
  }

  /* ------------------------------------------------------------
   * CONTACTS
   * ---------------------------------------------------------- */

  bool get isContactsSynced => _storage.getBool(_contactsSyncedKey) ?? false;

  Future<void> setContactsSynced(bool value) async {
    await _storage.setBool(_contactsSyncedKey, value);
  }

  /* ------------------------------------------------------------
   * NOTIFICATIONS
   * ---------------------------------------------------------- */

  bool get notificationsEnabled =>
      _storage.getBool(_notificationsEnabledKey) ?? true;

  Future<void> setNotificationsEnabled(bool value) async {
    await _storage.setBool(_notificationsEnabledKey, value);
  }

  /* ------------------------------------------------------------
   * LANGUAGE
   * ---------------------------------------------------------- */

  String get languageCode => _storage.getString(_languageCodeKey) ?? 'en';

  Future<void> setLanguageCode(String code) async {
    await _storage.setString(_languageCodeKey, code);
  }

  /* ------------------------------------------------------------
   * APP LIFECYCLE
   * ---------------------------------------------------------- */

  bool get isFirstLaunch => _storage.getBool(_firstLaunchKey) ?? true;

  Future<void> markFirstLaunchCompleted() async {
    await _storage.setBool(_firstLaunchKey, false);
  }

  /* ------------------------------------------------------------
   * RESET / CLEAR (OPTIONAL)
   * ---------------------------------------------------------- */

  Future<void> clearAll() async {
    await _storage.clear();
  }
}
