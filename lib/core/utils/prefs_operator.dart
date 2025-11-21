import 'package:flutter/material.dart';
import 'package:shared_preferences/shared_preferences.dart';

import '../../config/di/locator.dart';


class PrefsOperator {
  static const String _keyThemeMode = 'app_theme_mode'; // 0 system, 1 light, 2 dark
  static const _keyTextScale = 'app_text_scale';
  static const String _keyLanguageCode = 'app_language_code';

  late final SharedPreferences sharedPreferences;

  PrefsOperator() {
    sharedPreferences = locator<SharedPreferences>();
  }
  /// Save ThemeMode as an integer.
  void saveThemeMode(ThemeMode mode) {
    int value;
    switch (mode) {
      case ThemeMode.light:
        value = 1;
        break;
      case ThemeMode.dark:
        value = 2;
        break;
      case ThemeMode.system:
      default:
        value = 0;
    }
    sharedPreferences.setInt(_keyThemeMode, value);
  }

  /// Load ThemeMode from SharedPreferences.
  ThemeMode loadThemeMode() {
    final int value = sharedPreferences.getInt(_keyThemeMode) ?? 0;
    switch (value) {
      case 1:
        return ThemeMode.light;
      case 2:
        return ThemeMode.dark;
      default:
        return ThemeMode.system;
    }
  }

  /// Store text scale factor.
  void saveTextScale(double scale) {
    sharedPreferences.setDouble(_keyTextScale, scale);
  }

  /// Load scale or fallback to 1.0
  double loadTextScale() {
    return sharedPreferences.getDouble(_keyTextScale) ?? 1.0;
  }

  // === TEXT SCALE ===
  Future<bool> setFontScale(double scale) async {
    return sharedPreferences.setDouble(_keyTextScale, scale);
  }

  double getFontScale() {

    return sharedPreferences.getDouble(_keyTextScale) ?? 1.0;
  }

  // ===language ===
  /// Get stored language code or default to 'en'.
  String getLang() {
    return sharedPreferences.getString(_keyLanguageCode) ?? 'en';
  }

  /// Persist new language code.
  void setLang(String code) {
    sharedPreferences.setString(_keyLanguageCode, code);
  }
}
