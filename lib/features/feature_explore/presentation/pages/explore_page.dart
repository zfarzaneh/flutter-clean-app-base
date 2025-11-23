import 'package:flutter/material.dart';

import '../../../../config/localization/app_localizations.dart';

/// Simple explore tab content.
class ExplorePage extends StatelessWidget {
  const ExplorePage({super.key});

  @override
  Widget build(BuildContext context) {
    final t = AppLocalizations.of(context)!;
    return  Center(
      child: Text(
        t.navExplore,
        style: TextStyle(fontSize: 18),
      ),
    );
  }
}
