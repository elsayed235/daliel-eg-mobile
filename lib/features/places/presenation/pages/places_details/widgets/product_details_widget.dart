part of 'place_details_w_imports.dart';

class ProductDetailsWidget extends StatelessWidget {
  final PlaceModel model;
  final PlaceDetailsController controller;
  const ProductDetailsWidget({super.key, required this.model, required this.controller});

  @override
  Widget build(BuildContext context) {
    return Container(
      padding: const EdgeInsets.symmetric(horizontal: 10, vertical:30 ),
      child: Column(
        children: [
          NameRateWidget(
            name: model.name,
          ),
          AddressNameWidget(
            address: model.address ?? model.location, lat: model.lat!,
            long: model.lng!,
          ),
          TimeDetailsWidget(
            availableTime: model.time ?? "",
            controller: controller,
            subCatId: model.subCatId!,
            placeId: model.id!,
            isRate: model.isRate!,
            rate: model.rate!,
            countView: model.countView,
            ratingCount: model.totalRatings,
          ),
        ],
      ),
    );
  }
}
