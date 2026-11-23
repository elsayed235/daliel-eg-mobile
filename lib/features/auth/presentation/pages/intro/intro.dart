part of 'intro_imports.dart';

class Intro extends StatefulWidget {
  final ProfileController controller;
  const Intro({super.key, required this.controller});

  @override
  State<Intro> createState() => _IntroState();
}

class _IntroState extends State<Intro> {

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: context.colors.white,
      body: Stack(
        children:  [
         const BuildBackGroundImage(),
          BuildSocialLoginBody(controller: widget.controller,)
        ],
      ),
    );
  }
}
