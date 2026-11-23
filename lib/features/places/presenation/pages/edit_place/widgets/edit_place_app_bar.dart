part of 'edit_place_w_imports.dart';
class EditPlaceAppBar extends StatelessWidget implements PreferredSizeWidget {
  const EditPlaceAppBar({super.key});

  @override
  Widget build(BuildContext context) {
   return AppBar(
      automaticallyImplyLeading: false,
      backgroundColor: Colors.transparent,
      elevation: 0,
      title: Text(
        Translate.of(context).editPlace,
        style: AppTextStyle.s18_w600(color: context.colors.black),
      ),
      leading: InkWell(
        onTap: (){
          AutoRouter.of(context).pop(true);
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
