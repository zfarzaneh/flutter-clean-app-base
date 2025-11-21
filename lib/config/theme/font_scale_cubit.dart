// lib/config/style/font_scale_cubit.dart
import 'package:flutter_bloc/flutter_bloc.dart';
import '../../core/utils/prefs_operator.dart';
import '../di/locator.dart';


class FontScaleCubit extends Cubit<double> {
  final PrefsOperator _prefs;
  FontScaleCubit({PrefsOperator? prefs})
      : _prefs = prefs ?? locator<PrefsOperator>(),
        super(1.0) {
    // Load initial
    final saved = _prefs.getFontScale();
    emit(saved <= 0 ? 1.0 : saved);
  }

  void update(double scale) {
    if (scale <= 0) return;
    _prefs.setFontScale(scale);
    emit(scale);
  }

  void increase([double step = 0.1]) => update((state + step).clamp(0.6, 2.0));
  void decrease([double step = 0.1]) => update((state - step).clamp(0.6, 2.0));
}
