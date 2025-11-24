import 'package:flutter/material.dart';

/// A utility class for responsive layout calculations.
///
/// `SizeConfig` initializes screen dimensions and generates
/// proportional size values based on the actual device size.
///
/// Typical usage:
/// ```dart
/// SizeConfig().init(context);
/// double height = getProportionateScreenHeight(120);
/// double width  = getProportionateScreenWidth(60);
/// ```
///
/// This approach ensures UI elements scale consistently across
/// different screen sizes.
class SizeConfig {
  static MediaQueryData? _mediaQueryData;

  /// Full device screen width in logical pixels.
  static double? screenWidth;

  /// Full device screen height in logical pixels.
  static double? screenHeight;

  /// 1% of screen width.
  double? blockSizeHorizontal;

  /// 1% of screen height.
  double? blockSizeVertical;

  /// Total horizontal padding from safe areas (left + right).
  static double? _safeAreaHorizontal;

  /// Total vertical padding from safe areas (top + bottom).
  static double? _safeAreaVertical;

  /// 1% of width excluding safe area.
  static double? safeBlockHorizontal;

  /// 1% of height excluding safe area.
  static double? safeBlockVertical;

  SizeConfig();

  /// Initializes `SizeConfig` using the provided [BuildContext].
  ///
  /// This method must be called inside a widget tree (e.g., inside `build()`
  /// or at the start of your app) to ensure MediaQuery is available.
  void init(BuildContext context) {
    _mediaQueryData = MediaQuery.of(context);
    screenWidth = _mediaQueryData!.size.width;
    screenHeight = _mediaQueryData!.size.height;

    blockSizeHorizontal = screenWidth! / 100;
    blockSizeVertical   = screenHeight! / 100;

    _safeAreaHorizontal =
        _mediaQueryData!.padding.left + _mediaQueryData!.padding.right;
    _safeAreaVertical =
        _mediaQueryData!.padding.top + _mediaQueryData!.padding.bottom;

    safeBlockHorizontal =
        (screenWidth! - _safeAreaHorizontal!) / 100;
    safeBlockVertical =
        (screenHeight! - _safeAreaVertical!) / 100;
  }
}

/// Returns a responsive height based on a reference layout height of 812px.
///
/// Example:
/// ```dart
/// double h = getProportionateScreenHeight(120);
/// ```
///
/// If `SizeConfig` is not initialized, it returns `0`.
double getProportionateScreenHeight(double inputHeight) {
  final double? height = SizeConfig.screenHeight;

  if (height != null) {
    return (inputHeight / 812.0) * height;
  }
  return 0;
}

/// Returns a responsive width based on a reference layout width of 375px.
///
/// Example:
/// ```dart
/// double w = getProportionateScreenWidth(60);
/// ```
double getProportionateScreenWidth(double inputWidth) {
  final double? width = SizeConfig.screenWidth;

  return (inputWidth / 375.0) * width!;
}
