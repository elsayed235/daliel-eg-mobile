part of './more_w_imports.dart';

class MoreAvatar extends StatelessWidget {
  const MoreAvatar({super.key});

  @override
  Widget build(BuildContext context) {
    String userImage = context.watch<UserCubit>().state.model?.imgProfile??"" ;
    return Row(
      mainAxisAlignment: MainAxisAlignment.start,
      children: [
        Visibility(
          visible: userImage != "",
          replacement: Container(
            alignment: Alignment.bottomRight,
            width: 72,
            height: 72,
            decoration: const BoxDecoration(
              shape: BoxShape.circle,
              image: DecorationImage(
                fit: BoxFit.cover,
                image: AssetImage(
                  Res.icon,
                ),
              ),
            ),
          ),
          child: CachedImage(
            width: 100,
            height: 80,
            boxShape: BoxShape.circle,
            haveRadius: false,
            fit: BoxFit.cover,
            url: context.watch<UserCubit>().state.model?.imgProfile??"",
          ),
        ),
        const SizedBox(width: 15),
        const MoreGreeting(),
      ],
    );
  }
}
