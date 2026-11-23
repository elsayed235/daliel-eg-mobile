part of 'place_details_w_imports.dart';

class TabBarWidget extends StatelessWidget {
  final PlaceDetailsController businessDetailsController;

  const TabBarWidget({super.key, required this.businessDetailsController});

  @override
  Widget build(BuildContext context) {
    return Container(
      margin: const EdgeInsets.symmetric(horizontal: 10, vertical: 10),
      padding: const EdgeInsets.all(4),
      decoration: BoxDecoration(
        borderRadius: BorderRadius.circular(50),
        color: const Color(0xffF9FAFB),
      ),
      child: Row(
        mainAxisAlignment: MainAxisAlignment.spaceEvenly,
        children: [
          TabItemWidget(
            value: 0,
            title: Translate.of(context).details,
            bloc: businessDetailsController.tabObs,
          ),
          // TabItemWidget(
          //   value: 1,
          //   title:Translate.of(context).products,
          //   bloc: businessDetailsController.tabObs,
          // ),
          TabItemWidget(
            value: 1,
            title: Translate.of(context).reviews,
            bloc: businessDetailsController.tabObs,
          ),
          // TabItemWidget(
          //   value: 2,
          //   title: Translate.of(context).images,
          //   bloc: businessDetailsController.tabObs,
          // ),
          TabItemWidget(
            value: 2,
            title: Translate.of(context).offers,
            bloc: businessDetailsController.tabObs,
          ),
        ],
      ),
    );
  }
}
