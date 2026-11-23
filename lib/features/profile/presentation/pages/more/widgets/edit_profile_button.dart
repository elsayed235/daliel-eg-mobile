part of './more_w_imports.dart';

class EditProfileButton extends StatelessWidget {
  final MoreController controller;
  const EditProfileButton({super.key, required this.controller});

  @override
  Widget build(BuildContext context) {
    return InkWell(
      onTap: () {
        controller.getMoreItemRoot(context, MoreTabs.editProfile);
      },
      child: Row(
        mainAxisAlignment: MainAxisAlignment.end,
        children: [
          Container(
            alignment: Alignment.center,
            padding: const EdgeInsets.only(
                top: 9, left: 10, right: 10, bottom: 7),
            decoration: BoxDecoration(
              color: context.colors.white,
              borderRadius: BorderRadius.circular(17),
            ),
            child: Row(
              children: [
                SvgPicture.asset(Res.edit),
                const SizedBox(width: 7),
                Text(
                  Translate.of(context).editProfile,
                  style: AppTextStyle.s14_w400(color: context.colors.primary),
                ),
              ],
            ),
          ),
        ],
      ),
    );
  }
}
