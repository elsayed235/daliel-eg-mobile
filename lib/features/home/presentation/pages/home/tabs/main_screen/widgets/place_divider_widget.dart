part of 'main_screen_w_imports.dart';
class PLaceDividerWidget extends StatelessWidget {
  const PLaceDividerWidget({super.key});

  @override
  Widget build(BuildContext context) {
    var screen = MediaQuery.of(context).size;
    return Container(
      margin: const EdgeInsets.symmetric(vertical: 7).r,
      width: screen.width- 20,
      height: 2,
      decoration:  BoxDecoration(
          color: Colors.grey.withOpacity(.1),
          borderRadius: BorderRadius.circular(10)
      ),
    );
  }
}
