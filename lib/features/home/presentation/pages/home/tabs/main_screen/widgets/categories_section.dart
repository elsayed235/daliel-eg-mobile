part of 'main_screen_w_imports.dart';

class CategoriesSectionWidget extends StatelessWidget {
  final MainScreenController controller;

  const CategoriesSectionWidget({super.key, required this.controller});

  @override
  Widget build(BuildContext context) {
    return RequesterConsumer<List<CatModel>>(
      requester: controller.catsRequester,
      successBuilder: (BuildContext context, data, isLoading) {
        return GridView(
          padding: const EdgeInsets.fromLTRB(16,16,16,10),
          physics: const NeverScrollableScrollPhysics(),
          shrinkWrap: true,
          gridDelegate: const SliverGridDelegateWithFixedCrossAxisCount(
            crossAxisCount: 4,
            childAspectRatio: .87,
            mainAxisSpacing: 12,
            crossAxisSpacing: 12,
          ),
          children: [
            CatItemWidget(
              cat: const CatModel(
                id: 0,
                name: "بيع واشتري",
                img: Res.buySell,
              ),
              isLocalImg: true,
              onTap: () => AppSnackBar.showSimpleToast(msg: "قريباً", color: context.colors.primary),
            ),
            ...List.generate(data.take(6).length, (index) {
              return CatItemWidget(
                cat: data[index],
                onTap: () async {
                  var result = await AutoRouter.of(context).push(
                    SubCatsRoute(
                        id: data[index].id, name: data[index].name ?? "", isSubscribed: data[index].isFollow!),
                  );
                  if (result == true) {
                    controller.reCallData();
                  }
                },
              );
            }),
            _buildMoreItem(context)
          ],
        );
      },
      failureBuilder: (BuildContext context, BaseError error, void Function() callback) {
        return SizedBox(
          height: 90.h,
          child: Center(
            child: InkWell(
              onTap: () => callback.call(),
              child: Container(
                decoration: BoxDecoration(
                  borderRadius: BorderRadius.circular(10).r,
                ),
                height: 40,
                width: 55,
                child: Text(
                  Translate.of(context).tryAgain,
                ),
              ),
            ),
          ),
        );
      },
      loadingBuilder: (BuildContext context) {
        return SizedBox(
          height: 80,
          child: ListView.builder(
            padding: const EdgeInsets.symmetric(horizontal: 10),
            scrollDirection: Axis.horizontal,
            itemBuilder: (BuildContext context, int index) {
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
                  mainAxisSize: MainAxisSize.min,
                  crossAxisAlignment: CrossAxisAlignment.center,
                  children: [
                    BaseShimmerWidget(
                      child: Container(
                        height: 40,
                        width: 55,
                        decoration: BoxDecoration(
                          borderRadius: BorderRadius.circular(10).r,
                          color: Colors.white,
                        ),
                      ),
                    ),
                    Gaps.vGap10,
                    const FittedBox(
                      child: TextShimmer(
                        lineWidthPercent: .15,
                      ),
                    )
                  ],
                ),
              );
            },
            itemCount: 4,
          ),
        );
      },
    );
  }

  InkWell _buildMoreItem(BuildContext context) {
    return InkWell(
      onTap: () => AutoRouter.of(context).push(
        AllCatsRoute(cats: controller.catsRequester.state.asSuccess?.data ?? []),
      ),
      child: Column(
        children: [
          Container(
            alignment: Alignment.center,
            decoration: BoxDecoration(
              color: const Color(0xffF9FAFB),
              borderRadius: BorderRadius.circular(10),
            ),
            width: 90,
            height: 70,
            child: Icon(Icons.more_horiz_outlined, color: context.colors.textColor, size: 22),
          ),
          Gaps.vGap5,
          Text(
            "المزيد",
            style: AppTextStyle.s12_w500(
              color: context.colors.black,
            ),
          )
        ],
      ),
    );
  }
}
