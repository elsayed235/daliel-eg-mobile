part of 'edit_place_imports.dart';

@RoutePage<bool>(name: "EditPlaceRoute")
class EditPlace extends StatefulWidget {
  final PlaceModel place;

  const EditPlace({
    super.key,
    required this.place,
  });

  @override
  State<EditPlace> createState() => _EditPlaceState();
}

class _EditPlaceState extends State<EditPlace> {
  late EditPlacesController controller;

  @override
  void initState() {
    controller = EditPlacesController(
      widget.place,
    );
    super.initState();
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: const EditPlaceAppBar(),
      body: ObsValueConsumer(
        observable: controller.tabObs,
        builder: (BuildContext context, int value) {
          return Column(
            mainAxisSize: MainAxisSize.min,
            children: [
              EditPlaceTabBar(controller: controller,),
              EditPlaceTabBarView(controller: controller, place: widget.place,),
            ],
          );
        },
      )
    );
  }
}
