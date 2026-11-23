part of 'reviews_w_imports.dart';

class SocialItemWidget extends StatelessWidget {
  final bool visible;

  final VoidCallback onTap;
  final String image;

  final bool isSvg;

  const SocialItemWidget(
      {super.key,
      required this.visible,
      required this.onTap,
      required this.image,
      required this.isSvg});

  @override
  Widget build(BuildContext context) {
    return Visibility(
      visible: visible,
      child: GestureDetector(
        onTap: () => onTap.call(),
        child: Container(
          margin: const EdgeInsets.only(right: 10),
          padding: const EdgeInsets.all(10),
          child: Visibility(
            visible: !isSvg,
            replacement: SvgPicture.asset(
              image,
              height: 30,
              width: 30,
            ),
            child: Image.asset(
              image,
              height: 30,
              width: 30,
            ),
          ),
        ),
      ),
    );
  }
}
