part of 'register_widgets_imports.dart';

class BuildAppBar extends StatelessWidget implements PreferredSizeWidget {
  final ProfileController controller;

  const BuildAppBar({super.key, required this.controller});

  @override
  Widget build(BuildContext context) {
    return AppBar(
      leading: IconButton(
        tooltip: Translate.of(context).back,
        icon: const Icon(Icons.arrow_back_rounded),
        onPressed: () => controller.introPageBloc.setValue(IntroScreens.intro),
      ),
    );
  }

  @override
  Size get preferredSize => const Size.fromHeight(kToolbarHeight);
}
