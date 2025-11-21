
//import 'package:flutter_dotenv/flutter_dotenv.dart';
//import 'package:get_it/get_it.dart';
//import 'package:shared_preferences/shared_preferences.dart';

import 'package:get_it/get_it.dart';
import 'package:shared_preferences/shared_preferences.dart';

import '../../core/utils/prefs_operator.dart';
import '../localization/localization_cubit.dart';
import '../theme/size_config.dart';
import '../theme/theme_cubit.dart';



/// Global service locator instance
final locator = GetIt.instance;

/// Registers dependencies for the app (DB, API services, repositories).


Future<void> setupLocator() async {


  // --- Shared Preferences / App-level singletons ----------------------------
  final sp = await SharedPreferences.getInstance();
  locator.registerSingleton<SharedPreferences>(sp);
  locator.registerLazySingleton<PrefsOperator>(() => PrefsOperator());


  locator.registerSingleton<SizeConfig>(SizeConfig());



  // --- Cubits (App-level state) ---------------------------------------------
  locator.registerLazySingleton<LocalizationCubit>(() => LocalizationCubit());
  locator.registerSingleton<ThemeCubit>(ThemeCubit());


}
