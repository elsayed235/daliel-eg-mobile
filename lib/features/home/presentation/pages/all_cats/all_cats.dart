part of 'all_cats_imports.dart';

@RoutePage(name: "AllCatsRoute")
class AllCats extends StatefulWidget {
  final List<CatModel> cats;

  const AllCats({super.key, required this.cats});

  @override
  State<AllCats> createState() => _AllCatsState();
}

class _AllCatsState extends State<AllCats> {
  final AllCatsController controller = AllCatsController();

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
          Translate.of(context).popularCats,
          style: const AppTextStyle.s14_w500(color: Colors.black),
        ),
      ),
      body: RequesterConsumer(
        requester: controller.catsRequester,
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
        successBuilder: (context, data, isLoading) => GridView.builder(
          padding: const EdgeInsets.symmetric(vertical: 10, horizontal: 15),
          gridDelegate: const SliverGridDelegateWithFixedCrossAxisCount(
            crossAxisCount: 3,
            childAspectRatio: 1.1,
            mainAxisSpacing: 10,
            crossAxisSpacing: 10,
          ),
          itemCount: widget.cats.length,
          itemBuilder: (context, index) {
            return CatItemWidget(
              cat: widget.cats[index],
              onTap: () => controller.onTabOnCategory(
                data[index].type??1,
                data,
                context,
                index,
              ),
            );
          },
        ),
        loadingBuilder: (BuildContext context) {
          return GridView.builder(
            padding: const EdgeInsets.symmetric(vertical: 10, horizontal: 15),
            gridDelegate: const SliverGridDelegateWithFixedCrossAxisCount(
              crossAxisCount: 3,
              childAspectRatio: 1,
              mainAxisSpacing: 10,
              crossAxisSpacing: 10,
            ),
            itemCount: 15,
            itemBuilder: (context, index) {
              return Container(
                padding: const EdgeInsets.symmetric(horizontal: 3, vertical: 5),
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
                  crossAxisAlignment: CrossAxisAlignment.center,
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
                    const Center(
                      child: TextShimmer(
                        lineWidthPercent: .1,
                      ),
                    )
                  ],
                ),
              );
            },
          );
        },
      ),
    );
  }
}
