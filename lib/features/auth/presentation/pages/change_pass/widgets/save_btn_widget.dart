part of 'change_pass_w_imports.dart';

class SaveBtnWidget extends StatelessWidget {
  final ChangePassController controller ;
  const SaveBtnWidget({super.key, required this.controller});

  @override
  Widget build(BuildContext context) {
    return LoadingButton(
      title: Translate.of(context).change_password,
      onTap: () => controller.changePassword(context),
      color: context.colors.primary,
      textColor: context.colors.white,
      btnKey: controller.btnKey,
      margin: const EdgeInsets.only(top: 40),
      fontSize: 16,
      height: 55,
    );
  }
}
