part of 'login_imports.dart';

@RoutePage(name: "LoginRoute")
class Login extends StatefulWidget {
  final ProfileController controller;

  const Login({Key? key, required this.controller}) : super(key: key);

  @override
  _LoginState createState() => _LoginState();
}

class _LoginState extends State<Login> {
  final LoginController controller = LoginController();

  @override
  Widget build(BuildContext context) {
    final colors = context.colors;
    return Scaffold(
      backgroundColor: colors.background,
      appBar: AppBar(
        leading: IconButton(
          tooltip: Translate.of(context).back,
          icon: const Icon(Icons.arrow_back_rounded),
          onPressed: () => widget.controller.introPageBloc.setValue(IntroScreens.intro),
        ),
      ),
      body: GestureDetector(
        onTap: FocusScope.of(context).unfocus,
        child: ListView(
          padding: const EdgeInsets.fromLTRB(24, 8, 24, 140),
          keyboardDismissBehavior: ScrollViewKeyboardDismissBehavior.onDrag,
          children: [
            AuthHeader(
              title: Translate.of(context).welcome_back,
              subtitle: Translate.of(context).login_subtitle,
            ),
            const SizedBox(height: 28),
            BuildLoginForm(loginController: controller),
            BuildForgetPasswordView(controller: widget.controller),
            BuildLoginButton(controller: controller),
            const SizedBox(height: 16),
            Center(
              child: TextButton(
                onPressed: () => widget.controller.introPageBloc.setValue(IntroScreens.register),
                style: TextButton.styleFrom(backgroundColor: Colors.transparent, minimumSize: const Size(44, 44)),
                child: Text.rich(
                  TextSpan(
                    text: '${Translate.of(context).dontHaveAcc} ',
                    style: AppTextStyle.s14_w400(color: colors.textColor),
                    children: [
                      TextSpan(
                        text: Translate.of(context).createAccount,
                        style: AppTextStyle.s14_w700(color: colors.primaryDeep),
                      ),
                    ],
                  ),
                ),
              ),
            ),
          ],
        ),
      ),
    );
  }
}
