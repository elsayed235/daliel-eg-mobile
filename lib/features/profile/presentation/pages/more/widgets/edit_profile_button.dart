part of './more_w_imports.dart';

class EditProfileButton extends StatelessWidget {
  final MoreController controller;

  const EditProfileButton({super.key, required this.controller});

  @override
  Widget build(BuildContext context) {
    final colors = context.colors;
    return Material(
      color: colors.primary,
      borderRadius: BorderRadius.circular(100),
      child: InkWell(
        borderRadius: BorderRadius.circular(100),
        onTap: () => controller.getMoreItemRoot(context, MoreTabs.editProfile),
        child: Container(
          constraints: const BoxConstraints(minHeight: 34),
          padding: const EdgeInsets.symmetric(horizontal: 14),
          decoration: BoxDecoration(
            borderRadius: BorderRadius.circular(100),
          ),
          child: Row(
            mainAxisSize: MainAxisSize.min,
            children: [
              const AppIcon(AppIcons.edit, size: 15, color: Colors.white),
              const SizedBox(width: 6),
              Text(
                Translate.of(context).editProfile,
                style: const AppTextStyle.s13_w500(color: Colors.white).copyWith(fontWeight: FontWeight.w600),
              ),
            ],
          ),
        ),
      ),
    );
  }
}
