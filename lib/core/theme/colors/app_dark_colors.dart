import 'package:flutter/material.dart';
import 'package:flutter_tdd/core/theme/colors/app_colors.dart';

/// Dark palette. Dark mode is not exposed in the app yet; this keeps the
/// tokens coherent (the old file swapped white/black and had invalid
/// 9-digit hex values) so it can be enabled later safely.
///
/// Note: many screens use `colors.white` as "surface" and `colors.black` as
/// "text", so those are intentionally inverted here.
class AppDarkColors extends AppColors {
  @override
  Color get primary => const Color(0xFFF97316);

  @override
  Color get primaryDeep => const Color(0xFFFB923C);

  @override
  Color get primarySoft => const Color(0xFF2A1A10);

  @override
  Color get primaryLight => const Color(0xFF4A2A16);

  @override
  Color get secondary => const Color(0xFFFBBF24);

  @override
  Color get ink => const Color(0xFFF5F5F4);

  @override
  Color get surface => const Color(0xFF1C1917);

  @override
  Color get white => const Color(0xFF1C1917);

  @override
  Color get black => const Color(0xFFF5F5F4);

  @override
  Color get background => const Color(0xFF0F0D0C);

  @override
  Color get appBarColor => const Color(0xFF0F0D0C);

  @override
  Color get blackOpacity => const Color(0xFFD6D3D1);

  @override
  Color get textColor => const Color(0xFFA8A29E);

  @override
  Color get grey600 => const Color(0xFFD6D3D1);

  @override
  Color get grey => const Color(0xFF78716C);

  @override
  Color get slightDeepGray => const Color(0xFF78716C);

  @override
  Color get greyWhite => const Color(0xFF292524);

  @override
  Color get borderColor => const Color(0xFF292524);

  @override
  Color get disableGray => const Color(0xFF44403C);

  @override
  Color get shadowColor => const Color(0x66000000);

  @override
  Color get offWhite => const Color(0xFF1C1917);

  @override
  Color get selectedCard => const Color(0xFF231F1D);

  @override
  Color get blueGrey => const Color(0xFF231F1D);

  @override
  Color get cardPrimary => const Color(0xFF4A2A16);

  @override
  Color get lightSecondry => const Color(0xFF4A2A16);

  @override
  Color get lightGreen => const Color(0xFF2A1A10);

  @override
  Color get lightCyanTurquoise => const Color(0xFF2A1A10);

  @override
  Color get green => const Color(0xFF22C55E);

  @override
  Color get success => const Color(0xFF22C55E);

  @override
  Color get error => const Color(0xFFF87171);

  @override
  Color get gold => const Color(0xFFFBBF24);

  @override
  Color get star => const Color(0xFFFBBF24);

  @override
  Color get shimmerBase => const Color(0xFF231F1D);

  @override
  Color get shimmerHighlight => const Color(0xFF2E2926);

  @override
  Color get inverseSurface => const Color(0xFFF5F5F4);

  @override
  Color get onInverseSurface => const Color(0xFF111111);
}
