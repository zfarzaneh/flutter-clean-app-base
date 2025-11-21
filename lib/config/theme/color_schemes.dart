import 'package:flutter/material.dart';

class BrandColors {
  BrandColors._();
  static const navy   = Color(0xFF2E6E8D);
  static const orange = Color(0xFFFB9F2D);
  static const sky    = Color(0xFF64B5D1);
  static const teal   = Color(0xFF80D8DA);
  static const bgSoft = Color(0xFFF7F9FA);
}

class AppColorSchemes {
  AppColorSchemes._();

  static ColorScheme light() => const ColorScheme(
    brightness: Brightness.light,
    primary: BrandColors.navy,
    onPrimary: Colors.white,
    secondary: BrandColors.orange,
    onSecondary: BrandColors.navy, // متن تیره روی نارنجی خواناتر می‌شود
    tertiary: BrandColors.sky,
    onTertiary: Colors.white,
    surface: Colors.white,
      surfaceBright:BrandColors.bgSoft,
    onSurface: Color(0xFF1A1F24),
    background: BrandColors.bgSoft,
    onBackground: Color(0xFF1A1F24),
    error: Color(0xFFBA1A1A),
    onError: Colors.white,
    surfaceVariant: Color(0xFFE7EEF2), // برای چیپ/کپسول‌های ملایم
    onSurfaceVariant: Color(0xFF3B4A55),
    outline: Color(0xFFD9E3E8),
    shadow: Colors.black12,
    scrim: Colors.black54,
    inverseSurface: Color(0xFF2A2F33),
    onInverseSurface: Colors.white,
    inversePrimary: BrandColors.sky,
  );

  static ColorScheme dark() => const ColorScheme(
    brightness: Brightness.dark,
    primary: Color(0xFF6CBED0),
    onPrimary: Colors.black,
    secondary: Color(0xFFFFC071),
    onSecondary: Colors.black,
    tertiary: Color(0xFF7FD0E6),
    onTertiary: Colors.black,

    surface: Color(0xFF022535),
    onSurface: Colors.white,

    background: Color(0xFF181A1B),
    onBackground: Colors.white,

    error: Color(0xFFFFB4AB),
    onError: Color(0xFF690005),

    surfaceVariant: Color(0xFF022B3E),
    onSurfaceVariant: Color(0xFFBAC7D0),
    outline: Color(0xFF3A454D),

    shadow: Colors.black54,
    scrim: Colors.black87,
    inverseSurface: Colors.white,
    onInverseSurface: Color(0xFF1A1F24),
    inversePrimary: Color(0xFFF6A23A),
  );

}

extension AppGradients on ColorScheme {
  LinearGradient get mainGradient => LinearGradient(
    colors: [surface, background], // اگر بخواهی گرادیان ملایم بسازی
    begin: Alignment.topCenter,
    end: Alignment.bottomCenter,
  );
}
