import 'package:adaptive_theme/adaptive_theme.dart';
import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:flutter_tdd/core/bloc/device_cubit/device_cubit.dart';
import 'package:flutter_tdd/core/helpers/di.dart';
import 'package:flutter_tdd/core/helpers/global_context.dart';
import 'package:flutter_tdd/core/theme/colors/app_dark_colors.dart';
import 'package:flutter_tdd/core/theme/colors/app_light_colors.dart';

abstract class AppColors {
  static final AppDarkColors _dark = AppDarkColors();
  static final AppLightColors _light = AppLightColors();

  static AppColors get fixedColors => _light;

  static const Color snackBarGreenSuccess = Color(0xFF16A34A);
  static const Color snackBarRedError = Color(0xFFDC2626);
  static const Color snackBarYellowAlert = Color(0xFFF59E0B);

  static AppColors get noContextInstance =>
      getIt.get<GlobalContext>().context().read<DeviceCubit>().state.model.themeMode == AdaptiveThemeMode.dark
          ? _dark
          : _light;

  static AppColors of(BuildContext context) =>
      context.read<DeviceCubit>().state.model.themeMode == AdaptiveThemeMode.dark ? _dark : _light;

  Color get primary;

  Color get secondary;

  Color get greyWhite;

  Color get grey;

  Color get blackOpacity;

  Color get appBarColor;

  Color get white;

  Color get black;

  Color get green;

  Color get background;

  Color get disableGray;

  Color get lightGreen;

  Color get textColor;

  Color get shadowColor;

  Color get gold;

  Color get offWhite;

  Color get lightSecondry;

  Color get selectedCard;

  Color get cardPrimary;

  Color get lightCyanTurquoise;

  Color get blueGrey;

  Color get slightDeepGray;

  Color get grey600;

  Color get borderColor;

  // ---- Design-system tokens (orange redesign) ----

  /// Orange for text / icons on white (meets 4.5:1).
  Color get primaryDeep;

  /// Very light orange tint for chips, selected states, soft surfaces.
  Color get primarySoft;

  /// Light orange for borders on tinted surfaces.
  Color get primaryLight;

  /// Cards, sheets, bars.
  Color get surface;

  /// Primary text colour (warm near-black).
  Color get ink;

  Color get star;

  Color get success;

  Color get error;

  Color get shimmerBase;

  Color get shimmerHighlight;

  /// Dark surface for the floating nav bar, selected chips and dark banners.
  Color get inverseSurface;

  /// Text and icons on [inverseSurface].
  Color get onInverseSurface;
}
