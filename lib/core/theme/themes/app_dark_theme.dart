import 'package:flutter/material.dart';
import 'package:flutter/services.dart';
import 'package:flutter_tdd/core/theme/colors/app_colors.dart';
import 'package:flutter_tdd/core/theme/colors/app_dark_colors.dart';
import 'package:flutter_tdd/core/theme/themes/app_theme.dart';

class AppDarkTheme extends AppTheme {
  final AppColors _c = AppDarkColors();

  @override
  ThemeData get theme => AppTheme.build(
        colors: _c,
        colorScheme: colorScheme,
        overlay: SystemUiOverlayStyle.light.copyWith(statusBarColor: Colors.transparent),
      );

  @override
  ColorScheme get colorScheme => ColorScheme(
        brightness: Brightness.dark,
        primary: _c.primary,
        onPrimary: Colors.white,
        primaryContainer: _c.primarySoft,
        onPrimaryContainer: _c.primaryDeep,
        secondary: _c.secondary,
        onSecondary: Colors.black,
        error: _c.error,
        onError: Colors.black,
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
