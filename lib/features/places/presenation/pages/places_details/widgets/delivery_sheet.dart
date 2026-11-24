part of 'place_details_w_imports.dart';

class DeliverySheet extends StatelessWidget {
  final PlaceDetailsController controller;

  DeliverySheet({super.key, required this.controller}){
    controller.deliveryPagingController.addPageRequestListener((pageKey) {
      controller.fetchDeliveryPage(catId: 86, pageKey: pageKey);
    });
  }

  @override
  Widget build(BuildContext context) {
    return Container(
      height: MediaQuery.of(context).size.height * .8,
      decoration: BoxDecoration(
        color: context.colors.white,
        borderRadius: const BorderRadius.only(
          topLeft: Radius.circular(20),
          topRight: Radius.circular(20),
        ),
      ),
      child: Column(
        children: [
          Container(
            padding: const EdgeInsets.symmetric(vertical: 12),
            alignment: Alignment.center,
            width: MediaQuery.of(context).size.width,
            decoration: BoxDecoration(
              color: context.colors.greyWhite,
              borderRadius: const BorderRadius.only(
                topLeft: Radius.circular(20),
                topRight: Radius.circular(20),
              ),
            ),
            child: Text(
              Translate.s.order_now_short,
              style: AppTextStyle.s16_w700(color: context.colors.black),
            ),
          ),
          Gaps.vGap12,
          Flexible(
            child:PagedListView<int, PlaceModel>(
              padding: const EdgeInsets.symmetric(vertical: 10, horizontal: 16),
              pagingController: controller.deliveryPagingController,
              builderDelegate: PagedChildBuilderDelegate<PlaceModel>(
                firstPageProgressIndicatorBuilder: (context) {
                  return const Center(child: CircularProgressIndicator());
                },
                itemBuilder: (context, item, index) {
                  return DeliveryItem(
                    model: item,
                  );
                },
              ),
            ),
          ),
        ],
      ),
    );
  }
}
