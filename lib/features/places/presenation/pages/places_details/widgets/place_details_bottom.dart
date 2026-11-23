part of "place_details_w_imports.dart";

class PlaceDetailsBottom extends StatelessWidget {
  final PlaceDetailsController controller;

  const PlaceDetailsBottom({super.key, required this.controller});

  @override
  Widget build(BuildContext context) {
    return RequesterConsumer(
      requester: controller.getPlacesByIdRequester,
      failureBuilder: (context, error, callback) => Gaps.empty,
      loadingBuilder: (BuildContext context) => Gaps.empty,
      successBuilder: (context, PlaceModel data, isLoading) {
        return Container(
          padding: const EdgeInsets.all(16),
          decoration: BoxDecoration(border: Border(top: BorderSide(color: context.colors.greyWhite, width: 1))),
          child: Row(
            children: [
              if(data.hasOrder) Expanded(
                flex: 4,
                child: AppTextButton.minCustom(
                  onPressed: () => controller.showDeliverySheet(context),
                  text: "أطلب الأن",
                  bgColor: context.colors.primary,
                  txtColor: context.colors.white,
                ),
              ),
              if(data.hasOrder) Gaps.hGap12,
              Expanded(
                flex: 3,
                child: AppTextButton.minCustom(
                  onPressed: () => controller.addToFavourites(data.id!, context, data.isFav),
                  text: data.isFav ? "حذف من المفضلة" : "أضف للمفضلة",
                  bgColor: context.colors.greyWhite,
                  txtColor: context.colors.grey600,
                ),
              ),
            ],
          ),
        );
      },
    );
  }
}
