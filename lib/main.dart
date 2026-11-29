import 'package:firebase_core/firebase_core.dart';
import 'package:flutter/material.dart';
import 'package:flutter/services.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:flutter_tdd/core/bloc/app_settings_cubit/app_settings_cubit.dart';
import 'package:adaptive_theme/adaptive_theme.dart';
import 'package:flutter_phoenix/flutter_phoenix.dart';
import 'package:flutter_tdd/core/bloc/device_cubit/device_cubit.dart';
import 'package:flutter_tdd/core/helpers/global_notification.dart';
import 'package:shared_preferences/shared_preferences.dart';

import 'core/helpers/di.dart';
import 'core/routes/router_imports.dart';
import 'my_app.dart';

void main() async {
  // debugPaintSizeEnabled = true;
  WidgetsFlutterBinding.ensureInitialized();
  // Draw behind the status / navigation bars so they take the app's own
  // background (the status bar was solid black with invisible icons).
  SystemChrome.setEnabledSystemUIMode(SystemUiMode.edgeToEdge);
  SystemChrome.setSystemUIOverlayStyle(const SystemUiOverlayStyle(
    statusBarColor: Colors.transparent,
    statusBarIconBrightness: Brightness.dark,
    statusBarBrightness: Brightness.light,
    systemNavigationBarColor: Colors.transparent,
    systemNavigationBarDividerColor: Colors.transparent,
    systemNavigationBarIconBrightness: Brightness.dark,
    systemNavigationBarContrastEnforced: false,
  ));
  await Firebase.initializeApp();
  // FlutterError.onError = FirebaseCrashlytics.instance.recordFlutterError;
  getIt.registerSingleton(SharedPreferences.getInstance());
  getIt.registerSingleton(AppRouter());
  await configureDependencies();
  getIt<GlobalNotification>().setupNotification();
  // Restore the appearance chosen in settings (light / dark / system).
  final savedThemeMode = await AdaptiveTheme.getThemeMode();
  runApp(
    MultiBlocProvider(
      providers: [
        BlocProvider(
          create: (BuildContext context) {
            final cubit = DeviceCubit();
            if (savedThemeMode != null) cubit.updateThemeMode(savedThemeMode);
            return cubit;
          },
        ),
        // App-control settings from the dashboard (minimum version,
        // maintenance, feature kill switches). Loaded in the background.
        BlocProvider(create: (_) => AppSettingsCubit()..load()),
      ],
      child: Phoenix(
        child: const MyApp(),
      ),
    ),
  );
}
