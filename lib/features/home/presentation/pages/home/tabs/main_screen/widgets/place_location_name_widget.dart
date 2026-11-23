part of 'main_screen_w_imports.dart';

class PlaceLocationNameWidget extends StatelessWidget {
  final PlaceModel? model;

  const PlaceLocationNameWidget({super.key, this.model});

  @override
  Widget build(BuildContext context) {
    return Column(
      children: [
        // Row(
        //   mainAxisAlignment: MainAxisAlignment.spaceBetween,
        //   children: [
        // Text(
        //   model?.catName ?? "",
        //   style: AppTextStyle.s12_w400(
        //     color: context.colors.black,
        //   ).copyWith(height: 1.2),
        // ),
        // Column(
        //   crossAxisAlignment: CrossAxisAlignment.end,
        //   mainAxisAlignment: MainAxisAlignment.end,
        //   children: [
        //     Row(
        //       crossAxisAlignment: CrossAxisAlignment.start,
        //       mainAxisAlignment: MainAxisAlignment.end,
        //       children: [
        //         Text(
        //           "(${model?.totalRatings.toString()})",
        //           style: AppTextStyle.s13_w500(color: context.colors.primary),
        //         ),
        //         Gaps.hGap5,
        //         RatingBarIndicator(
        //           itemSize: 15,
        //           itemCount: 5,
        //           rating: model?.rate?.toDouble() ?? 0.0,
        //           unratedColor: context.colors.greyWhite,
        //           itemPadding: const EdgeInsets.symmetric(horizontal: 1.2),
        //           itemBuilder: (context, _) {
        //             return Icon(
        //               Icons.star,
        //               color: context.colors.gold,
        //               size: 20,
        //             );
        //           },
        //         ),
        //       ],
        //     ),
        //     Gaps.vGap5,
        //     Text(
        //       " ${model?.distance.floor() ?? 2} ${Translate.of(context).km} ",
        //       style: AppTextStyle.s12_w700(
        //         color: context.colors.black,
        //       ),
        //     ),
        //   ],
        // ),
        //   ],
        // ),
        Gaps.vGap4,
        Row(
          children: [
            SvgPicture.asset(Res.locationMark),
            Gaps.hGap4,
            Flexible(
              child: Text(
                model!.address ?? "دمياط الجديدة",
                style: AppTextStyle.s14_w400(color: context.colors.textColor).copyWith(
                  overflow: TextOverflow.ellipsis,
                  height: 1.4,
                ),
              ),
            ),
            Row(
              children: [
                Container(
                  margin: const EdgeInsets.symmetric(horizontal: 4),
                  height: 3,
                  width: 3,
                  decoration: BoxDecoration(shape: BoxShape.circle, color: context.colors.textColor),
                ),
                Text(
                  "${model?.distance.floor() ?? 2} ${Translate.of(context).km}",
                  style: AppTextStyle.s14_w400(color: context.colors.textColor).copyWith(
                    overflow: TextOverflow.ellipsis,
                    height: 1.4,
                  ),
                ),
              ],
            ),
          ],
        )
      ],
    );
  }
}
