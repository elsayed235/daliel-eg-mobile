import 'package:flutter/material.dart';
import 'package:flutter_tdd/core/theme/colors/app_colors.dart';
import 'package:flutter_tdd/core/theme/text/app_text_style.dart';



class CustomInputDecoration extends InputDecoration {
  final String lang;
  final String? labelTxt;
  final String? hintTxt;
  final Widget? prefIcon;
  final Widget? sufIcon;
  final Color? enableColor;
  final Color? focsColor;
  final Color? hintColor;
  final Color? customFillColor;
  final BorderRadius? borderRadius;
  final EdgeInsets? padding;

  const CustomInputDecoration(
      {required this.lang,
      String? hint,
      this.labelTxt,
      this.prefIcon,
      this.sufIcon,
      this.hintColor,
      this.customFillColor,
      this.enableColor,
      this.focsColor,
      this.borderRadius,
      this.padding})
      : hintTxt = hint,
        super();

  @override
  InputBorder get enabledBorder => OutlineInputBorder(
        borderSide:
            BorderSide(color: enableColor ?? AppColors.noContextInstance.borderColor, width: 0.6),
        borderRadius: borderRadius ?? BorderRadius.circular(14),
      );

  @override
  InputBorder get focusedBorder => OutlineInputBorder(
      borderRadius: borderRadius ?? BorderRadius.circular(14),
      borderSide: BorderSide(color: focsColor ?? AppColors.noContextInstance.primary, width: 1.2));

  @override
  InputBorder get errorBorder => OutlineInputBorder(
      borderSide: BorderSide(color: AppColors.noContextInstance.error, width: 1),
      borderRadius: borderRadius ?? BorderRadius.circular(14));

  @override
  InputBorder get focusedErrorBorder => OutlineInputBorder(
      borderRadius: borderRadius ?? BorderRadius.circular(14),
      borderSide: BorderSide(color: AppColors.noContextInstance.error, width: 1.4));

  @override
  TextStyle get errorStyle => const AppTextStyle.s12_w400(color: AppColors.snackBarRedError);

  @override
  String? get hintText => hintTxt;

  @override
  Widget? get label => labelTxt==null?super.label:Text(labelTxt??"",style: labelStyle,);

  @override
  TextStyle get labelStyle => AppTextStyle.s16_w400(color: AppColors.noContextInstance.blackOpacity);

  @override
  TextStyle? get hintStyle => AppTextStyle.s14_w400(color: AppColors.noContextInstance.grey);

  @override
  EdgeInsetsGeometry get contentPadding =>
      padding ?? const EdgeInsets.symmetric(horizontal: 14, vertical: 12);

  // Keeps single-line fields at ~48px (they were ~64px).
  @override
  bool get isDense => true;

  @override
  bool get filled => true;

  @override
  Color get fillColor => customFillColor ?? AppColors.noContextInstance.surface;

  @override
  bool get alignLabelWithHint => true;

  @override
  Widget? get suffixIcon => sufIcon;

  @override
  Widget? get prefixIcon => prefIcon;

  @override
  Color? get focusColor => focsColor;
}
