import 'package:flutter/material.dart';
import 'package:flutter_tdd/core/constants/CustomButtonAnimation.dart';
import 'package:flutter_tdd/core/theme/colors/colors_extension.dart';
import 'package:flutter_tdd/core/theme/text/app_text_style.dart';
import 'package:flutter_tdd/core/theme/themes/app_theme.dart';

class LoadingButton extends StatelessWidget {
  final GlobalKey<CustomButtonState> btnKey;
  final String title;
  final Function() onTap;
  final Color? textColor;
  final Color? color;
  final Color? borderColor;
  final double? borderRadius;
  final EdgeInsets? margin;
  final double? width;
  final double? height;
  final double? fontSize;
  final String? fontFamily;
  final FontWeight? fontWeight;
  final TextStyle? titleTextStyle;
  final Widget? child;

  const LoadingButton({
    super.key,
    required this.title,
    required this.onTap,
    this.color,
    this.textColor,
    this.borderRadius,
    this.margin,
    this.borderColor,
    this.fontFamily,
    this.fontSize,
    this.width,
    this.height,
    this.fontWeight,
    required this.btnKey,
    this.titleTextStyle,
    this.child,
  });

  @override
  Widget build(BuildContext context) {
    Color border = color ?? context.colors.primary;
    return Container(
      margin: margin ?? const EdgeInsets.symmetric(horizontal: 10, vertical: 10),
      child: Column(
        children: [
          CustomButtonAnimation(
            key: btnKey,
            onTap: onTap,
            width: width ?? MediaQuery.of(context).size.width,
            minWidth: height ?? AppRadius.buttonHeight,
            height: height ?? AppRadius.buttonHeight,
            color: color ?? context.colors.primary,
            borderRadius: borderRadius ?? AppRadius.pill,
            borderSide: BorderSide(color: borderColor ?? border, width: 1),
            loader: SizedBox(
              width: 22,
              height: 22,
              child: CircularProgressIndicator(
                strokeWidth: 2.4,
                strokeCap: StrokeCap.round,
                color: textColor ?? Colors.white,
              ),
            ),
            child: child ??
                Text(
                  title,
                  style: titleTextStyle ??
                      AppTextStyle.s15_w500(color: textColor ?? Colors.white).copyWith(
                        fontFamily: fontFamily,
                        fontWeight: fontWeight ?? FontWeight.w600,
                        fontSize: fontSize,
                      ),
                ),
          ),
        ],
      ),
    );
  }
}
