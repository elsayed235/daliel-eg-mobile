part of 'change_pass_w_imports.dart';

class AppBarWidget extends StatelessWidget implements PreferredSizeWidget {
  const AppBarWidget({super.key});

  @override
  Widget build(BuildContext context) {
    return AppBar(
      centerTitle: false,
      title: Text(
        Translate.of(context).change_password,
        style: AppTextStyle.s14_w600(color: context.colors.black),
      ),
      backgroundColor: Colors.transparent,
      elevation: 0,
      leading: BuildAppBarIcon(
        onTab: () {
          AutoRouter.of(context).pop();
        },
        icon: AppIcon(
          AppIcons.back,
          color: context.colors.white,
        ),
      ),
    );
  }

  @override
  Size get preferredSize => const Size.fromHeight(50);
}
