import 'package:flutter/material.dart';
import 'size_config.dart';

/// Provides global design tokens such as color palette,
/// text colors, swatches, and input decorations.
///
/// This class does not contain dynamic theme logic —
/// it simply aggregates reusable style definitions used
/// across the application.
class Style {
  Style._(); // Prevent instantiation

  /// Global background colors
  static const Color background = Color(0xFFFEFEFE);
  static const Color lightBackgroundColor = Color(0xFFF2F2F2);
  static const Color darkBackgroundColor1 = Color(0xFF1A2127);

  /// Neutral colors
  static const Color lightGray = Color(0xFFA09F9B);
  static const Color textColor = Color(0xFF757575);
  static const Color black = Color(0xFF000000);
  static const Color white = Color(0xFFFFFFFF);
  static const Color grey = Color(0xFFB8BFCE);

  /// Error & alert colors
  static const Color error = Color.fromRGBO(255, 54, 54, 1.0);

  /// Accent / brand-semantic colors
  static const Color lightPrimaryColor = Color(0xFF2DA4A2);
  static const Color darkSecondColor = Color(0xFF078F8E);

  /// Purples (often used for onboarding / highlight UI)
  static const Color purple = Color(0xFF8873F4);
  static const Color purpleLight = Color(0xFF9489F4);
  static const Color purpleExtraLight = Color(0xFFB1A5F6);

  /// Cards & Dividers
  static const Color soDark = Color(0xFF283035);
  static const Color dark = Color(0xFF303A40);
  static const Color lightCardColor = white;

  static const Color darkDividerColor = Color(0x3FFFFFFF);

  // --------------------------------------------------------
  // MaterialColor Swatches (Primary + Text)
  // --------------------------------------------------------

  /// Base primary color (Indigo-like palette)
  static const int _primary = 0xFF6366F1;

  /// Full primary swatch used by ThemeData()
  static const MaterialColor primarySwatch = MaterialColor(_primary, {
    50: Color(0xFFECEDFD),
    100: Color(0xFFD0D1FB),
    200: Color(0xFFB1B3F8),
    300: Color(0xFF9294F5),
    400: Color(0xFF7A7DF3),
    500: Color(_primary),
    600: Color(0xFF5B5EEF),
    700: Color(0xFF5153ED),
    800: Color(0xFF4749EB),
    900: Color(0xFF3538E7),
  });

  /// Base text color (neutral palette)
  static const int _text = 0xFF6B7280;

  /// Swatch for text hierarchy in UI
  static const MaterialColor textSwatch = MaterialColor(_text, {
    50: Color(0xFFF9FAFB),
    100: Color(0xFFF3F4F6),
    200: Color(0xFFE5E7EB),
    300: Color(0xFFD1D5DB),
    400: Color(0xFF9CA3AF),
    500: Color(_text),
    600: Color(0xFF4B5563),
    700: Color(0xFF374151),
    800: Color(0xFF1F2937),
    900: Color(0xFF111827),
  });

  // --------------------------------------------------------
  // Input Decorations
  // --------------------------------------------------------

  /// Returns a standard rounded input decoration.
  ///
  /// This method keeps form styling consistent across the app.
  static InputDecoration inputDecoration(String label) {
    return InputDecoration(
      labelText: label,
      border: OutlineInputBorder(
        borderRadius: BorderRadius.circular(12),
        borderSide: const BorderSide(color: Colors.white),
      ),
      focusedBorder: OutlineInputBorder(
        borderRadius: BorderRadius.circular(12),
        borderSide: const BorderSide(color: Colors.white),
      ),
    );
  }
}

/// OTP-specific input decoration used for 1-character text fields.
///
/// Automatically adjusts padding using `getProportionateScreenWidth`.
final InputDecoration otpInputDecoration = InputDecoration(
  contentPadding: EdgeInsets.symmetric(
    vertical: getProportionateScreenWidth(15),
  ),
  border: outlineInputBorder(),
  focusedBorder: outlineInputBorder(),
  enabledBorder: outlineInputBorder(),
);

/// Border style used across auth/OTP fields.
///
/// Uses responsive radius to maintain consistency across devices.
OutlineInputBorder outlineInputBorder() {
  return OutlineInputBorder(
    borderRadius: BorderRadius.circular(getProportionateScreenWidth(15)),
    borderSide: const BorderSide(color: Style.textColor),
  );
}
