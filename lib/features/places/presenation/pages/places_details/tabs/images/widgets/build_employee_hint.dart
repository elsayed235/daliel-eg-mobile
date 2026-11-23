part of 'images_w_imports.dart';
class BuildEmployeeHint extends StatelessWidget {
  const BuildEmployeeHint({super.key});

  @override
  Widget build(BuildContext context) {
    return  Expanded(
      child: Text(
        "Lorem ipsum dolor sit amet, consectetur adipiscing elit, sed do eiusmod tempor incididunt ut labore et dolore magna aliqua. Ut enim ad minim veniam, quis nostrud exercitation ullamco laboris commodo consequat.",
        style: AppTextStyle.s12_w400(color: context.colors.blackOpacity),
      ),
    );
  }
}
