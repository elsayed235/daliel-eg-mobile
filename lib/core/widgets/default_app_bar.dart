import 'package:auto_route/auto_route.dart';
import 'package:flutter_tdd/core/widgets/app_icon.dart';
import 'package:flutter/material.dart';
import 'package:flutter_tdd/core/localization/translate.dart';
import 'package:flutter_tdd/core/theme/colors/colors_extension.dart';
import 'package:flutter_tdd/core/theme/text/app_text_style.dart';

class DefaultAppBar extends StatelessWidget implements PreferredSizeWidget {
  final String title;
  final double? elevation;
  final bool? havePob;
  final void Function()? onPop;
  final Widget? leading;
  final List<Widget>? actions;
  final bool? centerTitle;
  final double? leadingWidth;

  const DefaultAppBar({
    super.key,
    required this.title,
    this.elevation,
    this.havePob,
    this.onPop,
    this.leading,
    this.actions,
    this.centerTitle,
    this.leadingWidth,
  });

  @override
  Widget build(BuildContext context) {
    return AppBar(
      automaticallyImplyLeading: false,
      backgroundColor: Colors.transparent,
      elevation: elevation ?? 0,
      actions: actions,
      centerTitle: centerTitle ?? true,
      leadingWidth: leadingWidth,
      surfaceTintColor: Colors.transparent,
      title: Text(
        title,
        style: AppTextStyle.s18_w600(color: context.colors.black),
      ),
      leading: Visibility(
        visible: havePob == null,
        child: leading ??
            InkWell(
              onTap: onPop ??
                  () {
                    AutoRouter.of(context).pop();
                  },
              child: Container(
                margin: const EdgeInsets.all(5),
                decoration: BoxDecoration(
                  shape: BoxShape.circle,
                  color: context.colors.cardPrimary,
                ),
                child: AppIcon(
                  color: context.colors.white,
                  AppIcons.back,
                ),
              ),
            ),
      ),
    );
  }

  @override
  Size get preferredSize => const Size.fromHeight(50);
}
