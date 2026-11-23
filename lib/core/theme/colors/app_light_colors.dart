import 'package:flutter/material.dart';
import 'package:flutter_tdd/core/theme/colors/app_colors.dart';

/// Daleel light palette – warm orange brand on warm neutrals.
///
/// Legacy getter names are kept so all existing screens pick up the new
/// palette automatically; they now map onto the new design tokens.
class AppLightColors extends AppColors {
  // ---- Brand ----
  @override
  Color get primary => const Color(0xFFEA580C);

  @override
  Color get primaryDeep => const Color(0xFFC2410C);

  @override
  Color get primarySoft => const Color(0xFFFFF4EC);

  @override
  Color get primaryLight => const Color(0xFFFFE2CC);

  /// Warm amber used for secondary highlights.
  @override
  Color get secondary => const Color(0xFFF59E0B);

  // ---- Neutrals ----
  @override
  Color get ink => const Color(0xFF1C1917);

  @override
  Color get surface => Colors.white;

  @override
  Color get white => Colors.white;

  @override
  Color get black => const Color(0xFF1C1917);

  @override
  Color get background => const Color(0xFFFAF8F6);

  @override
  Color get appBarColor => const Color(0xFFFAF8F6);

  @override
  Color get blackOpacity => const Color(0xFF57534E);

  @override
  Color get textColor => const Color(0xFF6B6460);

  @override
  Color get grey600 => const Color(0xFF57534E);

  @override
  Color get grey => const Color(0xFFA8A29E);

  @override
  Color get slightDeepGray => const Color(0xFFA8A29E);

  @override
  Color get greyWhite => const Color(0xFFEDE8E3);

  @override
  Color get borderColor => const Color(0xFFEEE9E4);

  @override
  Color get disableGray => const Color(0xFFD6D3D1);

  @override
  Color get shadowColor => const Color(0x141C1917);

  @override
  Color get offWhite => const Color(0xFFF5F2EF);

  // ---- Tints (legacy names) ----
  @override
  Color get selectedCard => const Color(0xFFF7F4F1);

  @override
  Color get blueGrey => const Color(0xFFF7F4F1);

  @override
  Color get cardPrimary => const Color(0xFFFFE2CC);

  @override
  Color get lightSecondry => const Color(0xFFFFE2CC);

  @override
  Color get lightGreen => const Color(0xFFFFF1E6);

  @override
  Color get lightCyanTurquoise => const Color(0xFFFFF1E6);

  // ---- Semantic ----
  @override
  Color get green => const Color(0xFF16A34A);

  @override
  Color get success => const Color(0xFF16A34A);

  @override
  Color get error => const Color(0xFFDC2626);

  @override
  Color get gold => const Color(0xFFF5A524);

  @override
  Color get star => const Color(0xFFF5A524);

  // ---- Loading ----
  @override
  Color get shimmerBase => const Color(0xFFEFEBE7);

  @override
  Color get shimmerHighlight => const Color(0xFFFAF8F6);
}
