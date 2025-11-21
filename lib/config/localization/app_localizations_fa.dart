// ignore: unused_import
import 'package:intl/intl.dart' as intl;
import 'app_localizations.dart';

// ignore_for_file: type=lint

/// The translations for Persian (`fa`).
class AppLocalizationsFa extends AppLocalizations {
  AppLocalizationsFa([String locale = 'fa']) : super(locale);

  @override
  String get appTitle => 'دموی Lexilearn';

  @override
  String get demoTitle => 'دمو: زبان، تم و بزرگ‌نمایی';

  @override
  String get changeLanguage => 'تغییر زبان';

  @override
  String get themeMode => 'تم';

  @override
  String get textSize => 'اندازه متن';

  @override
  String get increase => 'بزرگ‌تر';

  @override
  String get decrease => 'کوچک‌تر';

  @override
  String currentScale(String value) {
    return 'بزرگ‌نمایی: $value×';
  }
}
