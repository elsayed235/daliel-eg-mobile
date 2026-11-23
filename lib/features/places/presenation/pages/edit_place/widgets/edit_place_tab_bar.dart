part of 'edit_place_w_imports.dart';
class EditPlaceTabBar extends StatelessWidget {
  final EditPlacesController controller ;
  const EditPlaceTabBar({super.key, required this.controller});

  @override
  Widget build(BuildContext context) {
    return Container(
      height: MediaQuery.of(context).size.height * .06,
      margin: const EdgeInsets.symmetric(horizontal: 10, vertical: 10),
      decoration: BoxDecoration(borderRadius: BorderRadius.circular(10)),
      child: Row(
        mainAxisAlignment: MainAxisAlignment.spaceBetween,
        children: [
          TabItemWidget(
            value: 0,
            title: Translate.of(context).editData,
            bloc: controller.tabObs,
          ),
          TabItemWidget(
            value: 1,
            title: Translate.of(context).images,
            bloc: controller.tabObs,
          ),
          TabItemWidget(
            value: 2,
            title: Translate.of(context).offers,
            bloc: controller.tabObs,
          ),
        ],
      ),
    );
  }
}
