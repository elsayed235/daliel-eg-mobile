part of 'place_details_w_imports.dart';

class FloatingActionsWidget extends StatelessWidget {
  final PlaceDetailsController controller ;
  final bool isMyPlace ;
  final int id ;
  const FloatingActionsWidget({super.key, required this.controller, required this.isMyPlace, required this.id});

  @override
  Widget build(BuildContext context) {
    return ObsValueConsumer(
      observable: controller.tabObs,
      builder: (context, value) => Visibility(
        visible: value == 0,
        replacement: Visibility(
          visible: isMyPlace,
          child: InkWell(
            onTap: () async {
              await AutoRouter.of(context).push(
                EditPlaceRoute(place: controller.getPlacesByIdRequester.data!),
              );
              controller.getPlaceById(id);
            },
            child: Container(
              padding: const EdgeInsets.all(10).r,
              decoration: BoxDecoration(
                border: Border.all(color: context.colors.white),
                color: context.colors.primary,
                shape: BoxShape.circle,
              ),
              child: AppIcon(
                AppIcons.edit,
                color: context.colors.white,
              ),
            ),
          ),
        ),
        child: Row(
          mainAxisAlignment: MainAxisAlignment.end,
          children: [
            InkWell(
              onTap: () {
                controller.showRateCommentDialog(context);
              },
              child: Container(
                margin: const EdgeInsets.only(bottom: 20),
                decoration: BoxDecoration(
                  color: context.colors.primary,
                  shape: BoxShape.circle,
                ),
                padding: const EdgeInsets.all(7),
                child: AppIcon(
                  AppIcons.plus,
                  size: 25,
                  color: context.colors.white,
                ),
              ),
            ),
            Gaps.hGap16,
            Visibility(
              visible:isMyPlace,
              child: InkWell(
                onTap: () async {
                  await AutoRouter.of(context).push(
                    EditPlaceRoute(place: controller.getPlacesByIdRequester.data!),
                  );
                  controller.getPlaceById(id);
                },
                child: Container(
                  padding: const EdgeInsets.all(7),
                  margin: const EdgeInsets.only(bottom: 20),
                  decoration: BoxDecoration(
                    border: Border.all(color: context.colors.white),
                    color: context.colors.primary,
                    shape: BoxShape.circle,
                  ),
                  child: AppIcon(
                    AppIcons.edit,
                    size: 25,
                    color: context.colors.white,
                  ),
                ),
              ),
            ),
          ],
        ),
      ),
    );
  }
}
