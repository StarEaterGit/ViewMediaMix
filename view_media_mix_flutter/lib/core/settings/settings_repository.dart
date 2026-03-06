import 'package:shared_preferences/shared_preferences.dart';

class SettingsRepository {
  SettingsRepository(this._prefs);

  static const _themeKey = 'theme_mode';
  static const _localeKey = 'locale_code';

  final SharedPreferences _prefs;

  static Future<SettingsRepository> create() async {
    final prefs = await SharedPreferences.getInstance();
    return SettingsRepository(prefs);
  }

  String? readThemeMode() => _prefs.getString(_themeKey);
  String? readLocaleCode() => _prefs.getString(_localeKey);

  Future<void> saveThemeMode(String value) => _prefs.setString(_themeKey, value);
  Future<void> saveLocaleCode(String value) => _prefs.setString(_localeKey, value);
}