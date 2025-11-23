import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';

import '../../../../config/localization/app_localizations.dart';
import '../../../../config/theme/theme_cubit.dart';

/// Section widget that controls the global text scale factor.
///
/// It uses [ThemeCubit] to read and update the `fontScale` value,
/// which is then applied globally in `MaterialApp.builder`.
class ScaleSection extends StatelessWidget {
  const ScaleSection({super.key});

  // Minimum and maximum allowed font scale.
  static const double _minScale = 0.8;
  static const double _maxScale = 1.6;
  static const double _step = 0.1;

  @override
  Widget build(BuildContext context) {
    final t = AppLocalizations.of(context)!;

    return BlocBuilder<ThemeCubit, ThemeState>(
      buildWhen: (previous, current) =>
      previous.fontScale != current.fontScale,
      builder: (context, state) {
        final double scale = state.fontScale;

        return Card(
          child: Padding(
            padding: const EdgeInsets.all(16),
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Text(
                  t.settingsSectionTextSize,
                  style: Theme.of(context).textTheme.titleMedium,
                ),
                const SizedBox(height: 8),
                Row(
                  children: [
                    IconButton(
                      tooltip: t.textscaleDecrease,
                      icon: const Icon(Icons.remove),
                      onPressed: () {
                        final double next = (scale - _step)
                            .clamp(_minScale, _maxScale)
                            .toDouble();
                        context
                            .read<ThemeCubit>()
                            .setFontScale(next);
                      },
                    ),
                    Expanded(
                      child: Slider(
                        value: scale.clamp(_minScale, _maxScale),
                        min: _minScale,
                        max: _maxScale,
                        divisions:
                        ((_maxScale - _minScale) / _step).round(),
                        label: scale.toStringAsFixed(1),
                        onChanged: (double value) {
                          context
                              .read<ThemeCubit>()
                              .setFontScale(value);
                        },
                      ),
                    ),
                    IconButton(
                      tooltip: t.textscaleIncrease,
                      icon: const Icon(Icons.add),
                      onPressed: () {
                        final double next = (scale + _step)
                            .clamp(_minScale, _maxScale)
                            .toDouble();
                        context
                            .read<ThemeCubit>()
                            .setFontScale(next);
                      },
                    ),
                  ],
                ),
                const SizedBox(height: 4),
                Text(
                  t.textscaleCurrent(scale),
                  style: Theme.of(context)
                      .textTheme
                      .bodySmall
                      ?.copyWith(color: Colors.grey),
                ),
              ],
            ),
          ),
        );
      },
    );
  }
}
