import 'package:auto_route/auto_route.dart';
import 'package:flutter_tdd/core/widgets/app_icon.dart';
import 'package:flutter/material.dart';
import 'package:flutter_tdd/core/theme/colors/colors_extension.dart';
import 'package:flutter_tdd/core/theme/text/app_text_style.dart';
import 'package:flutter_tdd/features/places/presenation/widgets/build_app_bar_icon.dart';

class JobPageAppBarWidget extends StatelessWidget
    implements PreferredSizeWidget {
  final String title;

  const JobPageAppBarWidget({
    super.key,
    required this.title,
  });

  @override
  Widget build(BuildContext context) {
    return AppBar(
      centerTitle: true,
      title: Text(
        title,
        style: AppTextStyle.s18_w700(color: context.colors.black),
      ),
      backgroundColor: Colors.transparent,
      elevation: 0,
      leading: BuildAppBarIcon(
        onTab: () => AutoRouter.of(context).pop(),
        icon: AppIcon(
          AppIcons.back,
          color: context.colors.white,
        ),
      ),
    );
  }

  @override
  Size get preferredSize => const Size.fromHeight(53);
}
