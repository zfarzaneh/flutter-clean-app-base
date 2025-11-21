// ignore: unused_import
import 'package:intl/intl.dart' as intl;
import 'app_localizations.dart';

// ignore_for_file: type=lint

/// The translations for English (`en`).
class AppLocalizationsEn extends AppLocalizations {
  AppLocalizationsEn([String locale = 'en']) : super(locale);

  @override
  String get appTitle => 'Lexilearn Demo';

  @override
  String get demoTitle => 'Demo: Language, Theme and Zoom';

  @override
  String get changeLanguage => 'Change language';

  @override
  String get themeMode => 'Theme';

  @override
  String get textSize => 'Text size';

  @override
  String get increase => 'Increase';

  @override
  String get decrease => 'Decrease';

  @override
  String currentScale(String value) {
    return 'Scale: ${value}x';
  }
}
