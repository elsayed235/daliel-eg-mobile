part of 'intro_w_imports.dart';

class BuildLogo extends StatelessWidget {
  const BuildLogo({super.key});

  @override
  Widget build(BuildContext context) {
    return Container(
      margin: const EdgeInsets.only(top: 70,bottom: 20),
      child: Image.asset(
        Res.logo,
        height: 150,
        width: 150,
      ),
    );
  }
}
