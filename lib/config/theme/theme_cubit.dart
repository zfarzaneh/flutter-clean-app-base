import 'package:bloc/bloc.dart';
import 'package:equatable/equatable.dart';
import 'package:flutter/material.dart';
import 'package:flutter_clean_app_base/config/theme/theme.dart';
import '../../core/utils/prefs_operator.dart';
import '../di/locator.dart';

part 'theme_state.dart';

class ThemeCubit extends Cubit<ThemeState> {
  final PrefsOperator _prefs;
  ThemeCubit({PrefsOperator? prefs})
      : _prefs = prefs ?? locator<PrefsOperator>(),
        super(
        ThemeState(
          themeMode: (prefs ?? locator<PrefsOperator>()).loadThemeMode(),
          fontScale: (prefs ?? locator<PrefsOperator>()).loadTextScale(),
        ),
      );

  /// User selects Light / Dark / System
  void setTheme(ThemeMode mode) {
    _prefs.saveThemeMode(mode);
    emit(state.copyWith(themeMode: mode));
  }

  /// System changes brightness (e.g. switching to dark automatically)
  void followSystemBrightness() {
    if (state.themeMode == ThemeMode.system) {
      emit(state.copyWith());
    }
  }

  /// User changes text size manually
  void setFontScale(double scale) {
    if (scale <= 0) return;
    _prefs.saveTextScale(scale);
    emit(state.copyWith(fontScale: scale));
  }

  void increaseFont([double step = 0.1]) =>
      setFontScale((state.fontScale + step).clamp(0.6, 2.0));
  void decreaseFont([double step = 0.1]) =>
      setFontScale((state.fontScale - step).clamp(0.6, 2.0));

  // ---------- Internal ----------
  void _apply({required ThemeMode mode, required double scale, bool persist = true}) {
    AppThemes.setSystemBars(mode);
    emit(state.copyWith(themeMode: mode, fontScale: scale));
    if (persist) {
      //_prefs.setDarkMode(mode == ThemeMode.dark);
    }
  }









}
