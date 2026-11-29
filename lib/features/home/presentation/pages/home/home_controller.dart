part of 'home_imports.dart';

enum MainScreenViews { main, maps }

class HomeController {
  final ObsValue<bool> termsObs = ObsValue<bool>.withInit(false);
  final ObsValue<int> homeTabsObs = ObsValue<int>.withInit(0);
  final ObsValue<MainScreenViews> mainScreenView = ObsValue<MainScreenViews>.withInit(MainScreenViews.main);

  /// Whether the floating bar is on screen. It slides away while the user
  /// scrolls down through content and comes back the moment they scroll up.
  final ObsValue<bool> navVisibleObs = ObsValue<bool>.withInit(true);

  void setNavVisible(bool visible) {
    if (navVisibleObs.getValue() != visible) navVisibleObs.setValue(visible);
  }

  /// Shared by the home tab and the map tab so places load once.
  final MainScreenController mainController = MainScreenController();

  final BaseBloc<String> bloc = BaseBloc<String>();
  late bool hideNavBar;
  late TabController tabController;
  DateTime? conTime;
  String release = "";

  void checkForUpdate() async {
    final newVersion = NewVersionPlus(
      androidId: "ta.daleel.masr.eg",
      iOSId: 'daliel.masr.eg',
      iOSAppStoreCountry: "eg",
      androidPlayStoreCountry: 'eg', // Set the country code to 'eg' for Egypt
    );
    final status = await newVersion.getVersionStatus();
    if (status != null && status.canUpdate) {
      // showCustomUpdateDialog(
      //   persistentTabController.index,
      //   context,
      //   status,
      //   newVersion,
      // );
    }
  }

  void initBottomNav(BuildContext context, TickerProvider ticker, int index) {
    tabController = TabController(
      length: 5,
      vsync: ticker,
      initialIndex: index,
    );
  }

  /// Index of the favourites tab in [buildScreens].
  static const int favouritesTab = 2;

  /// Bumped every time the user opens the favourites tab, so the list reloads
  /// instead of showing whatever it fetched the first time it was built.
  /// Favourites are added from other screens, so going back to a tab that is
  /// still alive used to show a stale (often empty) list until a pull to
  /// refresh.
  final ValueNotifier<int> favouritesTick = ValueNotifier<int>(0);

  void animateTabsPages(int index) {
    // Every tab starts with the bar on screen: the user must always be able
    // to leave the tab they just landed on.
    setNavVisible(true);
    if (index == favouritesTab) favouritesTick.value++;
    if (index != homeTabsObs.getValue()) {
      homeTabsObs.setValue(index);
      tabController.animateTo(index, duration: const Duration(milliseconds: 200), curve: Curves.easeInOut);
    }
  }

  void showCustomUpdateDialog(int homeIndex, BuildContext context, VersionStatus status, NewVersionPlus newVersion) {
    if (homeIndex != 0) return;
    showDialog(
      barrierDismissible: false,
      context: context,
      builder: (context) {
        return UpdateAppDialog(
          newVersion: newVersion,
          status: status,
        );
      },
    );
  }

  HomeController(int initialIndex) {
    hideNavBar = false;
    checkForUpdate();
    Future.delayed(
      const Duration(milliseconds: 200),
      () => DeepLinkService.instance.initUniLinks(),
    );
  }

  List<Widget> buildScreens(BuildContext context) {
    return [
      MainScreen(controller: this),
      MapTab(controller: this),
      FavPlacesTab(onBrowse: () => animateTabsPages(0), refreshTick: favouritesTick),
      const Offers(),
      const Profile(),
    ];
  }

  Future<bool> onBackPressed(BuildContext context) async {
    // Any other tab: back goes to Home first, then the double-tap-to-exit.
    if (homeTabsObs.getValue() != 0) {
      animateTabsPages(0);
      return false;
    }
    DateTime now = DateTime.now();
    if (conTime == null || now.difference(conTime!) > const Duration(seconds: 2)) {
      conTime = now;
      AppSnackBar.showSnakeBar(
        Translate.of(context).tapAgainToExit,
        color: Colors.black.withOpacity(.85),
        textColor: Colors.white,
      );
      return Future.value(false);
    }
    conTime = null;
    SystemNavigator.pop();
    return Future.value(true);
  }

  Future<bool> confirmQuitApp(BuildContext context) async {
    showDialog(
      context: context,
      builder: (context) => AlertDialog(
        title: Text(
          Translate.of(context).quit_app,
          style: AppTextStyle.s14_w500(color: context.colors.black),
        ),
        alignment: Alignment.center,
        actionsAlignment: MainAxisAlignment.center,
        actions: [
          TextButton(
            onPressed: () async => await SystemNavigator.pop(),
            child: Text(
              Translate.of(context).yes,
              style: AppTextStyle.s12_w300(color: context.colors.white),
            ),
          ),
          TextButton(
            child: Text(
              Translate.of(context).no,
              style: AppTextStyle.s12_w300(color: context.colors.white),
            ),
            onPressed: () => Navigator.of(context).pop(),
          ),
        ],
      ),
    );
    return true;
  }

  Future<bool> showExitConfirmationDialog(BuildContext context) async {
    return (await showDialog(
          context: context,
          builder: (context) => AlertDialog(
            title: Text(Translate.of(context).quit_app),
            actions: [
              TextButton(
                onPressed: () async => await SystemNavigator.pop(),
                child: Text(Translate.of(context).yes),
              ),
              TextButton(
                child: Text(Translate.of(context).no),
                onPressed: () => Navigator.of(context).pop(),
              ),
            ],
          ),
        )) ??
        false;
  }

  List<Map<String, dynamic>> tabsData(bool auth) => [
        {
          "icon": AppIcons.home,
          "title": Translate.s.tab_home,
        },
        {
          "icon": AppIcons.map,
          "title": Translate.s.tab_map,
        },
          // {
          //   "icon": Res.shop,
          //   "title": "إعلاناتي",
          // },
        {
          "icon": AppIcons.heart,
          "title": Translate.s.tab_favourites,
        },
        {
          "icon": AppIcons.offer,
          "title": Translate.s.tab_offers,
        },
        {
          "icon": AppIcons.person,
          "title": auth ? Translate.s.tab_profile : Translate.s.tab_login,
        }
      ];
}
