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
    final colors = context.colors;
    return Scaffold(
      backgroundColor: colors.background,
      body: Stack(
        children: [
          const BuildBackGroundImage(),
          SafeArea(child: BuildSocialLoginBody(controller: widget.controller)),
        ],
      ),
    );
  }
}
