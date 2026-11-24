part of 'review_w_imports.dart';

class BuildReviewDetails extends StatelessWidget {
  const BuildReviewDetails({Key? key}) : super(key: key);

  @override
  Widget build(BuildContext context) {
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        Text(
          "4.3 / 5",
          style: AppTextStyle.s16_w500(
            color: context.colors.primary,
          ).copyWith(
            height: 1.2,
          )
        ),
        RatingBar.builder(
          initialRating: 3,
          minRating: 1,
          direction: Axis.horizontal,
          allowHalfRating: true,
          itemCount: 5,
          itemSize: 20,
          itemBuilder: (context, _) =>  AppIcon(
            AppIcons.starFill,
            color: context.colors.primary,
          ),
          onRatingUpdate: (rating) {},
        ),
        Gaps.vGap5,
        Text(
           "253 Reviews",
          style: AppTextStyle.s12_w500(color: context.colors.primary),
        ),
      ],
    );
  }
}
