import 'package:auto_route/auto_route.dart';
import 'package:flutter_tdd/core/widgets/app_icon.dart';
import 'package:flutter/material.dart';
import 'package:flutter_tdd/core/theme/colors/colors_extension.dart';
import 'package:flutter_tdd/core/theme/text/app_text_style.dart';

class AuthAppBarWidget extends StatelessWidget implements PreferredSizeWidget {
  final String? title;
  final Function()? onBack;
  final bool showBack;
  const AuthAppBarWidget({super.key, this.title, this.onBack, this.showBack = true});

  @override
  Widget build(BuildContext context) {
    return AppBar(
      elevation: 0,
      centerTitle: false,
      title:title!=null? Text(title??"",style: AppTextStyle.s20_w500(color: context.colors.black),):null,
      backgroundColor: Colors.transparent,
      leading: Offstage(
        offstage: !showBack,
        // Small round outlined back button (auth design).
        child: Center(
          child: Material(
            color: context.colors.surface,
            shape: CircleBorder(side: BorderSide(color: context.colors.borderColor)),
            child: InkWell(
              customBorder: const CircleBorder(),
              onTap: onBack ?? AutoRouter.of(context).pop,
              child: SizedBox(
                width: 38,
                height: 38,
                child: AppIcon(AppIcons.back, size: 18, color: context.colors.ink),
              ),
            ),
          ),
        ),
      ),
    );
  }

  @override
  Size get preferredSize => const Size.fromHeight(65);
}
