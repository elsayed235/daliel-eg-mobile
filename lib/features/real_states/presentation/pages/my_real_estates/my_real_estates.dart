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

  Future<void> _add() async {
    await AutoRouter.of(context).push(const AddRealStateRoute());
    controller.myRealStateRequester.request();
  }

  @override
  Widget build(BuildContext context) {
    return WillPopScope(
      onWillPop: () async {

        return true;
      },
      child: Scaffold(
        // The empty view has its own "add" button; the round one appears
        // once there is at least one property.
        floatingActionButton: StreamBuilder<Object?>(
          stream: controller.myRealStateRequester.stream,
          builder: (context, _) {
            final has = controller.myRealStateRequester.data?.isNotEmpty ?? false;
            return AnimatedScale(
              scale: has ? 1 : 0,
              duration: const Duration(milliseconds: 200),
              curve: Curves.easeOutBack,
              child: InkWell(
                customBorder: const CircleBorder(),
                onTap: !has ? null : _add,
                child: Container(
                  padding: const EdgeInsets.all(14),
                  margin: EdgeInsetsDirectional.only(start: 70.w, end: 10.w, bottom: 10.h),
                  decoration: BoxDecoration(color: context.colors.primary, shape: BoxShape.circle),
                  child: AppIcon(AppIcons.plus, color: context.colors.white, size: 26),
                ),
              ),
            );
          },
        ),
        appBar: DefaultAppBar(
          title: Translate.of(context).myRealEstate,
          onPop: () => AutoRouter.of(context).push(
             Home(initialIndex: 4),
          ),
        ),
        body: RequesterConsumer(
          successBuilder: (context, data, isLoading) => Visibility(
            visible: data.isNotEmpty,
            replacement: EmptyStateView(
              icon: AppIcons.building,
              title: Translate.of(context).no_real_estates,
              actionLabel: Translate.of(context).add_real_estate_cta,
              onAction: _add,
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
          failureBuilder: (context, error, callback) => EmptyStateView.error(onRetry: callback),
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
