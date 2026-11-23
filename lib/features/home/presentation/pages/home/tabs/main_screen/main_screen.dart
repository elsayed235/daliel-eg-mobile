part of 'main_screen_imports.dart';

class MainScreen extends StatefulWidget {
  final HomeController controller;

  const MainScreen({super.key, required this.controller});

  @override
  State<MainScreen> createState() => _MainScreenState();
}

class _MainScreenState extends State<MainScreen> {
  late MainScreenController controller;

  @override
  void initState() {
    controller = MainScreenController();
    super.initState();
  }

  @override
  Widget build(BuildContext context) {
    return ObsValueConsumer<MainScreenViews>(
      observable: widget.controller.mainScreenView,
      builder: (context, data) {
        return Scaffold(
          appBar: _buildAppBar(context, data),
          body: RefreshIndicator(
            onRefresh: () async => controller.reCallData(),
            child: ObsValueConsumer(
              observable: widget.controller.mainScreenView,
              builder: (context, value) {
                return Visibility(
                  visible: value == MainScreenViews.main,
                  replacement: MapViewWidget(controller: controller),
                  child: ListView(
                    padding: const EdgeInsets.symmetric(vertical: 10),
                    controller: controller.scrollController,
                    children: [
                      AdsSliderWidget(controller: controller),
                      CategoriesSectionWidget(controller: controller),
                      const BuyAndSellHomeButton(),
                      HotDealsSection(
                        controller: controller,
                        onSeaAllPressed: () => widget.controller.animateTabsPages(2),
                      ),
                      HomeSectionWidget(type: PlacesViewTypes.special, controller: controller),
                      Gaps.vGap8,
                      HomeSectionWidget(
                        haveSeeAll: false,
                        type: PlacesViewTypes.nearby,
                        controller: controller,
                      ),
                      Gaps.vGap8,
                      HomeSectionWidget(type: PlacesViewTypes.latest, controller: controller),
                      const SizedBox(height: 100)
                    ],
                  ),
                );
              },
            ),
          ),
        );
      },
    );
  }

  AppBar _buildAppBar(BuildContext context, MainScreenViews data) {
    return AppBar(
      toolbarHeight: 110,
      elevation: 0,
      leadingWidth: 0,
      leading: Gaps.empty,
      title: Padding(
        padding: const EdgeInsets.only(top: 16, bottom: 0),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          mainAxisAlignment: MainAxisAlignment.start,
          children: [
            Row(
              children: [
                Expanded(
                  child: Text(
                    Translate.s.home,
                    style: AppTextStyle.s18_w600(color: context.colors.black),
                  ),
                ),
                // Badge(
                //   backgroundColor: Colors.red[600],
                //   label: const Text("2"),
                //   alignment: AlignmentDirectional.topStart,
                //   offset: const Offset(-8, 5),
                //   child: IconButton(
                //     onPressed: () {
                //       auto_route.AutoRouter.of(context).push(const NotificationsRoute());
                //     },
                //     icon: SvgPicture.asset(Res.notification, height: 23,)
                //   ),
                // ),
              ],
            ),
            Gaps.vGap8,
            SearchFieldsWidget(controller: controller, mainScreenView: data),
          ],
        ),
      ),
      flexibleSpace: Container(
        decoration: const BoxDecoration(
            gradient: LinearGradient(
          begin: Alignment.topCenter,
          end: Alignment.bottomCenter,
          colors: [
            Color(0xffDFF4F4),
            Color(0xffFFFFFF),
          ],
        )),
      ),
    );
  }
}
