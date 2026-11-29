import 'package:flutter/material.dart';
import 'package:flutter_tdd/core/theme/colors/app_colors.dart';

/// Dark palette, mirroring the light design: near-black canvas, dark grey
/// cards, light text, the same bright orange brand.
///
/// Many screens use `colors.white` as "surface" and `colors.black` as
/// "text", so those are intentionally inverted here.
class AppDarkColors extends AppColors {
  // ---- Brand ----
  @override
  Color get primary => const Color(0xFFF47A2E);

  @override
  Color get primaryDeep => const Color(0xFFFF9A57);

  @override
  Color get primarySoft => const Color(0xFF33200F);

  @override
  Color get primaryLight => const Color(0xFF4A2B14);

  @override
  Color get secondary => const Color(0xFFFFB547);

  // ---- Neutrals ----
  @override
  Color get ink => const Color(0xFFF4F4F5);

  @override
  Color get surface => const Color(0xFF1C1C1F);

  @override
  Color get white => const Color(0xFF1C1C1F);

  @override
  Color get black => const Color(0xFFF4F4F5);

  @override
  Color get background => const Color(0xFF111113);

  @override
  Color get appBarColor => const Color(0xFF111113);

  @override
  Color get blackOpacity => const Color(0xFFD4D4D8);

  @override
  Color get textColor => const Color(0xFFA1A1AA);

  @override
  Color get grey600 => const Color(0xFFD4D4D8);

  @override
  Color get grey => const Color(0xFF71717A);

  @override
  Color get slightDeepGray => const Color(0xFF71717A);

  @override
  Color get greyWhite => const Color(0xFF2A2A2E);

  @override
  Color get borderColor => const Color(0xFF2A2A2E);

  @override
  Color get disableGray => const Color(0xFF3F3F46);

  @override
  Color get shadowColor => const Color(0x66000000);

  @override
  Color get offWhite => const Color(0xFF232326);

  // ---- Tints (legacy names) ----
  @override
  Color get selectedCard => const Color(0xFF232326);

  @override
  Color get blueGrey => const Color(0xFF232326);

  @override
  Color get cardPrimary => const Color(0xFF4A2B14);

  @override
  Color get lightSecondry => const Color(0xFF4A2B14);

  @override
  Color get lightGreen => const Color(0xFF33200F);

  @override
  Color get lightCyanTurquoise => const Color(0xFF33200F);

  // ---- Semantic ----
  @override
  Color get green => const Color(0xFF22C55E);

  @override
  Color get success => const Color(0xFF22C55E);

  @override
  Color get error => const Color(0xFFF87171);

  @override
  Color get gold => const Color(0xFFFFB547);

  @override
  Color get star => const Color(0xFFFFB547);

  // ---- Loading ----
  @override
  Color get shimmerBase => const Color(0xFF2B211B);

  @override
  Color get shimmerHighlight => const Color(0xFF3C2C22);

  // ---- Inverse (selected chips, dark accents → light in dark mode) ----
  @override
  Color get inverseSurface => const Color(0xFFF4F4F5);

  @override
  Color get onInverseSurface => const Color(0xFF111113);
}
