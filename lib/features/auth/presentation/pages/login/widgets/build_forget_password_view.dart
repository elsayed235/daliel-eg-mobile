part of 'login_widgets_imports.dart';

class BuildForgetPasswordView extends StatelessWidget {
  final ProfileController controller;

  const BuildForgetPasswordView({super.key, required this.controller});

  @override
  Widget build(BuildContext context) {
    final colors = context.colors;
    return Align(
      alignment: AlignmentDirectional.centerEnd,
      child: TextButton(
        onPressed: () => controller.introPageBloc.setValue(IntroScreens.forget),
        style: TextButton.styleFrom(
          backgroundColor: Colors.transparent,
          foregroundColor: colors.primaryDeep,
          minimumSize: const Size(44, 44),
        ),
        child: Text(
          Translate.of(context).forgetPass,
          style: AppTextStyle.s12_w500(color: colors.primary).copyWith(
            fontWeight: FontWeight.w600,
            decoration: TextDecoration.underline,
            decorationColor: colors.primary,
          ),
        ),
      ),
    );
  }
}
