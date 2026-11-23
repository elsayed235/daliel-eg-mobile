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
    return Scaffold(
      appBar: AppBar(
        backgroundColor: Colors.transparent,
        leading: IconButton(
          icon: Icon(
            Icons.arrow_back_ios_sharp,
            color: context.colors.primary,
            size: 20,
          ),
          onPressed: () {
            widget.controller.introPageBloc.setValue(IntroScreens.intro);
          },
        ),
      ),
      body: GestureDetector(
        onTap: FocusScope.of(context).unfocus,
        child: ListView(
          padding: const EdgeInsets.symmetric(horizontal: 15, vertical: 20),
          children: [
            Gaps.vGap32,
            Image.asset(
              Res.logo,
              height: 100,
            ),
            const SizedBox(height: 20),
            BuildLoginForm(loginController: controller),
            BuildLoginButton(controller: controller),
            BuildForgetPasswordView(
              controller: widget.controller,
            ),
          ],
        ),
      ),
    );
  }
}
