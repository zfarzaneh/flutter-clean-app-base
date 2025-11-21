import 'package:flutter/material.dart';
import 'features/feature_home/presentation/pages/home_page.dart';

/// Root application widget.
/// Later we will connect theme, localization, and routing here.
class App extends StatelessWidget {
  const App({super.key});

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      title: 'Flutter Clean App Base',
      debugShowCheckedModeBanner: false,
      theme: ThemeData.light(),
      darkTheme: ThemeData.dark(),
      // For now we always use light theme. This will be dynamic later.
      themeMode: ThemeMode.light,
      home: const HomePage(),
    );
  }
}
