import 'package:bloc/bloc.dart';
import 'package:flutter/material.dart';

import '../../core/utils/prefs_operator.dart';
import 'localization_state.dart';

/// Cubit responsible for managing the current locale.
///
/// It persists the chosen language using PrefsOperator.
/// When `locale` is null, the app will follow the system locale.
class LocalizationCubit extends Cubit<LocalizationState> {
  final PrefsOperator _prefsOperator;

  LocalizationCubit(this._prefsOperator) : super(LocalizationState.system()) {
    _loadFromPrefs();
  }

  Future<void> _loadFromPrefs() async {
    final code = _prefsOperator.getLocaleCode();
    if (code == null || code.isEmpty) {
      emit(LocalizationState.system());
      return;
    }

    emit(LocalizationState(locale: Locale(code)));
  }

  Future<void> setLocale(Locale? locale) async {
    if (locale == null) {
      emit(LocalizationState.system());
      await _prefsOperator.setLocaleCode(null);
      return;
    }

    emit(LocalizationState(locale: locale));
    await _prefsOperator.setLocaleCode(locale.languageCode);
  }
}
