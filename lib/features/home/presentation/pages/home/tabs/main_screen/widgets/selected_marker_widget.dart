part of "main_screen_w_imports.dart";

class BuildSelectedMarker extends StatelessWidget {
  final MainScreenController mainData;

  const BuildSelectedMarker({super.key, required this.mainData});

  @override
  Widget build(BuildContext context) {
    var device = context.watch<DeviceCubit>().state.model;
    return ObsValueConsumer<PlaceModel?>(
      observable: mainData.selectedMarkerOps,
      builder: (context, data) {
        if (data == null) {
          return Gaps.empty;
        }
        return Container(
          width: MediaQuery.of(context).size.width,
          padding: const EdgeInsets.all(10),
          color: context.colors.primary,
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            mainAxisSize: MainAxisSize.min,
            children: [
              Row(
                children: [
                  Expanded(
                    child: Text(
                      data.name,
                      overflow: TextOverflow.ellipsis,
                      style: AppTextStyle.s14_w800(color: context.colors.white),
                    ),
                  ),
                  InkWell(
                    onTap: () => mainData.selectedMarkerOps.setValue(null),
                    child: Container(
                      width: 32,
                      height: 32,
                      decoration: BoxDecoration(color: context.colors.black, shape: BoxShape.circle),
                      child: AppIcon(
                        AppIcons.close,
                        size: 18,
                        color: context.colors.white,
                      ),
                    ),
                  ),
                ],
              ),
              Gaps.vGap10,
              Row(
                children: [
                  Expanded(
                    child: Text(
                      data.address ?? data.location ?? "",
                      overflow: TextOverflow.ellipsis,
                      style: AppTextStyle.s12_w500(color: context.colors.white),
                    ),
                  ),
                  Gaps.hGap8,
                  Text(
                    "${(data.distance).toStringAsFixed(2)} ${Translate.of(context).km}",
                    overflow: TextOverflow.ellipsis,
                    style: AppTextStyle.s12_w500(color: context.colors.secondary),
                  ),
                ],
              ),
              Gaps.vGap10,
              InkWell(
                onTap: () => AutoRouter.of(context).push(
                  PlaceDetailsRoute(
                    id: data.id!,
                    isMyPlace: false,
                  ),
                ),
                child: Container(
                  height: 40,
                  alignment: Alignment.center,
                  width: MediaQuery.of(context).size.width,
                  decoration: BoxDecoration(color: context.colors.white, borderRadius: BorderRadius.circular(5)),
                  child: Text(
                    Translate.of(context).visit,
                    overflow: TextOverflow.ellipsis,
                    style: AppTextStyle.s16_w700(color: context.colors.primary),
                  ),
                ),
              ),
            ],
          ),
        );
      },
    );
  }
}
