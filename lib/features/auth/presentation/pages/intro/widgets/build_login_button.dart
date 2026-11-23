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
    return GestureDetector(
      onTap: onTab ?? () {},
      child: Container(
        height: 50,
        margin: const EdgeInsets.only(bottom: 15).r,
        decoration: BoxDecoration(
          borderRadius: BorderRadius.circular(6),
          color: color ?? context.colors.offWhite,
        ),
        child: Row(
          mainAxisAlignment: MainAxisAlignment.center,
          children: [
           if(img != null) Visibility(
              visible: isSvg!,
              replacement: Image.asset(img!, height: 30, width: 30,),
              child: SvgPicture.asset(img!, height: 30, width: 30,),
            ),
            Gaps.hGap8,
            Text(
              title ?? "title",
              style: AppTextStyle.s14_w500(
                color: textColor ?? context.colors.primary,
              ),
            ),

          ],
        ),
      ),
    );
  }
}
