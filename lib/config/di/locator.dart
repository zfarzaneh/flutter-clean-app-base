import 'package:get_it/get_it.dart';
import 'package:shared_preferences/shared_preferences.dart';

import '../../core/utils/prefs_operator.dart';
import '../router/app_router.dart';
import '../theme/theme_cubit.dart';
import '../localization/localization_cubit.dart';

final GetIt locator = GetIt.instance;

/// Registers all global dependencies for the application.
///
/// This function must be called before runApp in main.dart.
Future<void> setupLocator() async {
  // SharedPreferences (async dependency)
  final sharedPreferences = await SharedPreferences.getInstance();
  locator.registerSingleton<SharedPreferences>(sharedPreferences);

  // PrefsOperator
  locator.registerLazySingleton<PrefsOperator>(
        () => PrefsOperator(sharedPreferences),
  );

  // ThemeCubit
  locator.registerLazySingleton<ThemeCubit>(
        () => ThemeCubit(locator<PrefsOperator>()),
  );

  // LocalizationCubit
  locator.registerLazySingleton<LocalizationCubit>(
        () => LocalizationCubit(locator<PrefsOperator>()),
  );

  locator.registerLazySingleton<AppRouter>(() => AppRouter());
}
