import 'package:flutter/material.dart';
import 'package:flutter_localizations/flutter_localizations.dart';

import 'app_localizations.dart';

/// Helper class for localization configuration.
///
/// This file centralizes supported locales and the default locale.
class L10n {
  L10n._();

  static const Locale fallbackLocale = Locale('en');

  static const List<Locale> supportedLocales = <Locale>[
    Locale('en'),
    Locale('fa'),
  ];

  static List<LocalizationsDelegate<dynamic>> get localizationsDelegates {
    return const <LocalizationsDelegate<dynamic>>[
      AppLocalizations.delegate,
      GlobalMaterialLocalizations.delegate,
      GlobalWidgetsLocalizations.delegate,
      GlobalCupertinoLocalizations.delegate,
    ];
  }
}
