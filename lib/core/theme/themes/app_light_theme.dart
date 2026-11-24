import 'package:flutter/material.dart';
import 'package:flutter/services.dart';
import 'package:flutter_tdd/core/theme/colors/app_colors.dart';
import 'package:flutter_tdd/core/theme/colors/app_light_colors.dart';
import 'package:flutter_tdd/core/theme/themes/app_theme.dart';

class AppLightTheme extends AppTheme {
  final AppColors _c = AppLightColors();

  @override
  ThemeData get theme => AppTheme.build(
        colors: _c,
        colorScheme: colorScheme,
        overlay: SystemUiOverlayStyle.dark.copyWith(
          statusBarColor: Colors.transparent,
          systemNavigationBarColor: Colors.transparent,
          systemNavigationBarIconBrightness: Brightness.dark,
        ),
      );

  @override
  ColorScheme get colorScheme => ColorScheme(
        // Was Brightness.dark with surface = primary / onSurface = white,
        // which made default dialogs, menus, pickers and sheets render
        // teal-on-white with unreadable text.
        brightness: Brightness.light,
        primary: _c.primary,
        onPrimary: Colors.white,
        primaryContainer: _c.primarySoft,
        onPrimaryContainer: _c.primaryDeep,
        secondary: _c.secondary,
        onSecondary: _c.ink,
        error: _c.error,
        onError: Colors.white,
        background: _c.background,
        onBackground: _c.ink,
        surface: _c.surface,
        onSurface: _c.ink,
        onSurfaceVariant: _c.textColor,
        outline: _c.borderColor,
        outlineVariant: _c.greyWhite,
        surfaceTint: Colors.transparent,
      );
}
