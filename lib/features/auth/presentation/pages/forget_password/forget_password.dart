part of 'forget_password_imports.dart';

@RoutePage()
class ForgetPassword extends StatefulWidget {
  final VoidCallback? onBack;

  const ForgetPassword({super.key, this.onBack});

  @override
  State<StatefulWidget> createState() => _ForgetPasswordState();
}

class _ForgetPasswordState extends State<ForgetPassword> {
  final ForgetPasswordController controller = ForgetPasswordController();

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AuthAppBarWidget(
        title: Translate.of(context).reset_pass,
        onBack: widget.onBack,
      ),
      body: ListView(
        padding: const EdgeInsets.symmetric(
          horizontal: 20,
          vertical: 10,
        ),
        children: [
          BuildForgetForm(
            controller: controller,
          ),
          BuildForgetPasswordButton(
            controller: controller,
          ),
        ],
      ),
    );
  }
}
