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
  void dispose() {
    controller.mainController.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    return DefaultTabController(
      length: 5,
      child: PopScope(
        canPop: false,
        onPopInvokedWithResult: (didPop, _) {
          if (!didPop) controller.onBackPressed(context);
        },
        child: ObsValueConsumer<int>(
            observable: controller.homeTabsObs,
            builder: (context, value) {
              return Scaffold(
                extendBody: true,
                // The floating bar stays put (the keyboard covers it) instead of
                // riding above the keyboard; inner screens resize themselves.
                resizeToAvoidBottomInset: false,
                // Fade-through between tabs. TabBarView.animateTo slid through
                // every tab in between (e.g. Home → Profile passed 2 screens).
                body: FadeIndexedStack(
                  index: value,
                  children: controller.buildScreens(context),
                ),
                bottomNavigationBar: BuildHomePersistent(controller: controller),
              );
            }),
      ),
    );
  }
}
