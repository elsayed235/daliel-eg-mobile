part of 'home_imports.dart';

@RoutePage()
class Home extends StatefulWidget {
  final int initialIndex;

  const Home({super.key, required this.initialIndex});

  @override
  State<StatefulWidget> createState() => _HomeState();
}

class _HomeState extends State<Home> with TickerProviderStateMixin {
  late HomeController controller;

  @override
  void initState() {
    controller = HomeController(widget.initialIndex);
    controller.initBottomNav(context, this, widget.initialIndex);
    super.initState();
  }

  @override
  Widget build(BuildContext context) {
    return DefaultTabController(
      length: 4,
      child: WillPopScope(
        onWillPop: () => controller.onBackPressed(context),
        child: ObsValueConsumer<int>(
            observable: controller.homeTabsObs,
            builder: (context, value) {
              return Scaffold(
                extendBody: true,
                body: TabBarView(
                  controller: controller.tabController,
                  physics: const NeverScrollableScrollPhysics(),
                  children: controller.buildScreens(context),
                ),
                floatingActionButton: value == 0 ? const AddLocationButton() : null,
                floatingActionButtonLocation: FloatingActionButtonLocation.centerDocked,
                bottomNavigationBar: BuildHomePersistent(controller: controller),
              );
            }),
      ),
    );
  }
}
