import 'package:flutter/material.dart';
import 'package:flutter/services.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:flutter_clean_app_base/core/widgets/splash_page.dart';
import '../../config/di/locator.dart';
import '../../config/localization/localization_cubit.dart';
import '../../config/localization/localization_state.dart';
import '../../config/localization/l10n.dart';
import '../../config/router/app_router.dart';
import '../../config/theme/theme.dart';
import '../../config/theme/theme_cubit.dart';
import '../../features/feature_shell/presentation/pages/app_shell_page.dart';

/// App-level wrapper that listens to system changes:
/// - Locale
/// - Text scale
/// - Platform brightness
///
/// It then dispatches updates into the corresponding cubits.
class AppWrapper extends StatefulWidget {
  const AppWrapper({super.key});

  @override
  State<AppWrapper> createState() => _AppWrapperState();
}

class _AppWrapperState extends State<AppWrapper>
    with WidgetsBindingObserver {

  @override
  @override
  void initState() {
    super.initState();
    WidgetsBinding.instance.addObserver(this);
    SystemChrome.setEnabledSystemUIMode(
      SystemUiMode.manual,
      overlays: [SystemUiOverlay.top],
    );
  }


  @override
  @override
  void dispose() {
    WidgetsBinding.instance.removeObserver(this);

    super.dispose();
  }


  // -----------------------------
  // Handle system locale changes
  // -----------------------------
  @override
  void didChangeLocales(List<Locale>? locales) {
    final loc = locales?.isNotEmpty == true ? locales!.first : null;
    context.read<LocalizationCubit>().setLocale(loc);
    super.didChangeLocales(locales);
  }

  // -----------------------------
  // Handle system text scale changes
  // -----------------------------
  @override
  void didChangeTextScaleFactor() {
    final sysScale = MediaQuery.of(context).textScaleFactor;
    context.read<ThemeCubit>().setFontScale(sysScale);
    super.didChangeTextScaleFactor();
  }

  // -----------------------------
  // Dark / Light system mode
  // -----------------------------
  @override
  void didChangePlatformBrightness() {
    final brightness = WidgetsBinding.instance.window.platformBrightness;
    context.read<ThemeCubit>().setThemeMode(
      brightness == Brightness.dark ? ThemeMode.dark : ThemeMode.light,
    );
    super.didChangePlatformBrightness();
  }

  @override
  @override
  Widget build(BuildContext context) {
    final themeCubit = locator<ThemeCubit>();
    final localizationCubit = locator<LocalizationCubit>();
    final appRouter = locator<AppRouter>();
    return MultiBlocProvider(
      providers: [
        BlocProvider<ThemeCubit>.value(value: themeCubit),
        BlocProvider<LocalizationCubit>.value(value: localizationCubit),
      ],
      child: BlocBuilder<ThemeCubit, ThemeState>(
        builder: (context, themeState) {
          return BlocBuilder<LocalizationCubit, LocalizationState>(
            builder: (context, localizationState) {
              return MaterialApp(
                title: 'Flutter Clean App Base',
                debugShowCheckedModeBanner: false,

                locale: localizationState.locale,
                supportedLocales: L10n.supportedLocales,
                localizationsDelegates: L10n.localizationsDelegates,

                theme: AppThemes.light(),
                darkTheme: AppThemes.dark(),
                themeMode: themeState.themeMode,

                onGenerateRoute: appRouter.onGenerateRoute,
                initialRoute: AppRoutes.splash,

                // IMPORTANT: system bars must be configured INSIDE builder
                builder: (context, child) {
                  final mediaQuery = MediaQuery.of(context);
                  final theme = Theme.of(context);

                  final bool isSystemDark = theme.brightness == Brightness.dark;
                  final ThemeMode systemMode =
                  isSystemDark ? ThemeMode.dark : ThemeMode.light;

                  final ThemeMode effectiveMode =
                  themeState.themeMode == ThemeMode.system
                      ? systemMode
                      : themeState.themeMode;

                  // Use NavigationBar background color if provided, otherwise fallback to surface
                  final Color navBarColor =
                      theme.navigationBarTheme.backgroundColor ??
                          theme.colorScheme.surface;

                  AppThemes.setSystemBars(
                    effectiveMode,
                    background: navBarColor,
                  );


                  return MediaQuery(
                    data: mediaQuery.copyWith(
                      textScaleFactor: themeState.fontScale,
                    ),
                    child: child!,
                  );
                },
                            );
            },
          );
        },
      ),
    );
  }

}
