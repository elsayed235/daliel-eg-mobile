part of 'intro_w_imports.dart';
class BuildBackGroundImage extends StatelessWidget {
  const BuildBackGroundImage({Key? key}) : super(key: key);

  @override
  Widget build(BuildContext context) {
    Size screen = MediaQuery.of(context).size;
    return Image.asset(
      Res.loginBackGround,
      width: screen.width,
      height: screen.height,
      fit: BoxFit.fill,
    );
  }
}
