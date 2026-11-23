part of 'main_screen_w_imports.dart';

class HomeSectionWidget extends StatelessWidget {
  final PlacesViewTypes type;
  final MainScreenController controller;
  final bool? haveSeeAll;

  const HomeSectionWidget({super.key, required this.type, required this.controller, this.haveSeeAll});

  @override
  Widget build(BuildContext context) {
    const double itemHeight = 225;
    var lang = context.read<DeviceCubit>().state.model.locale.languageCode;
    return RequesterConsumer<List<PlaceModel>>(
      requester: controller.getPlacesRequester(type),
      successBuilder: (context, data, isLoading) {
        final list = (haveSeeAll != true && type != PlacesViewTypes.nearby) ? data.take(5).toList() : data;
        return Visibility(
          visible: data.isNotEmpty,
          child: Column(
            mainAxisSize: MainAxisSize.min,
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              Padding(
                padding: const EdgeInsets.all(16),
                child: Row(
                  mainAxisAlignment: MainAxisAlignment.spaceBetween,
                  children: [
                    Text(
                      controller.getPlacesTitle(type, context),
                      style: AppTextStyle.s16_w700(
                        color: context.colors.black,
                      ),
                    ),
                    if (haveSeeAll != false)
                      InkWell(
                        onTap: () => AutoRouter.of(context).push(AllPlacesRoute(type: type)),
                        child: Row(
                          children: [
                            Text(
                              Translate.of(context).seeAll,
                              style: AppTextStyle.s13_w500(color: context.colors.primary),
                            ),
                            Gaps.hGap4,
                            Icon(
                              Icons.arrow_forward_ios_rounded,
                              size: 15,
                              color: context.colors.primary,
                            )
                          ],
                        ),
                      ),
                  ],
                ),
              ),
              SizedBox(
                height: itemHeight,
                child: ListView.builder(
                  itemCount: list.length,
                  padding: const EdgeInsets.symmetric(horizontal: 16),
                  scrollDirection: Axis.horizontal,
                  itemBuilder: (context, index) {
                    return Container(
                      width: MediaQuery.of(context).size.width * 0.6,
                      margin: EdgeInsetsDirectional.only(end: index != list.length - 1 ? 15 : 0),
                      child: PlaceItemWidget(
                        onTap: () => controller.onFavourite(context, controller.getPlacesRequester(type), index, lang),
                        onRecallData: () => controller.reCallData(),
                        model: list[index],
                        isMyPlace: false,
                      ),
                    );
                  },
                ),
              ),
            ],
          ),
        );
      },
      loadingBuilder: (context) => Column(
        mainAxisSize: MainAxisSize.min,
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Padding(
            padding: const EdgeInsets.all(16),
            child: Row(
              mainAxisAlignment: MainAxisAlignment.spaceBetween,
              children: [
                Text(
                  controller.getPlacesTitle(type, context),
                  style: AppTextStyle.s16_w700(
                    color: context.colors.black,
                  ),
                ),
                if (haveSeeAll != false)
                  InkWell(
                    onTap: () => AutoRouter.of(context).push(AllPlacesRoute(type: type)),
                    child: Row(
                      children: [
                        Text(
                          Translate.of(context).seeAll,
                          style: AppTextStyle.s13_w500(color: context.colors.primary),
                        ),
                        Gaps.hGap4,
                        Icon(
                          Icons.arrow_forward_ios_rounded,
                          size: 15,
                          color: context.colors.primary,
                        )
                      ],
                    ),
                  ),
              ],
            ),
          ),
          SizedBox(
            height: itemHeight,
            child: ListView.separated(
              padding: const EdgeInsets.symmetric(horizontal: 16),
              scrollDirection: Axis.horizontal,
              itemBuilder: (BuildContext context, int index) => const PlaceItemShimmer(),
              itemCount: 3,
              separatorBuilder: (BuildContext context, int index) {
                return const SizedBox(width: 10);
              },
            ),
          ),
        ],
      ),
      failureBuilder: (context, error, callback) => SizedBox(
        height: itemHeight,
        child: Center(
            child: Column(
          mainAxisSize: MainAxisSize.min,
          children: [
            Text(
              Translate.of(context).error_general,
              style: const AppTextStyle.s16_w400(color: Colors.red),
            ),
            const SizedBox(height: 10),
            InkWell(
              onTap: () => callback.call(),
              child: Text(
                Translate.of(context).tryAgain,
                style: AppTextStyle.s16_w800(color: context.colors.primary),
              ),
            )
          ],
        )),
      ),
    );
  }
}
