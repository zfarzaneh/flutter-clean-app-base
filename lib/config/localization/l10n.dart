import 'package:flutter/material.dart';

/// Central place to define supported locales and helpers.
class L10n {
  /// List of all supported locales in the app.
  static const List<Locale> supportedLocales = <Locale>[
    Locale('en'),
    Locale('fa'),
    Locale('ar'),
  ];

  /// Fallback locale used when stored value is invalid.
  static const Locale defaultLocale = Locale('en');

  /// Convert language code (e.g. "en") to a Locale object.
  static Locale localeFromCode(String code) {
    return supportedLocales.firstWhere(
          (locale) => locale.languageCode == code,
      orElse: () => defaultLocale,
    );
  }

  /// Convert a Locale object to its language code.
  static String codeFromLocale(Locale locale) => locale.languageCode;
}
