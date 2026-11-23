part of 'sub_cats_imports.dart';

@RoutePage<bool>(name: 'SubCatsRoute')
class SubCats extends StatefulWidget {
  final int id;
  final String name;
  final bool isSubscribed;

  const SubCats({super.key, required this.id, required this.name, required this.isSubscribed});

  @override
  State<SubCats> createState() => _SubCatsState();
}

class _SubCatsState extends State<SubCats> {
  late SubCatsController controller;

  @override
  void initState() {
    controller = SubCatsController(widget.id, widget.isSubscribed);
    super.initState();
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        automaticallyImplyLeading: false,
        leading: InkWell(
          onTap: () => AutoRouter.of(context).maybePop(true),
          child: Icon(
            Icons.arrow_back,
            size: 22,
            color: context.colors.primary,
          ),
        ),
        backgroundColor: Colors.transparent,
        title: Text(
          widget.name,
          style: const AppTextStyle.s14_w500(color: Colors.black),
        ),
      ),
      body: Column(
        children: [
          RequesterConsumer<List<AdModel>>(
            requester: controller.adsRequester,
            successBuilder: (context, data, isLoading) {
              return Visibility(
                visible: data.isNotEmpty,
                child: SizedBox(
                  height: 160,
                  child: Swiper(
                    itemBuilder: (context, index) {
                      return Padding(
                        padding: const EdgeInsets.symmetric(horizontal: 16),
                        child: InkWell(
                          onTap: () {
                            if (data[index].url != null) {
                              Utilities.lunchUrl(data[index].url!);
                            } else if (data[index].place != null) {
                              AutoRouter.of(context).push(PlaceDetailsRoute(id: data[index].place!.id!, isMyPlace: false));
                            } else {
                              AutoRouter.of(context).push(ImageZoomRoute(images: [data[index].img??''], position: index));
                            }
                          },
                          child: CachedImage(
                            zoomImage: false,
                            haveRadius: true,
                            borderRadius: BorderRadius.circular(10).r,
                            fit: BoxFit.fill,
                            url: data[index].img??'',
                          ),
                        ),
                      );
                    },
                    autoplay: true,
                    duration: 800,
                    itemCount: data.length,
                  ),
                ),
              );
            },
            failureBuilder: (context, error, callback) {
              return const Text(
                "Some thing went wrong please try again",
                style: AppTextStyle.s12_w600(
                  color: Colors.black,
                ),
              );
            },
            loadingBuilder: (context) {
              return BaseShimmerWidget(
                child: Container(
                  margin: const EdgeInsets.symmetric(horizontal: 16),
                  height: 160,
                  width: MediaQuery.of(context).size.width,
                  decoration: BoxDecoration(
                    color: context.colors.greyWhite,
                    borderRadius: BorderRadius.circular(10).r,
                    border: Border.all(color: context.colors.greyWhite)
                  ),
                ),
              );
            },
          ),
          Gaps.vGap14,
          RequesterConsumer(
            failureBuilder: (context, error, callback) {
              return Center(
                child: InkWell(
                  onTap: () => callback.call(),
                  child: Container(
                    decoration: BoxDecoration(
                      borderRadius: BorderRadius.circular(10).r,
                    ),
                    width: 100,
                    height: 100,
                    child: Text(
                      Translate.of(context).tryAgain,
                    ),
                  ),
                ),
              );
            },
            requester: controller.subCatsRequester,
            successBuilder: (context, data, isLoading) {
              return Expanded(
                child: GridView.builder(
                  padding: const EdgeInsets.symmetric(vertical: 10, horizontal: 15),
                  gridDelegate: const SliverGridDelegateWithFixedCrossAxisCount(
                    crossAxisCount: 3,
                    childAspectRatio: 1.1,
                    mainAxisSpacing: 10,
                    crossAxisSpacing: 10,
                  ),
                  itemCount: data.length,
                  itemBuilder: (context, index) {
                    return CatItemWidget(
                      cat: data[index],
                      onTap: () async {
                        bool? result = await AutoRouter.of(context).push(
                          CatsPlacesRoute(
                            id: data[index].id,
                            name: data[index].name ?? "",
                            isSubscribed: data[index].isFollow!,
                          ),
                        ) as bool?;
                        if (result != null) {
                          controller.getSubCats();
                        }
                      },
                    );
                  },
                ),
              );
            },
            loadingBuilder: (BuildContext context) {
              return Expanded(
                child: GridView.builder(
                  padding: const EdgeInsets.symmetric(vertical: 10, horizontal: 15),
                  gridDelegate: const SliverGridDelegateWithFixedCrossAxisCount(
                    crossAxisCount: 4,
                    childAspectRatio: 1,
                    mainAxisSpacing: 10,
                    crossAxisSpacing: 10,
                  ),
                  itemCount: 9,
                  itemBuilder: (context, index) {
                    return Container(
                      padding: const EdgeInsets.symmetric(horizontal: 3),
                      alignment: Alignment.center,
                      decoration: BoxDecoration(
                        border: Border.all(
                          color: context.colors.greyWhite,
                        ),
                        borderRadius: BorderRadius.circular(6),
                      ),
                      width: 90,
                      margin: const EdgeInsets.only(right: 10),
                      child: Column(
                        children: [
                          BaseShimmerWidget(
                            child: Container(
                              height: 40,
                              width: 55,
                              decoration: BoxDecoration(
                                borderRadius: BorderRadius.circular(10).r,
                                color: context.colors.greyWhite,
                              ),
                            ),
                          ),
                          Gaps.vGap10,
                          const TextShimmer(
                            lineWidthPercent: .1,
                          )
                        ],
                      ),
                    );
                  },
                ),
              );
            },
          ),
        ],
      ),
    );
  }
}
