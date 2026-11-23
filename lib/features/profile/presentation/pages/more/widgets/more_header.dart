part of './more_w_imports.dart';
class MoreHeader extends StatelessWidget {
  final MoreController controller;
  const MoreHeader({super.key, required this.controller});

  @override
  Widget build(BuildContext context) {
    return Container(
      width: MediaQuery.of(context).size.width,
      height: 158,
      alignment: Alignment.topLeft,
      padding: const EdgeInsets.only(top: 30, bottom: 9, right: 18, left: 54),
      decoration: const BoxDecoration(
        gradient: LinearGradient(
          colors: [Color(0xfff9ffff), Color(0xffd4f1f1)],
          stops: [0.25, 0.75],
          begin: Alignment.centerLeft,
          end: Alignment.centerRight,
        ),
      ),
      child:  Column(
        children: [
          const MoreAvatar(),
          EditProfileButton(controller: controller,),
        ],
      ),
    );
  }
}
