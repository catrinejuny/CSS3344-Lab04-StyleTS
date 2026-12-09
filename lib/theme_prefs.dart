import 'package:flutter_secure_storage/flutter_secure_storage.dart';

// Manages encrypted Light/Dark theme persistence via Android Keystore.
class ThemePrefs {
  static const _storage = FlutterSecureStorage();
  static const _key = 'app_theme_mode';

  // Loads the saved theme mode; defaults to dark mode if unset.
  static Future<bool> loadThemeMode() async {
    final value = await _storage.read(key: _key);
    return value != 'light';
  }

  // Saves the theme mode ('dark' or 'light') into secure storage.
  static Future<void> saveThemeMode(bool isDark) async {
    await _storage.write(key: _key, value: isDark ? 'dark' : 'light');
  }
}