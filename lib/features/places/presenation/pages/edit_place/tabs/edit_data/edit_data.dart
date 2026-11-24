part of 'edit_data_imports.dart';

class EditPlaceData extends StatelessWidget {
  final EditPlacesController controller;
  final PlaceModel place;

  const EditPlaceData(
      {super.key, required this.controller, required this.place});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      bottomNavigationBar: Column(
        mainAxisSize: MainAxisSize.min,
        children: [
          InkWell(
            onTap: () => controller.setEditPlace(context, place),
            child: Container(
              padding: const EdgeInsets.symmetric(
                horizontal: 20,
                vertical: 20,
              ),
              decoration: BoxDecoration(
                color: context.colors.primary,
                borderRadius: BorderRadius.circular(100),
              ),
              alignment: Alignment.center,
              margin: const EdgeInsets.symmetric(horizontal: 15, vertical: 10),
              child: Text(
                Translate.of(context).editPlace,
                style: AppTextStyle.s14_w500(
                  color: context.colors.white,
                ),
              ),
            ),
          ),
        ],
      ),
      body: EditPlaceForm(
        controller: controller,
        model: place,
      ),
    );
  }
}
