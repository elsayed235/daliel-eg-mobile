part of 'login_widgets_imports.dart';

class BuildLoginSocialMedia extends StatelessWidget {
  final LoginController controller;

  const BuildLoginSocialMedia({Key? key, required this.controller})
      : super(key: key);

  @override
  Widget build(BuildContext context) {
    return Padding(
      padding: const EdgeInsets.symmetric(vertical: 20),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Text(
            Translate.of(context).useOneOfTheFollowing,
            style: AppTextStyle.s16_w700(
              color: context.colors.blackOpacity,
            ),
          ),
          const SizedBox(height: 15),
           BuildSocialItem(
              icon: Res.facebook, title: Translate.of(context).continueWith),
          const BuildSocialItem(icon: Res.apple, title: "Continue with Apple"),
        ],
      ),
    );
  }
}
