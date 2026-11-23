part of 'main_screen_w_imports.dart';

class PlaceDescWidget extends StatelessWidget {
  final String placeName;
  final String placeRate;
  final String countViews;
  final double rate;

  const PlaceDescWidget({
    super.key,
    required this.placeName,
    required this.placeRate,
    required this.countViews,
    required this.rate,
  });

  @override
  Widget build(BuildContext context) {
    return Row(
      children: [
        Expanded(
          child: Text(
            placeName,
            style: AppTextStyle.s16_w600(color: context.colors.black)
                .copyWith(overflow: TextOverflow.ellipsis, height: 1.5),
          ),
        ),
        Gaps.hGap8,
        Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Gaps.vGap8,
            Row(
              children: [
                Text(
                  countViews.toString(),
                  style: AppTextStyle.s12_w500(color: context.colors.black),
                ),
                Gaps.hGap4,
                 SvgPicture.asset(
                  Res.visible,
                  height: 8,
                  color: Colors.grey,
                ),
              ],
            ),
          ],
        )
      ],
    );
  }
}
