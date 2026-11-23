part of 'login_widgets_imports.dart';

class BuildForgetPasswordView extends StatelessWidget {
  final ProfileController controller ;
  const BuildForgetPasswordView({super.key, required this.controller});

  @override
  Widget build(BuildContext context) {
    return InkWell(
      onTap: (){
        controller.introPageBloc.setValue(IntroScreens.forget);
      },
      child: Container(
        alignment: Alignment.center,
        padding: const  EdgeInsets.symmetric(vertical: 25),
        child: Text(
           Translate.of(context).forgetPass,
          style: AppTextStyle.s14_w500(color: context.colors.primary),
        ),
      ),
    );
  }
}
