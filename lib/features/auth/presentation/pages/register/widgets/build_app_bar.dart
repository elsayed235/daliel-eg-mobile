part of 'register_widgets_imports.dart';

class BuildAppBar extends StatelessWidget implements PreferredSizeWidget {
  final ProfileController controller ;
  const BuildAppBar({super.key, required this.controller});

  @override
  Widget build(BuildContext context) {
    return AppBar(
      automaticallyImplyLeading: false,
      backgroundColor: Colors.transparent,
      elevation: 0,
      title: Text(
         Translate.of(context).createAccount,
        style: AppTextStyle.s18_w600(color: context.colors.black),
      ),
      leading: InkWell(
        onTap: (){
          controller.introPageBloc.setValue(IntroScreens.intro);
        },
        child: Container(
          margin: const EdgeInsets.all(5),
          decoration: BoxDecoration(
            shape: BoxShape.circle,
            color: context.colors.cardPrimary,
          ),
          child:  Icon(
            color: context.colors.white,
            Icons.arrow_back,
          ),
        ),
      ),
    );
  }

  @override
  Size get preferredSize => const Size.fromHeight(50);
}
