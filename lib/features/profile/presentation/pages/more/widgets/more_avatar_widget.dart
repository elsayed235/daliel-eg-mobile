part of './more_w_imports.dart';

/// Large avatar with an orange ring and a small edit badge.
class MoreAvatar extends StatelessWidget {
  const MoreAvatar({super.key});

  @override
  Widget build(BuildContext context) {
    final colors = context.colors;
    final userImage = context.watch<UserCubit>().state.model?.imgProfile ?? "";
    return SizedBox(
      width: 82,
      height: 82,
      child: Stack(
        clipBehavior: Clip.none,
        children: [
          Container(
            width: 82,
            height: 82,
            padding: const EdgeInsets.all(3),
            decoration: BoxDecoration(shape: BoxShape.circle, color: colors.primary),
            child: Container(
              padding: const EdgeInsets.all(2),
              decoration: BoxDecoration(shape: BoxShape.circle, color: colors.surface),
              child: ClipOval(
                child: userImage.isEmpty
                    ? ColoredBox(
                        color: colors.primarySoft,
                        child: Center(child: AppIcon(AppIcons.person, size: 36, color: colors.primary)),
                      )
                    : CachedImage(
                        width: 72,
                        height: 72,
                        boxShape: BoxShape.circle,
                        haveRadius: false,
                        fit: BoxFit.cover,
                        url: userImage,
                      ),
              ),
            ),
          ),
          PositionedDirectional(
            bottom: 0,
            end: 0,
            child: Container(
              width: 26,
              height: 26,
              decoration: BoxDecoration(
                color: colors.surface,
                shape: BoxShape.circle,
                border: Border.all(color: colors.surface, width: 2),
                boxShadow: [BoxShadow(color: colors.shadowColor, blurRadius: 6, offset: const Offset(0, 2))],
              ),
              alignment: Alignment.center,
              child: AppIcon(AppIcons.edit, size: 13, color: colors.ink),
            ),
          ),
        ],
      ),
    );
  }
}
