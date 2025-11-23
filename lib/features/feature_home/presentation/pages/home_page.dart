import 'package:flutter/material.dart';

/// Simple home tab content.
/// The parent scaffold (with AppBar & BottomNavigationBar)
/// is provided by the root shell page.
class HomePage extends StatelessWidget {
  const HomePage({super.key});

  @override
  Widget build(BuildContext context) {
    return const Center(
      child: Text(
        'Home Page',
        style: TextStyle(fontSize: 18),
      ),
    );
  }
}
