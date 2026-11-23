part of 'cats_places_imports.dart';

@RoutePage<bool>(name: 'CatsPlacesRoute')
class CatsPlaces extends StatefulWidget {
  final int id;
  final String name;
  final bool isSubscribed;

  const CatsPlaces({
    super.key,
    required this.id,
    required this.name,
    required this.isSubscribed,
  });

  @override
  State<CatsPlaces> createState() => _CatsPlacesState();
}

class _CatsPlacesState extends State<CatsPlaces> {
  late CatPLacesController controller;

  @override
  void initState() {
    controller = CatPLacesController(widget.id, widget.isSubscribed);
    super.initState();
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        leading: InkWell(
          onTap: () => AutoRouter.of(context).maybePop(
            controller.isSubscribedObs.getValue(),
          ),
          child: Icon(
            Icons.arrow_back,
            size: 22,
            color: context.colors.primary,
          ),
        ),
        backgroundColor: Colors.transparent,
        title: Text(
          widget.name,
          style: AppTextStyle.s16_w800(color: context.colors.black),
        ),
        actions: [
          Padding(
            padding: const EdgeInsets.only(top: 5.0),
            child: ObsValueConsumer<bool>(
                observable: controller.isSubscribedObs,
                builder: (context, isSubscribed) {
                  return InkWell(
                    onTap: () => controller.onSubscribe(widget.id, context, isSubscribed),
                    child: Text(
                      isSubscribed
                          ? Translate.of(context).unsubscribe
                          : Translate.of(context).subscribe,
                      style: AppTextStyle.s12_w600(color: context.colors.black),
                    ),
                  );
                }),
          ),
          Gaps.hGap22
        ],
      ),
      body: PagedListView<int, PlaceModel>(
        padding: const EdgeInsets.symmetric(vertical: 10, horizontal: 16),
        pagingController: controller.pagingController,
        builderDelegate: PagedChildBuilderDelegate<PlaceModel>(
          noItemsFoundIndicatorBuilder: (context) => Center(
            child: Column(
              mainAxisSize: MainAxisSize.min,
              mainAxisAlignment: MainAxisAlignment.center,
              children: [
                Image.asset(
                  Res.noPlaces,
                  color: context.colors.primary,
                  height: 100,
                  width: 100,
                ),
                const SizedBox(height: 10),
                Text(
                  Translate.of(context).noPlaces,
                  style: AppTextStyle.s16_w700(color: context.colors.primary),
                )
              ],
            ),
          ),
          firstPageProgressIndicatorBuilder: (context) {
            return ObsValueConsumer<bool>(
              observable: controller.isRefreshingObs,
              builder: (context, value) => Visibility(
                visible: value == false,
                replacement: Center(
                  child: CircularProgressIndicator(color: context.colors.primary),
                ),
                child: SizedBox(
                  height: MediaQuery.of(context).size.height,
                  child: ListView.separated(
                    shrinkWrap: true,
                    physics: const NeverScrollableScrollPhysics(),
                    itemCount: 3,
                    itemBuilder: (context, index) => const PlaceItemShimmer(allWidth: true),
                    separatorBuilder: (BuildContext context, int index) {
                      return const SizedBox(height: 16);
                    },
                  ),
                ),
              ),
            );
          },
          itemBuilder: (context, item, index) {
            return PlaceItemWidget(
              onRecallData: () {
                controller.pagingController.refresh();
              },
              cardMargin: const EdgeInsets.only(bottom: 10),
              isMyPlace: false,
              model: item,
            );
          },
        ),
      ),
      // body: ObsValueConsumer<List<PlaceModel>>(
      //   observable: controller.placesObs,
      //   builder: (context, data) {
      //     return Visibility(
      //       visible: data.isNotEmpty,
      //       replacement: Center(
      //         child: Column(
      //           mainAxisSize: MainAxisSize.min,
      //           children: [
      //             Image.asset(
      //               Res.emptyFolder,
      //               height: 100.h,
      //               width: 100.w,
      //               color: context.colors.primary,
      //             ),
      //             Gaps.vGap10,
      //             Text(
      //               Translate.of(context).noPlaces,
      //               style: AppTextStyle.s14_w500(
      //                 color: context.colors.primary,
      //               ),
      //             )
      //           ],
      //         ),
      //       ),
      //       child: ObsValueConsumer<bool>(
      //         observable: controller.isLoadingObs,
      //         builder:(context, value) =>  ListView.separated(
      //           controller: controller.scrollController,
      //           padding: const EdgeInsets.symmetric(horizontal: 16, vertical: 10),
      //           itemCount: data.length + (value ? 1 : 0),
      //           itemBuilder: (context, index) => Visibility(
      //             visible: index == data.length -1  ? false : true,
      //             replacement: const Center(
      //               child: CircularProgressIndicator(),
      //             ),
      //             child: PlaceItemWidget(
      //                 onTap: () => controller.onChangeFav(
      //                   data[index].isFav,
      //                   data[index].id!,
      //                   context,
      //                 ),
      //                 model: data[index],
      //                 isMyPlace: false,
      //                 refresh: () => controller.getCatPlace(widget.id, true),
      //                 onRecallData: () => controller.getCatPlace(widget.id, true).then((value){
      //                   setState(() {});
      //                 })
      //             ),
      //           ),
      //           separatorBuilder: (context, index) {
      //             return const SizedBox(height: 16);
      //           },
      //         ),
      //       ),
      //     );
      //   },
      // ),
    );
  }
}
