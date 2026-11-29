part of 'forget_password_imports.dart';

/// Step 1 of resetting a password: the phone number.
///
/// Styled like the other auth screens (centered header, labelled field, full
/// width action); it had been left on the old plain layout when the rest of
/// the auth flow was redesigned, so it looked like a different app.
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
    final colors = context.colors;
    return Scaffold(
      backgroundColor: colors.surface,
      appBar: AuthAppBarWidget(onBack: widget.onBack),
      body: GestureDetector(
        onTap: FocusScope.of(context).unfocus,
        child: ListView(
          padding: const EdgeInsets.fromLTRB(24, 8, 24, 140),
          keyboardDismissBehavior: ScrollViewKeyboardDismissBehavior.onDrag,
          children: [
            AuthHeader(
              title: Translate.of(context).reset_pass,
              subtitle: Translate.of(context).reset_pass_subtitle,
            ),
            const SizedBox(height: 36),
            BuildForgetForm(controller: controller),
            BuildForgetPasswordButton(controller: controller),
          ],
        ),
      ),
    );
  }
}
