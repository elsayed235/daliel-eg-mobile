part of 'intro_w_imports.dart';

class BuildSocialLoginBody extends StatelessWidget {
  final ProfileController controller ;
  const BuildSocialLoginBody({super.key, required this.controller});

  @override
  Widget build(BuildContext context) {
    return Column(
      children:  [
        const BuildLogo(),
        const BuildAppDiscription(),
        BuildSupport(controller: controller,),
        Gaps.vGap32,
        BuildButtonsList(
          // loginWithAppleTab: () => controller.signInWithApple(),
          // loginWithGoogleTab: () => controller.signInWithGoogle(),
          loginWithPhoneTab: (){
          controller.onLoginWithEmail(context, controller);
        },
          onRegisterTab:(){
            controller.onRegisterTab(context, controller);
          }
        )
      ],
    );
  }
}
