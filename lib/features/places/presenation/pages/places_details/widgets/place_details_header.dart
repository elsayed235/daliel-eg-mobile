part of 'place_details_w_imports.dart';

class PlaceDetailsHeader extends StatelessWidget {
  final PlaceDetailsController controller;

  const PlaceDetailsHeader({super.key, required this.controller});

  @override
  Widget build(BuildContext context) {
    return RequesterConsumer(
      requester: controller.getPlacesByIdRequester,
      failureBuilder: (context, error, callback) => Gaps.empty,
      loadingBuilder: (BuildContext context) => Gaps.empty,
      successBuilder: (context, PlaceModel data, isLoading) {
        return Padding(
          padding: const EdgeInsets.all(16.0),
          child: Row(
            children: [
              CachedImage(
                url: data.img??'',
                height: 48,
                width: 48,
                fit: BoxFit.cover,
                borderColor: context.colors.greyWhite,
                boxShape: BoxShape.circle,
                haveRadius: false,
              ),
              const SizedBox(width: 10),
              Expanded(
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  mainAxisSize: MainAxisSize.min,
                  children: [
                    Text(
                      data.name,
                      style: AppTextStyle.s16_w600(color: context.colors.black),
                    ),
                    const SizedBox(height: 4),
                    if (data.address != null)
                      Row(
                        mainAxisSize: MainAxisSize.min,
                        children: [
                          SvgPicture.asset(Res.locationMark, color: context.colors.textColor),
                          const SizedBox(width: 4),
                          Expanded(
                            child: Text(
                              data.address ?? "",
                              style: AppTextStyle.s14_w400(color: context.colors.grey),
                            ),
                          ),
                        ],
                      ),
                  ],
                ),
              ),
              GestureDetector(
                onTap: () => controller.tabObs.setValue(1),
                child: Container(
                  height: 34,
                  alignment: Alignment.center,
                  padding: const EdgeInsets.symmetric(horizontal: 8),
                  decoration: BoxDecoration(
                    borderRadius: BorderRadius.circular(10),
                    border: Border.all(color: context.colors.greyWhite),
                  ),
                  child: Row(
                    mainAxisSize: MainAxisSize.min,
                    children: [
                      Text(
                        "(${data.totalRatings})",
                        style: AppTextStyle.s10_w400(color: context.colors.grey),
                      ),
                      const SizedBox(width: 4),
                      Text(
                        data.rate.toString(),
                        style: AppTextStyle.s12_w500(color: context.colors.black),
                      ),
                      const SizedBox(width: 4),
                      SvgPicture.asset(Res.starIcon),
                      // const Icon(Icons.star, color: Colors.orange, size: 18),
                    ],
                  ),
                ),
              ),
            ],
          ),
        );
      },
    );
  }
}
