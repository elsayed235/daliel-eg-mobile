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
      backgroundColor: colors.surface,
      appBar: AppBar(
        backgroundColor: colors.surface,
        leading: IconButton(
          tooltip: Translate.of(context).back,
          icon: const AppIcon(AppIcons.back),
          onPressed: () => widget.controller.introPageBloc.setValue(IntroScreens.intro),
        ),
      ),
      body: GestureDetector(
        onTap: FocusScope.of(context).unfocus,
        child: ListView(
          padding: const EdgeInsets.fromLTRB(24, 24, 24, 140),
          keyboardDismissBehavior: ScrollViewKeyboardDismissBehavior.onDrag,
          children: [
            AuthHeader(
              title: Translate.of(context).visLogin,
              subtitle: Translate.of(context).login_subtitle,
            ),
            const SizedBox(height: 36),
            BuildLoginForm(loginController: controller),
            BuildForgetPasswordView(controller: widget.controller),
            BuildLoginButton(controller: controller),
            const SizedBox(height: 28),
            const SocialSignInSection(),
            const SizedBox(height: 20),
            AuthFooterLink(
              text: Translate.of(context).dontHaveAcc,
              link: Translate.of(context).createAccount,
              onTap: () => widget.controller.introPageBloc.setValue(IntroScreens.register),
            ),
          ],
        ),
      ),
    );
  }
}
