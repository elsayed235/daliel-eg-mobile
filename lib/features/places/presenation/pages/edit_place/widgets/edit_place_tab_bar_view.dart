part of 'edit_place_w_imports.dart';

class EditPlaceTabBarView extends StatelessWidget {
  final EditPlacesController controller;
  final PlaceModel place;

  const EditPlaceTabBarView({
    super.key,
    required this.controller,
    required this.place,
  });

  @override
  Widget build(BuildContext context) {
    return Expanded(
      child: IndexedStack(
        index: controller.tabObs.getValue(),
        children: <Widget>[
          BuildTabBarViewItem(
            v: 0,
            state: controller.tabObs.getValue(),
            child: EditPlaceData(
              controller: controller,
              place: place,
            ),
          ),
          BuildTabBarViewItem(
            v: 1,
            state: controller.tabObs.getValue(),
            child: EditPlaceImages(
              controller: controller,
              placeId: place.id!,
            ),
          ),
          BuildTabBarViewItem(
            v: 2,
            state: controller.tabObs.getValue(),
            child: EditPlaceOffers(
              controller: controller, placeId: place.id!,
            ),
          ),
        ],
      ),
    );
  }
}
