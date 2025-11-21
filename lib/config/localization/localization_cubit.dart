import 'package:bloc/bloc.dart';
import 'package:flutter/material.dart';
import '../di/locator.dart';
import 'l10n.dart';
import 'localization_state.dart';
import '../../core/utils/prefs_operator.dart';


/// Handles reading and updating the current app locale.
class LocalizationCubit extends Cubit<LocalizationState> {
  final PrefsOperator _prefs;

  LocalizationCubit({PrefsOperator? prefs})
      : _prefs = prefs ?? locator<PrefsOperator>(),
        super(
        LocalizationState(
          locale: L10n.localeFromCode(
            (prefs ?? locator<PrefsOperator>()).getLang(),
          ),
        ),
      );

  /// Change locale using a Locale object.
  void setLocale(Locale locale) {
    if (!L10n.supportedLocales.contains(locale)) {
      // Ignore unsupported locales defensively.
      return;
    }
    _prefs.setLang(L10n.codeFromLocale(locale));
    emit(LocalizationState(locale: locale));
  }

  /// Convenience method when you only have the language code.
  void setLocaleByCode(String code) {
    final Locale locale = L10n.localeFromCode(code);
    setLocale(locale);
  }
}
