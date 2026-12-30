import 'package:shared_preferences/shared_preferences.dart';

class SettingsService {
  SettingsService(this._prefs);

  final SharedPreferences _prefs;

  static const String keyLanguageCode = 'language_code';
  static const String keyThemeMode = 'theme_mode'; // system/light/dark
  static const String keyNotificationsEnabled = 'notifications_enabled';
  static const String keyOnboardingSeen = 'onboarding_seen';

  static Future<SettingsService> create() async {
    final prefs = await SharedPreferences.getInstance();
    return SettingsService(prefs);
  }

  String get languageCode => _prefs.getString(keyLanguageCode) ?? 'en';
  Future<void> setLanguageCode(String value) => _prefs.setString(keyLanguageCode, value);

  String get themeMode => _prefs.getString(keyThemeMode) ?? 'system';
  Future<void> setThemeMode(String value) => _prefs.setString(keyThemeMode, value);

  bool get notificationsEnabled => _prefs.getBool(keyNotificationsEnabled) ?? false;
  Future<void> setNotificationsEnabled(bool value) => _prefs.setBool(keyNotificationsEnabled, value);

  bool get onboardingSeen => _prefs.getBool(keyOnboardingSeen) ?? false;
  Future<void> setOnboardingSeen(bool value) => _prefs.setBool(keyOnboardingSeen, value);
}
