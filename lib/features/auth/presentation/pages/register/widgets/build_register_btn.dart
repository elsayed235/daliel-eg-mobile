part of 'register_widgets_imports.dart';

class BuildRegisterBtn extends StatelessWidget {
  final RegisterController controller;
  final VoidCallback? onRegistered;

  const BuildRegisterBtn({super.key, required this.controller, this.onRegistered});

  @override
  Widget build(BuildContext context) {
    return LoadingButton(
      title: Translate.of(context).createAccount,
      btnKey: controller.btnKey,
      height: 54,
      margin: const EdgeInsets.only(top: 12),
      onTap: () => controller.register(context, onSuccess: onRegistered),
    );
  }
}
