part of 'offers_imports.dart';
class EditPlaceOffers extends StatelessWidget {
  final EditPlacesController controller;
  final int placeId ;
  const EditPlaceOffers({super.key, required this.controller, required this.placeId});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      body: ObsValueConsumer<List<OfferModel>>(
        observable: controller.placeOffersObs,
        builder: (context, offers) {
          return Visibility(
            visible: offers.isNotEmpty,
            replacement: Container(
              alignment: Alignment.center,
              child: Column(
                mainAxisSize: MainAxisSize.min,
                mainAxisAlignment: MainAxisAlignment.center,
                children: [
                  Image.asset(
                    Res.emptyFolder,
                    color: context.colors.primary,
                    height: 100,
                    width: 100,
                  ),
                  const SizedBox(
                    height: 10,
                  ),
                  Text(
                    Translate.of(context).noOffers,
                    style: AppTextStyle.s14_w400(color: context.colors.primary),
                  ),
                ],
              ),
            ),
            child: ListView.separated(
              separatorBuilder: (context, index) => Gaps.vGap10,
              padding: const EdgeInsets.symmetric(horizontal: 10),
              itemCount: offers.length,
              itemBuilder: (context, index) => OfferWidget(
                model: offers[index],
                onDelete: () => controller.confirmDeleteOffer(offers[index].id, context, index),
              ),
            ),
          );
        },
      ),
      floatingActionButton: InkWell(
        onTap: () async=> await controller.navigateToAddOffer(context, placeId),
        child: Container(
          decoration: BoxDecoration(
            color: context.colors.primary,
            shape: BoxShape.circle,
          ),
          padding: const EdgeInsets.all(10),
          child: AppIcon(
            AppIcons.plus,
            color: context.colors.white,
            size: 30,
          ),
        ),
      ),
    );
  }
}
