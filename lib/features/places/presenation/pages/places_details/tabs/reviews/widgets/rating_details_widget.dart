part of 'review_w_imports.dart';

class RatingDetailsWidget extends StatelessWidget {
  final PlaceRatingModel ratingModel;
  final int totalRating;
  final int rate;

  const RatingDetailsWidget({
    super.key,
    required this.ratingModel,
    required this.totalRating,
    required this.rate,
  });

  @override
  Widget build(BuildContext context) {
    return Container(
      height: 123,
      padding: const EdgeInsets.all(16),
      decoration: BoxDecoration(
        color: const Color(0xffFCFCFD),
        borderRadius: BorderRadius.circular(12),
      ),
      child: Row(
        mainAxisAlignment: MainAxisAlignment.spaceBetween,
        children: [
          Column(
            mainAxisAlignment: MainAxisAlignment.start,
            children: [
              Text(
                rate.toDouble().toStringAsFixed(1),
                style: AppTextStyle.s40_w700(
                  color: context.colors.black,
                ),
              ),
              Gaps.hGap4,
              RatingBarIndicator(
                itemSize: 15,
                itemCount: 5,
                rating: rate.toDouble(),
                unratedColor: context.colors.greyWhite,
                itemPadding: const EdgeInsets.symmetric(horizontal: 1.2),
                itemBuilder: (context, _) {
                  return AppIcon(
                    AppIcons.starFill,
                    color: context.colors.gold,
                    size: 20,
                  );
                },
              ),
              Gaps.hGap4,
              Row(
                children: [
                  Text(
                    totalRating.toString(),
                    style: AppTextStyle.s12_w400(
                      color: context.colors.textColor,
                    ),
                  ),
                  Gaps.hGap4,
                  Text(
                    Translate.s.rates,
                    style: AppTextStyle.s12_w400(
                      color: context.colors.textColor,
                    ),
                  ),
                ],
              ),
            ],
          ),
          Gaps.hGap12,
          Expanded(
            child: Column(
              mainAxisAlignment: MainAxisAlignment.center,
              children: [
                BuildDetailsRateItem(
                  value: 5,
                  percent: ratingModel.ratingSummaryPresent(ratingModel.five),
                ),
                BuildDetailsRateItem(
                  value: 4,
                  percent: ratingModel.ratingSummaryPresent(ratingModel.four),
                ),
                BuildDetailsRateItem(
                  value: 3,
                  percent: ratingModel.ratingSummaryPresent(ratingModel.three),
                ),
                BuildDetailsRateItem(
                  value: 2,
                  percent: ratingModel.ratingSummaryPresent(ratingModel.two),
                ),
                BuildDetailsRateItem(
                  value: 1,
                  percent: ratingModel.ratingSummaryPresent(ratingModel.one),
                ),
              ],
            ),
          )
        ],
      ),
    );
  }
}
