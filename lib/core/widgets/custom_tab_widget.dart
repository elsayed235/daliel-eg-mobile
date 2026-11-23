import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:flutter_tdd/core/theme/colors/colors_extension.dart';
import 'package:flutter_tdd/core/theme/text/app_text_style.dart';

class CustomTabWidget extends StatelessWidget {
  final bool selected;
  final String title;
  final int index;

  final void Function() onTap;

  const CustomTabWidget(
      {super.key,
      required this.selected,
      required this.title,
      required this.index,
      required this.onTap});

  @override
  Widget build(BuildContext context) {
    return GestureDetector(
      onTap: onTap,
      child: Container(
        alignment: Alignment.center,
        height: 35.h,
        width: 150.w,
        decoration: BoxDecoration(
          color: selected
              ? context.colors.primary
              : context.colors.white,
          borderRadius: BorderRadius.circular(25),
        ),
        child: Text(
          title,
          style: AppTextStyle.s14_w500(
            color:
                selected ? context.colors.white : context.colors.blackOpacity,
          ),
        ),
      ),
    );
  }
}
