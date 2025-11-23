import 'package:flutter/material.dart';
import 'app.dart';
import 'config/di/locator.dart';
import 'core/widgets/app_wrapper.dart';

Future<void> main() async {
  WidgetsFlutterBinding.ensureInitialized();
  await setupLocator();
  runApp(const AppWrapper());
}
