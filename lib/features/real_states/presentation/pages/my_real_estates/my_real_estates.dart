part of 'my_real_estates_imports.dart';

@RoutePage(name: "MyRealEStateRouter")
class MyRealEState extends StatefulWidget {
  const MyRealEState({super.key});

  @override
  State<MyRealEState> createState() => _MyRealEStateState();
}

class _MyRealEStateState extends State<MyRealEState> {
  late MyRealEstateController controller;

  @override
  void initState() {
    controller = MyRealEstateController();
    super.initState();
  }

  @override
  Widget build(BuildContext context) {
    return WillPopScope(
      onWillPop: () async {

        return true;
      },
      child: Scaffold(
        floatingActionButton: InkWell(
          onTap: () async {
            await AutoRouter.of(context).push(const AddRealStateRoute());
            controller.myRealStateRequester.request();
          },
          child: Container(
            padding: const EdgeInsets.all(10),
            margin: EdgeInsetsDirectional.only(
              start: 70.w,
              end: 10.w,
              bottom: 10.h,
            ),
            decoration: BoxDecoration(
              color: context.colors.primary,
              shape: BoxShape.circle,
            ),
            child: AppIcon(
              AppIcons.plus,
              color: context.colors.white,
              size: 25,
            ),
          ),
        ),
        appBar: DefaultAppBar(
          title: Translate.of(context).myRealEstate,
          onPop: () => AutoRouter.of(context).push(
             Home(initialIndex: 3),
          ),
        ),
        body: RequesterConsumer(
          successBuilder: (context, data, isLoading) => Visibility(
            visible: data.isNotEmpty,
            replacement: Center(
              child: Padding(
                padding: const EdgeInsets.only(top: 250),
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.center,
                  children: [
                    Image.asset(
                      Res.emptyFolder,
                      height: 100,
                      width: 100,
                      color: context.colors.primary,
                    ),
                    Text(
                      Translate.of(context).no_data,
                      style: AppTextStyle.s16_w400(
                        color: context.colors.primary,
                      ),
                    ),
                  ],
                ),
              ),
            ),
            child: ListView.builder(
              itemCount: data.length,
              padding: const EdgeInsets.symmetric(horizontal: 10),
              physics: const BouncingScrollPhysics(),
              itemBuilder: (context, index) => RealEStateItemWidget(
                onTapEdit: () => controller.myRealStateRequester.request(),
                model: data[index],
                onTapDelete: () => controller.confirmDeleteRealEState(
                    data[index].id, true, context),
                isLastIndex: index == data.length - 1,
              ),
            ),
          ),
          requester: controller.myRealStateRequester,
          failureBuilder: (context, error, callback) {
            return Center(
              child: Column(
                children: [
                  Text(
                    Translate.of(context).error_BadRequest_Error,
                    style: AppTextStyle.s12_w400(
                      color: context.colors.black,
                    ),
                  ),
                  Gaps.vGap12,
                  InkWell(
                    onTap: () => callback.call(),
                    child: Text(
                      Translate.of(context).tryAgain,
                      style: AppTextStyle.s14_w500(
                        color: context.colors.primary,
                      ),
                    ),
                  )
                ],
              ),
            );
          },
          loadingBuilder: (BuildContext context) {
            return ListView.separated(
              itemCount: 3,
              physics: const BouncingScrollPhysics(),
              padding: const EdgeInsets.symmetric(horizontal: 20),
              itemBuilder: (context, index) => const PlaceItemShimmer(
                canFavourite: false,
              ),
              separatorBuilder: (context, index) => Gaps.vGap12,
            );
          },
        ),
      ),
    );
  }
}
