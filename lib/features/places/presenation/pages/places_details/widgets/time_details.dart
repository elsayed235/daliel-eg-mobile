part of 'place_details_w_imports.dart';

class TimeDetailsWidget extends StatelessWidget {
  final String availableTime;
  final int placeId;
  final int subCatId ;
  final bool isRate;
  final int rate;
  final int ratingCount;
  final int countView;

  final PlaceDetailsController controller;

  const TimeDetailsWidget({
    super.key,
    required this.availableTime,
    required this.controller,
    required this.placeId,
    required this.isRate,
    required this.rate,
    required this.countView,
    required this.ratingCount,
    required this.subCatId,
  });

  @override
  Widget build(BuildContext context) {
    print(availableTime);
    return Padding(
      padding: const EdgeInsets.only(top: 8.0),
      child: Column(
        children: [
          Row(
            children: [
               Icon(
                Icons.access_time,
                color: context.colors.primary,
                size: 25,
              ),
              if (availableTime.replaceAll(":", "").trim() == "") Gaps.hGap5,
              if (availableTime.replaceAll(":", "").trim() != "")
                Container(
                  margin: const EdgeInsets.symmetric(horizontal: 5),
                  child: Text(
                    Translate.of(context).open,
                    style: const AppTextStyle.s14_w400(color: Colors.black),
                  ),
                ),
              Text(
                availableTime.replaceAll(":", "").trim() == "" ? "مفتوح 24 ساعة" : availableTime,
                style: const AppTextStyle.s14_w400(color: Colors.black),
              ),
              const Spacer(),
            ],
          ),
          Gaps.vGap8,
          Row(
            children: [
               Icon(
                Icons.visibility_outlined,
                size: 25,
                color: context.colors.primary,
              ),
              Gaps.hGap5,
              Text(
                countView.toString(),
                style: AppTextStyle.s14_w400(color: context.colors.black),
              ),
            ],
          ),
        ],
      ),
    );
  }
}
