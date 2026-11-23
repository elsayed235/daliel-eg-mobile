part of 'register_imports.dart';

class Register extends StatefulWidget {
  final ProfileController controller;

  const Register({Key? key, required this.controller}) : super(key: key);

  @override
  _RegisterState createState() => _RegisterState();
}

class _RegisterState extends State<Register> {
  final RegisterController controller = RegisterController();

  @override
  Widget build(BuildContext context) {
    return GestureDetector(
      onTap: () => FocusScope.of(context).unfocus(),
      child: Scaffold(
        backgroundColor: context.colors.background,
        appBar: BuildAppBar(controller: widget.controller),
        body: BuildRegisterForm(
          controller: controller,
          onRegistered: () => widget.controller.introPageBloc.setValue(IntroScreens.login),
          onLogin: () => widget.controller.introPageBloc.setValue(IntroScreens.login),
        ),
      ),
    );
  }
}
