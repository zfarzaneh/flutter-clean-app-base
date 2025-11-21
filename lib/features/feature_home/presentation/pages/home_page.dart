import 'package:flutter/material.dart';

/// Simple home page to verify the base structure.
/// Later this will be replaced by a BottomNavigationBar root scaffold.
class HomePage extends StatelessWidget {
  const HomePage({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: const Text('Flutter Clean App Base'),
      ),
      body: const Center(
        child: Text(
          'Home Page',
          style: TextStyle(fontSize: 18),
        ),
      ),
    );
  }
}
