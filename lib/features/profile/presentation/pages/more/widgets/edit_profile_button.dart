part of './more_w_imports.dart';

class EditProfileButton extends StatelessWidget {
  final MoreController controller;

  const EditProfileButton({super.key, required this.controller});

  @override
  Widget build(BuildContext context) {
    final colors = context.colors;
    return Material(
      color: colors.surface,
      borderRadius: BorderRadius.circular(100),
      child: InkWell(
        borderRadius: BorderRadius.circular(100),
        onTap: () => controller.getMoreItemRoot(context, MoreTabs.editProfile),
        child: Container(
          constraints: const BoxConstraints(minHeight: 36),
          padding: const EdgeInsets.symmetric(horizontal: 12),
          decoration: BoxDecoration(
            borderRadius: BorderRadius.circular(100),
            border: Border.all(color: colors.primaryLight),
          ),
          child: Row(
            mainAxisSize: MainAxisSize.min,
            children: [
              Icon(Icons.edit_rounded, size: 16, color: colors.primaryDeep),
              const SizedBox(width: 6),
              Text(
                Translate.of(context).editProfile,
                style: AppTextStyle.s13_w500(color: colors.primaryDeep).copyWith(fontWeight: FontWeight.w600),
              ),
            ],
          ),
        ),
      ),
    );
  }
}
