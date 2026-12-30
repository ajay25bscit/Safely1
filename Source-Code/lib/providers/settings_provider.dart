import 'package:material_ui/material_ui.dart';

import '../services/notification_service.dart';
import '../services/settings_service.dart';

class SettingsProvider extends ChangeNotifier {
  SettingsProvider(this._service, this._notifications);

  final SettingsService _service;
  final NotificationService _notifications;

  Locale _locale = const Locale('en');
  ThemeMode _themeMode = ThemeMode.system;
  bool _notificationsEnabled = false;
  bool _loaded = false;

  Locale get locale => _locale;
  ThemeMode get themeMode => _themeMode;
  bool get notificationsEnabled => _notificationsEnabled;
  bool get loaded => _loaded;

  Future<void> load() async {
    _locale = Locale(_service.languageCode);
    _themeMode = _decodeThemeMode(_service.themeMode);
    _notificationsEnabled = _service.notificationsEnabled;
    _loaded = true;
    notifyListeners();
  }

  Future<void> setLocale(Locale locale) async {
    _locale = locale;
    await _service.setLanguageCode(locale.languageCode);
    notifyListeners();
  }

  Future<void> setThemeMode(ThemeMode mode) async {
    _themeMode = mode;
    await _service.setThemeMode(_encodeThemeMode(mode));
    notifyListeners();
  }

  Future<bool> setNotificationsEnabled(bool enabled, {String? title, String? body}) async {
    _notificationsEnabled = enabled;
    await _service.setNotificationsEnabled(enabled);
    if (enabled) {
      final granted = await _notifications.requestPermission();
      if (!granted) {
        _notificationsEnabled = false;
        await _service.setNotificationsEnabled(false);
        notifyListeners();
        return false;
      }
      await _notifications.scheduleDailyTip(
        title: title ?? 'SAFELY daily safety tip',
        body: body ?? 'Open SAFELY to learn one small safety action today.',
      );
    } else {
      await _notifications.cancelDailyTip();
    }
    notifyListeners();
    return true;
  }

  Future<void> sendTestNotification({required String title, required String body}) async {
    final granted = await _notifications.requestPermission();
    if (!granted) {
      throw StateError('Notification permission not granted');
    }
    await _notifications.showTestNotification(title: title, body: body);
  }

  static ThemeMode _decodeThemeMode(String value) {
    switch (value) {
      case 'light':
        return ThemeMode.light;
      case 'dark':
        return ThemeMode.dark;
      default:
        return ThemeMode.system;
    }
  }

  static String _encodeThemeMode(ThemeMode mode) {
    switch (mode) {
      case ThemeMode.light:
        return 'light';
      case ThemeMode.dark:
        return 'dark';
      case ThemeMode.system:
        return 'system';
    }
  }
}
