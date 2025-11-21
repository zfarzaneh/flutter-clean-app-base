import 'package:flutter/widgets.dart';

/// Spacing extensions for quick paddings/gaps in widgets.
/// Usage: 16.ph (vertical space), 12.pw (horizontal space)
extension Spacing on num {
  SizedBox get ph => SizedBox(height: toDouble());
  SizedBox get pw => SizedBox(width: toDouble());
}

/// TextStyle helpers for semantic weights
extension TextStyleX on TextStyle {
  TextStyle get semibold => copyWith(fontWeight: FontWeight.w600);
  TextStyle get bold => copyWith(fontWeight: FontWeight.w700);
}
