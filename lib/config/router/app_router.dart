import 'package:flutter/material.dart';
import '../../core/widgets/splash_page.dart';
import '../../features/feature_shell/presentation/pages/app_shell_page.dart';

/// Route name constants used across the app.
class AppRoutes {
  static const String splash = '/';
  static const String shell = '/shell';

// Later you can add:
// static const String home = '/home';
// static const String explore = '/explore';
// static const String settings = '/settings';
}

/// Central application router.
///
/// All route mappings are defined here so that navigation
/// stays out of the presentation widgets.
class AppRouter {
  Route<dynamic> onGenerateRoute(RouteSettings settings) {
    switch (settings.name) {
      case AppRoutes.splash:
        return MaterialPageRoute(
          builder: (_) => const SplashScreen(),
          settings: settings,
        );

      case AppRoutes.shell:
        return MaterialPageRoute(
          builder: (_) => const AppShellPage(),
          settings: settings,
        );

      default:
      // Fallback route
        return MaterialPageRoute(
          builder: (_) => const AppShellPage(),
          settings: settings,
        );
    }
  }
}
