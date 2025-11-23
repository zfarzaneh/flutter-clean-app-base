import 'package:bloc/bloc.dart';
import 'package:equatable/equatable.dart';
import 'package:flutter/material.dart';
import 'package:flutter_clean_app_base/config/theme/theme.dart';
import '../../core/utils/prefs_operator.dart';
import '../di/locator.dart';

part 'theme_state.dart';

/// Cubit responsible for managing theme mode and global font scale.
///
/// It reads and writes values using PrefsOperator so settings survive
/// app restarts.
class ThemeCubit extends Cubit<ThemeState> {
  final PrefsOperator _prefsOperator;

  ThemeCubit(this._prefsOperator) : super(ThemeState.initial()) {
    _loadFromPrefs();
  }

  Future<void> _loadFromPrefs() async {
    // ThemeMode
    final themeModeString = _prefsOperator.getThemeMode();
    ThemeMode themeMode = ThemeMode.system;
    if (themeModeString == 'light') {
      themeMode = ThemeMode.light;
    } else if (themeModeString == 'dark') {
      themeMode = ThemeMode.dark;
    } else if (themeModeString == 'system') {
      themeMode = ThemeMode.system;
    }

    // Font scale
    final fontScaleValue = _prefsOperator.getFontScale() ?? 1.0;

    emit(ThemeState(themeMode: themeMode, fontScale: fontScaleValue));
  }

  Future<void> setThemeMode(ThemeMode mode) async {
    emit(state.copyWith(themeMode: mode));

    final value = switch (mode) {
      ThemeMode.light => 'light',
      ThemeMode.dark => 'dark',
      ThemeMode.system => 'system',
    };

    await _prefsOperator.setThemeMode(value);
  }

  Future<void> setFontScale(double scale) async {
    // You can clamp the value if needed (for accessibility).
    final clamped = scale.clamp(0.8, 1.6);
    emit(state.copyWith(fontScale: clamped));
    await _prefsOperator.setFontScale(clamped);
  }
}
