// ignore_for_file: use_full_hex_values_for_flutter_colors

import 'package:flutter/material.dart';
import 'package:flutter_tdd/core/theme/colors/app_colors.dart';

class AppDarkColors extends AppColors {
  @override
  Color get primary => const Color(0xFF005858);

  @override
  Color get secondary => const Color(0xff30e3a0);

  @override
  Color get white => Colors.black;

  @override
  Color get appBarColor => const Color(0xFFF9656B);

  @override
  Color get black => Colors.white;

  @override
  Color get background => Colors.black;

  @override
  Color get blackOpacity => Colors.white70;

  @override
  Color get greyWhite => Colors.grey.withOpacity(.2);

  @override
  Color get disableGray => Colors.black38;

  @override
  Color get green => Colors.green;

  @override
  Color get lightSecondry => const Color(0xffABC8C8);

  @override
  Color get lightGreen => const Color(0xFFABC8C8);

  @override
  Color get textColor => const Color(0xFF2F3333A6);

  @override
  Color get shadowColor => const Color(0xFF0000001A);

  @override
  Color get gold => const Color(0xffe4aa69);

  @override
  Color get offWhite => const Color(0xffF2F2F0);

  @override
  Color get selectedCard => const Color(0xffF6F9F9);

  @override
  Color get cardPrimary => const Color(0xffABC8C8);

  @override
  Color get lightCyanTurquoise => const Color(0xffD4F1F1);

  @override
  Color get blueGrey => const Color(0xffF6F9F9);

  @override
  Color get slightDeepGray => const Color(0xFFA5A5A5);

  @override
  Color get grey => Colors.grey;

  @override
  Color get grey600 => const Color(0xff475467);

  @override
  Color get borderColor => const Color(0xffEAECF0);
}
