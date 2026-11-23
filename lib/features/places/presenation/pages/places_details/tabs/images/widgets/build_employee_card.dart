part of 'images_w_imports.dart';

class BuildEmployeeCard extends StatelessWidget {
  const BuildEmployeeCard({Key? key}) : super(key: key);

  @override
  Widget build(BuildContext context) {
    Size screen = MediaQuery.of(context).size;
    return Container(
      decoration: const BoxDecoration(
        border: Border.symmetric(horizontal: BorderSide(color: Colors.grey)),
      ),
      padding: const EdgeInsets.symmetric(horizontal: 10),
      height: 170,
      width: screen.width,
      child: const Column(
        children: [
          BuildEmployeeData(),
          BuildEmployeeHint()
        ],
      ),
    );
  }
}
