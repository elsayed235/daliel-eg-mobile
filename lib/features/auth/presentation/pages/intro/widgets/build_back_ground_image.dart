part of 'intro_w_imports.dart';

/// Plain, calm canvas behind the intro (the old warm gradient + ambient orbs
/// were removed in the redesign).
class BuildBackGroundImage extends StatelessWidget {
  const BuildBackGroundImage({Key? key}) : super(key: key);

  @override
  Widget build(BuildContext context) {
    return Positioned.fill(child: ColoredBox(color: context.colors.background));
  }
}
