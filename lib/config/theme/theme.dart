import 'package:flutter/material.dart';
import 'color_schemes.dart';
import 'package:flutter/services.dart';


class AppThemes {
  AppThemes._();



  static const _font = 'IRANSans';

  // theme.dart
  static void setSystemBars(ThemeMode mode, {Color? background}) {
    final isLight = mode == ThemeMode.light;
    SystemChrome.setSystemUIOverlayStyle(SystemUiOverlayStyle(
      statusBarColor: Colors.transparent,
      statusBarIconBrightness: isLight ? Brightness.dark : Brightness.light,
      statusBarBrightness: isLight ? Brightness.light : Brightness.dark,
      systemNavigationBarColor: background ?? (isLight ? Colors.white : const Color(0xFF121212)),
      systemNavigationBarIconBrightness: isLight ? Brightness.dark : Brightness.light,
      systemNavigationBarDividerColor: Colors.transparent,
    ));
  }


  static TextTheme _textTheme() {
    return const TextTheme().copyWith(
      titleLarge: const TextStyle(fontFamily: _font, fontWeight: FontWeight.w700),
      titleMedium: const TextStyle(fontFamily: _font),
      titleSmall: const TextStyle(fontFamily: _font),
      bodyLarge: const TextStyle(fontFamily: _font),
      bodyMedium: const TextStyle(fontFamily: _font),
      bodySmall: const TextStyle(fontFamily: _font),
      labelLarge: const TextStyle(fontFamily: _font),
      labelSmall: const TextStyle(fontFamily: _font),
    );
  }

  static ThemeData light({double textScale = 1.0}) {
    final scheme = AppColorSchemes.light();
    return ThemeData(
      useMaterial3: true,
      colorScheme: scheme,
      textTheme: _textTheme().apply(fontSizeFactor: textScale),
      appBarTheme: AppBarTheme(
        elevation: 0,
        backgroundColor: scheme.surface,
        foregroundColor: scheme.onSurface,
        systemOverlayStyle: SystemUiOverlayStyle(
          statusBarColor: scheme.surface,
          statusBarIconBrightness: Brightness.dark,
          statusBarBrightness: Brightness.light,
        ),
      ),
      switchTheme: SwitchThemeData(
        trackColor: MaterialStateProperty.resolveWith((states) {
          if (states.contains(MaterialState.selected)) {
            return scheme.primary.withOpacity(0.5); // روشن
          }
          return Colors.transparent; // پس‌زمینه خاموش
        }),
        trackOutlineColor: MaterialStateProperty.resolveWith((states) {
          if (states.contains(MaterialState.selected)) {
            return scheme.surface; // خط دور ریل وقتی روشن
          }
          return scheme.primary;  // خط دور ریل وقتی خاموش
        }),
        thumbColor: MaterialStateProperty.resolveWith((states) {
          if (states.contains(MaterialState.selected)) {
            return scheme.primary; // دکمه روشن
          }
          return scheme.primary;     // دکمه خاموش سفید
        }),
      ),
      navigationBarTheme: NavigationBarThemeData(
        backgroundColor: scheme.surfaceVariant.withOpacity(.50),
        indicatorColor: scheme.secondary.withOpacity(.80),
        elevation: 8,
        height: 80,
        labelBehavior: NavigationDestinationLabelBehavior.alwaysShow,

        iconTheme: WidgetStateProperty.resolveWith((states) {
          final isActive = states.contains(WidgetState.selected);
          return IconThemeData(
            color: isActive ? scheme.primary : scheme.onSurface.withOpacity(.6),
          );
        }),

        labelTextStyle: WidgetStateProperty.resolveWith((states) {
          final isActive = states.contains(WidgetState.selected);
          return TextStyle(
            fontWeight: FontWeight.w600,
            color: isActive ? scheme.primary : scheme.onSurface.withOpacity(.7),
          );
        }),

        /// این همون قسمت overlayColor هست 👇
        overlayColor: WidgetStateProperty.resolveWith<Color?>((states) {
          if (states.contains(WidgetState.pressed)) {
            return scheme.primary.withOpacity(0.2); // وقتی فشار داده میشه
          }
          if (states.contains(WidgetState.hovered)) {
            return scheme.primary.withOpacity(0.1); // وقتی هاور میشه (وب/دسکتاپ)
          }
          if (states.contains(WidgetState.focused)) {
            return scheme.secondary.withOpacity(0.2); // وقتی فوکوس داره
          }
          return null; // حالت عادی
        }),
      ),

      cardTheme: CardThemeData(
        color: scheme.surfaceBright,
        shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(20),
          side:  BorderSide(
          color: scheme.surfaceVariant, // Border color
          width: 1.0, // Border width
        ),),
        elevation: 4,
        margin: EdgeInsets.all(8), shadowColor: Colors.black.withOpacity(0.3)
      ),
    );
  }

  static ThemeData dark({double textScale = 1.0}) {
    final scheme = AppColorSchemes.dark();
    return ThemeData(
      dividerColor: Colors.white,
      appBarTheme: AppBarTheme(
        elevation: 0,
        scrolledUnderElevation: 0,
        backgroundColor: scheme.surface,
        foregroundColor: scheme.onSurface,
        systemOverlayStyle: SystemUiOverlayStyle(
          statusBarColor: Colors.transparent,      // یا scheme.surface
          statusBarIconBrightness: Brightness.light,
          statusBarBrightness: Brightness.dark,
          systemNavigationBarColor: scheme.background,          // 👈 رنگ نوار پایین
          systemNavigationBarIconBrightness: Brightness.light,
        ),

      ),


      useMaterial3: true,
      colorScheme: scheme,
      textTheme: _textTheme().apply(fontSizeFactor: textScale),
      inputDecorationTheme: InputDecorationTheme(
        filled: true,
        fillColor: scheme.surfaceVariant,
        border: OutlineInputBorder(
          borderRadius: BorderRadius.circular(12),
          borderSide: BorderSide.none,
        ),
        enabledBorder: OutlineInputBorder(
          borderRadius: BorderRadius.circular(12),
          borderSide: BorderSide(color: scheme.outlineVariant),
        ),
        focusedBorder: OutlineInputBorder(
          borderRadius: BorderRadius.circular(12),
          borderSide:  BorderSide(color: scheme.outlineVariant, width: 1.5),
        ),
        hintStyle: const TextStyle(color: Colors.white),
        labelStyle: const TextStyle(color: Colors.white),
      ),
      switchTheme: SwitchThemeData(
        trackColor: MaterialStateProperty.resolveWith((states) {
          if (states.contains(MaterialState.selected)) {
            return scheme.primary.withOpacity(0.5); // روشن
          }
          return scheme.surface; // پس‌زمینه خاموش
        }),
          trackOutlineColor: MaterialStateProperty.resolveWith((states) {
            if (states.contains(MaterialState.selected)) {
              return scheme.surface; // خط دور ریل وقتی روشن
            }
            return Colors.white;  // خط دور ریل وقتی خاموش
          }),
        thumbColor: MaterialStateProperty.resolveWith((states) {
          if (states.contains(MaterialState.selected)) {
            return scheme.primary; // دکمه روشن
          }
          return Colors.white;     // دکمه خاموش سفید
        }),
      ),
      navigationBarTheme: NavigationBarThemeData(
        backgroundColor: scheme.surface,                 // یا scheme.background برای هماهنگی با دارک
        indicatorColor: scheme.primary.withOpacity(.50),
        elevation: 8,
        height: 72,
        labelBehavior: NavigationDestinationLabelBehavior.alwaysShow,
        iconTheme: WidgetStateProperty.resolveWith((states) {
          final isActive = states.contains(WidgetState.selected);
          return IconThemeData(color: isActive ? scheme.inversePrimary : scheme.onSurface.withOpacity(.75));
        }),
        labelTextStyle: WidgetStateProperty.resolveWith((states) {
          final isActive = states.contains(WidgetState.selected);
          return TextStyle(
            fontWeight: FontWeight.w600,
            color: isActive ? scheme.inversePrimary : scheme.onSurface.withOpacity(.85),
          );
        }),
      ),
      cardTheme: CardThemeData(
        color: scheme.surface,
        shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(20),
          side:  BorderSide(
            color: scheme.surfaceVariant, // Border color
            width: 1.0, // Border width
          ),),
        elevation: 8,
        margin: EdgeInsets.all(8),
      ),
    );
  }


}
