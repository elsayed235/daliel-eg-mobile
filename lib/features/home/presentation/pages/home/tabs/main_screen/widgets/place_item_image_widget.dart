part of 'main_screen_w_imports.dart';

class PlaceItemImgWidget extends StatelessWidget {
  final PlaceModel? model;
  final VoidCallback? onTap;
  final bool isMyPlace;
  final VoidCallback refresh;

  final VoidCallback deletePlace;

  const PlaceItemImgWidget(
      {super.key,
      required this.model,
      this.onTap,
      required this.isMyPlace,
      required this.refresh,
      required this.deletePlace});

  @override
  Widget build(BuildContext context) {
    return Container(
      margin: const EdgeInsets.only(bottom: 10),
      child: Stack(
        children: [
          CachedImage(
            zoomImage: false,
            alignment: Alignment.bottomRight,
            borderWidth: 0,
            width: MediaQuery.of(context).size.width,
            height: 155,
            url: model?.img ?? '',
            fit: BoxFit.cover,
            borderRadius: BorderRadius.circular(15),
            child: Container(
              decoration: BoxDecoration(
                borderRadius: BorderRadius.circular(15),
                gradient: LinearGradient(
                  begin: Alignment.topCenter,
                  end: Alignment.bottomCenter,
                  colors: [context.colors.black.withOpacity(.08), context.colors.black.withOpacity(.03)],
                ),
              ),
            ),
          ),
          Padding(
            padding: const EdgeInsets.all(16),
            child: Row(
              children: [
                Container(
                  height: 34,
                  padding: const EdgeInsets.symmetric(horizontal: 10),
                  decoration: BoxDecoration(
                    color: context.colors.white,
                    borderRadius: BorderRadius.circular(12),
                  ),
                  child: Row(
                    children: [
                      Text(
                        "(${model?.totalRatings.toStringAsFixed(0)})",
                        style: const AppTextStyle.s10_w400(color: Color(0xff98A2B3)).copyWith(height: 1.5),
                      ),
                      Gaps.hGap2,
                      Text(
                        model?.rate?.toStringAsFixed(1) ?? "New",
                        style: AppTextStyle.s12_w500(color: context.colors.black).copyWith(height: 1.5),
                      ),
                      Gaps.hGap4,
                      SvgPicture.asset(
                        Res.starIcon,
                        height: 12,
                      ),
                    ],
                  ),
                ),
                const Spacer(),
                InkWell(
                  onTap: onTap,
                  child: Container(
                    padding: const EdgeInsets.all(8).r,
                    decoration: BoxDecoration(
                      color: context.colors.white,
                      shape: BoxShape.circle,
                    ),
                    child: SvgPicture.asset(
                      model!.isFav ? Res.heartFill : Res.heartRounded,
                      // model!.isFav ? Icons.favorite_outlined : Icons.favorite_border_outlined,
                      color: model!.isFav ? Colors.red : context.colors.textColor,
                    ),
                  ),
                ),
                // if (isMyPlace)
                //   InkWell(
                //     onTap: () => deletePlace.call(),
                //     child: Container(
                //       padding: const EdgeInsets.all(10).r,
                //       decoration: BoxDecoration(
                //         color: context.colors.primary.withOpacity(0.1),
                //         shape: BoxShape.circle,
                //       ),
                //       child: const Icon(
                //         Icons.delete,
                //         color: Colors.red,
                //       ),
                //     ),
                //   ),
                // if (isMyPlace)
                //   InkWell(
                //     onTap: () async {
                //       var result = await AutoRouter.of(context).push(
                //         EditPlaceRoute(place: model!),
                //       );
                //       if (result == true) {
                //         refresh.call();
                //       }
                //     },
                //     child: Container(
                //       padding: const EdgeInsets.all(10).r,
                //       decoration: BoxDecoration(
                //         border: Border.all(color: context.colors.white),
                //         color: context.colors.primary.withOpacity(0.1),
                //         shape: BoxShape.circle,
                //       ),
                //       child: Icon(
                //         Icons.edit,
                //         color: context.colors.white,
                //       ),
                //     ),
                //   ),
              ],
            ),
          ),
        ],
      ),
    );
  }
}
