import 'package:flutter/material.dart';

import '../../../../config/localization/app_localizations.dart';

/// Simple home tab content.
/// The parent scaffold (with AppBar & BottomNavigationBar)
/// is provided by the root shell page.
class HomePage extends StatelessWidget {
  const HomePage({super.key});

  @override
  Widget build(BuildContext context) {
    final t = AppLocalizations.of(context)!;
    return  Center(
      child: Text(
        t.navHome,
        style: TextStyle(fontSize: 18),
      ),
    );
  }
}
