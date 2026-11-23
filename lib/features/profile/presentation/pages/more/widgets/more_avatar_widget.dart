part of './more_w_imports.dart';

class MoreAvatar extends StatelessWidget {
  const MoreAvatar({super.key});

  @override
  Widget build(BuildContext context) {
    final colors = context.colors;
    final userImage = context.watch<UserCubit>().state.model?.imgProfile ?? "";
    return Container(
      padding: const EdgeInsets.all(3),
      decoration: BoxDecoration(
        shape: BoxShape.circle,
        gradient: LinearGradient(colors: [colors.primary, colors.secondary]),
      ),
      child: Container(
        padding: const EdgeInsets.all(2),
        decoration: BoxDecoration(shape: BoxShape.circle, color: colors.surface),
        child: userImage.isEmpty
            ? CircleAvatar(
                radius: 32,
                backgroundColor: colors.primarySoft,
                child: Icon(Icons.person_rounded, size: 34, color: colors.primary),
              )
            : CachedImage(
                width: 64,
                height: 64,
                boxShape: BoxShape.circle,
                haveRadius: false,
                fit: BoxFit.cover,
                url: userImage,
              ),
      ),
    );
  }
}
