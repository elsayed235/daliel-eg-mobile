part of 'add_place_w_imports.dart';
class AddPLaceAppBar extends StatelessWidget implements PreferredSizeWidget {
  const AddPLaceAppBar({super.key});

  @override
  Widget build(BuildContext context) {
    return AppBar(
      automaticallyImplyLeading: false,
      backgroundColor: Colors.transparent,
      elevation: 0,
      title: Text(
        Translate.of(context).addNewPlace,
        style: AppTextStyle.s18_w600(color: context.colors.black),
      ),
      leading: InkWell(
        onTap: (){
          AutoRouter.of(context).pop();
        },
        child: Container(
          margin: const EdgeInsets.all(5),
          decoration: BoxDecoration(
            shape: BoxShape.circle,
            color: context.colors.cardPrimary,
          ),
          child:  AppIcon(
            color: context.colors.white,
            AppIcons.back,
          ),
        ),
      ),
    );
  }

  @override
  Size get preferredSize => const Size.fromHeight(50);
}
