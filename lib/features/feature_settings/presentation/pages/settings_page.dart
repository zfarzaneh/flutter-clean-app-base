import 'package:flutter/material.dart';

/// Simple settings tab content.
/// Later we will add language, theme, and font-scale controls here.
class SettingsPage extends StatelessWidget {
  const SettingsPage({super.key});

  @override
  Widget build(BuildContext context) {
    return const Center(
      child: Text(
        'Settings Page',
        style: TextStyle(fontSize: 18),
      ),
    );
  }
}
