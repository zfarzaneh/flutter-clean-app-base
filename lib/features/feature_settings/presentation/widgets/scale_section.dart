import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';

import '../../../../config/localization/app_localizations.dart';
import '../../../../config/theme/theme_cubit.dart';

class ScaleSection extends StatelessWidget {
  @override
  Widget build(BuildContext context) {
    final t = AppLocalizations.of(context)!;
    final scale = context.select<ThemeCubit, double>((c) => c.state.fontScale);
    final themeCubit = context.read<ThemeCubit>();

    return Column(
      crossAxisAlignment: CrossAxisAlignment.center,
      children: [
        Text(t.textSize, style: Theme.of(context).textTheme.titleMedium),
        const SizedBox(height: 8),
        Row(
          children: [
            IconButton(
              tooltip: t.decrease,
              icon: const Icon(Icons.remove),
              onPressed: () =>
                  themeCubit.setFontScale((scale - 0.1).clamp(0.8, 1.6)),
            ),
            Expanded(
              child: Slider(
                value: scale,
                min: 0.8,
                max: 1.6,
                divisions: 8,
                label: scale.toStringAsFixed(1),
                onChanged: (v) => themeCubit.setFontScale(v),
              ),
            ),
            IconButton(
              tooltip: t.increase,
              icon: const Icon(Icons.add),
              onPressed: () =>
                  themeCubit.setFontScale((scale + 0.1).clamp(0.8, 1.6)),
            ),
          ],
        ),
        Text(
          t.currentScale(scale.toStringAsFixed(1)),
          style: Theme.of(context).textTheme.bodySmall,
        ),
      ],
    );
  }
}
