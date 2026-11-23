part of'reset_password_widgets_imports.dart';

class ResetPasswordButton extends StatelessWidget {
  final ResetPasswordController controller;
  final String userId;
  final String code;
  const ResetPasswordButton({Key? key,required this.controller, required this.userId, required this.code}) : super(key: key);

  @override
  Widget build(BuildContext context) {
    return LoadingButton(
        title: Translate.of(context).setPassword,
        onTap: () => controller.resetPassword(context,  code, userId),
        color: context.colors.primary,
        textColor: context.colors.white,
        btnKey: controller.btnKey,
        margin: const EdgeInsets.only(top: 40),
        fontSize: 16,
        height: 55
    );
  }
}
