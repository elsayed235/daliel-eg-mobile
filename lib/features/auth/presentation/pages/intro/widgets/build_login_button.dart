part of 'intro_w_imports.dart';

class BuildLoginButton extends StatelessWidget {
  final String? title;
  final Color? color;
  final Color? textColor;
  final String? img;
  final bool? isSvg;
  final void Function()? onTab;

  const BuildLoginButton({
    Key? key,
    required this.title,
    this.color,
    this.textColor,
    this.onTab,
    this.img,
    this.isSvg,
  }) : super(key: key);

  @override
  Widget build(BuildContext context) {
    return SizedBox(
      height: 54,
      child: ElevatedButton.icon(
        onPressed: onTab ?? () {},
        style: color == null ? null : ElevatedButton.styleFrom(backgroundColor: color, foregroundColor: textColor),
        icon: const Icon(Icons.phone_iphone_rounded, size: 20),
        label: Text(title ?? ''),
      ),
    );
  }
}
