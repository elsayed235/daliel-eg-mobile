import 'package:flutter/material.dart';
import 'package:flutter_tdd/core/theme/colors/app_colors.dart';

/// Daleel light palette – bright orange brand on clean, cool neutrals
/// (white cards on a soft grey canvas, near-black ink, dark accents for the
/// nav bar and selected chips).
///
/// Legacy getter names are kept so all existing screens pick up the new
/// palette automatically; they now map onto the new design tokens.
class AppLightColors extends AppColors {
  // ---- Brand ----
  /// Bright orange. Still passes 3:1 with white for bold button labels.
  @override
  Color get primary => const Color(0xFFF26412);

  @override
  Color get primaryDeep => const Color(0xFFD9520A);

  @override
  Color get primarySoft => const Color(0xFFFFF2EA);

  @override
  Color get primaryLight => const Color(0xFFFFE1CF);

  /// Warm amber used for secondary highlights.
  @override
  Color get secondary => const Color(0xFFFFA62B);

  // ---- Neutrals ----
  @override
  Color get ink => const Color(0xFF111111);

  @override
  Color get surface => Colors.white;

  @override
  Color get white => Colors.white;

  @override
  Color get black => const Color(0xFF111111);

  @override
  Color get background => const Color(0xFFF1F2F4);

  @override
  Color get appBarColor => const Color(0xFFF1F2F4);

  @override
  Color get blackOpacity => const Color(0xFF55565B);

  @override
  Color get textColor => const Color(0xFF6E6F75);

  @override
  Color get grey600 => const Color(0xFF55565B);

  @override
  Color get grey => const Color(0xFFA0A1A7);

  @override
  Color get slightDeepGray => const Color(0xFFA0A1A7);

  @override
  Color get greyWhite => const Color(0xFFEDEDF0);

  @override
  Color get borderColor => const Color(0xFFEAEAED);

  @override
  Color get disableGray => const Color(0xFFD4D5D9);

  @override
  Color get shadowColor => const Color(0x0B111111);

  @override
  Color get offWhite => const Color(0xFFF2F2F4);

  // ---- Tints (legacy names) ----
  @override
  Color get selectedCard => const Color(0xFFF3F3F5);

  @override
  Color get blueGrey => const Color(0xFFF3F3F5);

  @override
  Color get cardPrimary => const Color(0xFFFFE1CF);

  @override
  Color get lightSecondry => const Color(0xFFFFE1CF);

  @override
  Color get lightGreen => const Color(0xFFFFF2EA);

  @override
  Color get lightCyanTurquoise => const Color(0xFFFFF2EA);

  // ---- Semantic ----
  @override
  Color get green => const Color(0xFF16A34A);

  @override
  Color get success => const Color(0xFF16A34A);

  @override
  Color get error => const Color(0xFFDC2626);

  @override
  Color get gold => const Color(0xFFFFA62B);

  @override
  Color get star => const Color(0xFFFFA62B);

  // ---- Loading ----
  // The page background is 0xFFF1F2F4, so the old base (0xFFEDEDF0) was a
  // single step away from it and skeletons were invisible. The base is now
  // clearly darker than the page and the highlight clearly lighter, so the
  // sweep reads on both the background and white cards.
  @override
  Color get shimmerBase => const Color(0xFFFBE7DC);

  @override
  Color get shimmerHighlight => const Color(0xFFFFF7F2);

  // ---- Inverse ----
  @override
  Color get inverseSurface => const Color(0xFF1C1C1F);

  @override
  Color get onInverseSurface => Colors.white;
}
