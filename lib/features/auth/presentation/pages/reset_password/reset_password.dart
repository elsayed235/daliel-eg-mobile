part of 'reset_password_imports.dart';

@RoutePage()
class ResetPassword extends StatefulWidget {
  final String userId;
  final String code;

  const ResetPassword({
    super.key,
    required this.userId,
    required this.code,
  });

  @override
  State<StatefulWidget> createState() => _ResetPasswordState();
}

class _ResetPasswordState extends State<ResetPassword> {
  final ResetPasswordController controller = ResetPasswordController();

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: const AuthAppBarWidget(

      ),
      body: ListView(
        padding: const EdgeInsets.symmetric(horizontal: 20, vertical: 10),
        children: [
          AuthHeaderTitleWidget(
            title: Translate.of(context).change_password,
            subTitle: "",
          ),
          ResetPasswordForm(
            controller: controller,
          ),
          ResetPasswordButton(
            controller: controller,
            userId: widget.userId,
            code: widget.code,
          ),
        ],
      ),
    );
  }
}
