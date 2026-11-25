part of 'register_widgets_imports.dart';

class BuildAppBar extends StatelessWidget implements PreferredSizeWidget {
  final ProfileController controller;

  const BuildAppBar({super.key, required this.controller});

  @override
  Widget build(BuildContext context) {
    return AppBar(
      backgroundColor: context.colors.surface,
      surfaceTintColor: Colors.transparent,
      scrolledUnderElevation: 0,
      leading: IconButton(
        tooltip: Translate.of(context).back,
        icon: const AppIcon(AppIcons.back),
        onPressed: () => controller.introPageBloc.setValue(IntroScreens.intro),
      ),
    );
  }

  @override
  Size get preferredSize => const Size.fromHeight(kToolbarHeight);
}
