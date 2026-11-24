part of './more_w_imports.dart';

/// Round avatar: the user's photo, or their first letter on soft orange.
class MoreAvatar extends StatelessWidget {
  final String name;

  const MoreAvatar({super.key, this.name = ''});

  @override
  Widget build(BuildContext context) {
    final colors = context.colors;
    final userImage = context.watch<UserCubit>().state.model?.imgProfile ?? "";
    final letter = name.isEmpty ? '' : name.characters.first.toUpperCase();
    return SizedBox(
      width: 60,
      height: 60,
      child: ClipOval(
        child: userImage.isNotEmpty
            ? CachedImage(
                width: 60,
                height: 60,
                boxShape: BoxShape.circle,
                haveRadius: false,
                fit: BoxFit.cover,
                url: userImage,
                bgColor: colors.primarySoft,
                placeHolder: _Letter(letter: letter),
              )
            : ColoredBox(color: colors.primarySoft, child: _Letter(letter: letter)),
      ),
    );
  }
}

class _Letter extends StatelessWidget {
  final String letter;

  const _Letter({required this.letter});

  @override
  Widget build(BuildContext context) {
    final colors = context.colors;
    return Center(
      child: letter.isEmpty
          ? AppIcon(AppIcons.person, size: 28, color: colors.primary)
          : Text(letter, style: AppTextStyle.s24_w700(color: colors.primaryDeep)),
    );
  }
}
