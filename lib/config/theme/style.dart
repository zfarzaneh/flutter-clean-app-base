import 'package:flutter/material.dart';
import 'size_config.dart';

class Style {
  static const Color background = Color(0xFFFEFEFE);
  static const Color lightBackgroundColor = Color(0xFFF2F2F2);
  static const Color darkBackgroundColor1 = Color(0xFF1A2127);
  static const lightGray =  Color(0xffa09f9b);
  static const Color lightPrimaryColor = Color(0xFF2DA4A2);
  static const Color darkSecondColor = Color(0xFF078F8E);

  static const Color textColor = Color(0xFF757575);
  static const Color black = Color(0xFF000000);
  static const Color white = Color(0xFFFFFFFF);
  static const Color grey = Color(0xFFB8BFCE);

  static const Color error = Color.fromRGBO(255, 54, 54, 1.0);

  static const Color purple = Color(0xFF8873F4);
  static const Color purpleLight = Color(0xFF9489F4);
  static const Color purpleExtraLight = Color(0xFFB1A5F6);

  static const Color soDark = Color(0xFF283035);
  static const Color dark = Color(0xFF303A40);
  static const Color lightCardColor = white;

  static const Color darkDividerColor = Color(0x3FFFFFFF);

  // Swatches برای متن و پرایمری
  static const int _primary = 0xFF6366F1;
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

  static const int _text = 0xFF6B7280;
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

  /// Decorations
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

final otpInputDecoration = InputDecoration(
  contentPadding: EdgeInsets.symmetric(
    vertical: getProportionateScreenWidth(15),
  ),
  border: outlineInputBorder(),
  focusedBorder: outlineInputBorder(),
  enabledBorder: outlineInputBorder(),
);

OutlineInputBorder outlineInputBorder() {
  return OutlineInputBorder(
    borderRadius: BorderRadius.circular(getProportionateScreenWidth(15)),
    borderSide: const BorderSide(color: Style.textColor),
  );
}
