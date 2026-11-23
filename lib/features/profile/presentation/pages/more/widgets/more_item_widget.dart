part of './more_w_imports.dart';

class MoreItemWidget extends StatelessWidget {
  final String assetName;
  final String title;
  final Color shadowColor;
  final MoreController controller;
  final bool? isSvg ;
  final MoreTabs tab;
  final double? width;
  final double? height;

  const MoreItemWidget({
    super.key,
    required this.assetName,
    required this.title,
    required this.shadowColor,
    required this.controller,
    required this.tab,
     this.isSvg = true,
    this.width = 30,
    this.height=30,
  });

  @override
  Widget build(BuildContext context) {
    return InkWell(
      onTap: () => controller.getMoreItemRoot(context, tab),
      child: Container(
        margin: const EdgeInsets.symmetric(vertical: 20),
        child: Row(
          children: [
            Row(
              children: [
               if(isSvg?? true) Container(
                 width: width, height: height,
                  decoration: BoxDecoration(
                    borderRadius: BorderRadius.circular(25.0),
                  ),
                  child: SvgPicture.asset(assetName),
                )else Image.asset(assetName, width: 30, height: 22, color: context.colors.black,),
                const SizedBox(width: 11),
                Text(
                  title,
                  style: AppTextStyle.s14_w400(color: context.colors.black),
                ),
              ],
            ),
            const Spacer(),
            Icon(
              Icons.arrow_forward_outlined,
              color: context.colors.primary,
              size: 18.0,
            ),
          ],
        ),
      ),
    );
  }
}
