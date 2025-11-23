import 'package:shared_preferences/shared_preferences.dart';

/// Keys used to persist user settings in SharedPreferences.
class PrefsKeys {
  static const String themeMode = 'settings_theme_mode'; // light / dark / system
  static const String fontScale = 'settings_font_scale'; // double
  static const String locale = 'settings_locale'; // 'en', 'fa', or empty for system
}

/// Thin wrapper around SharedPreferences used by settings-related cubits.
///
/// This wrapper keeps all setting-related keys in a single place and
/// avoids spreading SharedPreferences logic across the codebase.
class PrefsOperator {
  final SharedPreferences _prefs;

  PrefsOperator(this._prefs);

  // --------------------------
  // Theme mode
  // --------------------------
  String? getThemeMode() {
    return _prefs.getString(PrefsKeys.themeMode);
  }

  Future<bool> setThemeMode(String value) {
    return _prefs.setString(PrefsKeys.themeMode, value);
  }

  // --------------------------
  // Font scale
  // --------------------------
  double? getFontScale() {
    return _prefs.getDouble(PrefsKeys.fontScale);
  }

  Future<bool> setFontScale(double value) {
    return _prefs.setDouble(PrefsKeys.fontScale, value);
  }

  // --------------------------
  // Locale
  // --------------------------
  String? getLocaleCode() {
    return _prefs.getString(PrefsKeys.locale);
  }

  Future<bool> setLocaleCode(String? value) {
    if (value == null || value.isEmpty) {
      return _prefs.remove(PrefsKeys.locale);
    }
    return _prefs.setString(PrefsKeys.locale, value);
  }
}
