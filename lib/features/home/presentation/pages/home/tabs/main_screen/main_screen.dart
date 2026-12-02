part of 'main_screen_imports.dart';

class MainScreen extends StatefulWidget {
  final HomeController controller;

  const MainScreen({super.key, required this.controller});

  @override
  State<MainScreen> createState() => _MainScreenState();
}

class _MainScreenState extends State<MainScreen> with AutomaticKeepAliveClientMixin {
  late MainScreenController controller;

  /// Location the place sections were last loaded for.
  CurrentLocState? _loadedFor;

  StreamSubscription<DeviceState>? _langSub;

  @override
  void initState() {
    controller = widget.controller.mainController;
    _loadedFor = context.read<CurrentLocCubit>().state;
    final device = context.read<DeviceCubit>();
    var lang = device.state.model.locale.languageCode;
    // Home stays alive across tabs, so it must reload itself when the
    // language changes instead of keeping the old-language data.
    _langSub = device.stream.listen((state) {
      final newLang = state.model.locale.languageCode;
      if (newLang == lang) return;
      lang = newLang;
      controller.reloadForLanguage();
    });
    super.initState();
  }

  @override
  void dispose() {
    _langSub?.cancel();
    super.dispose();
  }

  // Keep home alive when switching bottom tabs (no reload / scroll reset).
  @override
  bool get wantKeepAlive => true;

  /// GPS usually resolves after home has already loaded from the last known
  /// location. Refresh place sections only when the user really moved.
  void _onLocationChanged(BuildContext context, CurrentLocState state) {
    final previous = _loadedFor;
    if (previous == null || CurrentLocCubit.distanceKm(previous, state) > 0.5) {
      _loadedFor = state;
      controller.refreshPlaces();
    }
  }

  @override
  Widget build(BuildContext context) {
    super.build(context);
    final colors = context.colors;
    return BlocListener<CurrentLocCubit, CurrentLocState>(
      listener: _onLocationChanged,
      child: AnnotatedRegion<SystemUiOverlayStyle>(
        value: (Theme.of(context).brightness == Brightness.dark ? SystemUiOverlayStyle.light : SystemUiOverlayStyle.dark)
          .copyWith(statusBarColor: Colors.transparent, systemNavigationBarColor: Colors.transparent),
        child: Scaffold(
          backgroundColor: colors.background,
          body: ObsValueConsumer<MainScreenViews>(
            observable: widget.controller.mainScreenView,
            builder: (context, view) {
              if (view == MainScreenViews.maps) {
                return SafeArea(child: MapViewWidget(controller: controller));
              }
              // Top SafeArea so the pinned search bar stops under the status bar
              // instead of sliding beneath it.
              return SafeArea(
                bottom: false,
                // Pull-to-refresh shows the app logo (not the default spinner).
                child: CustomScrollView(
                  controller: controller.scrollController,
                  physics: const AlwaysScrollableScrollPhysics(parent: BouncingScrollPhysics()),
                  slivers: [
                    LogoRefreshControl(onRefresh: controller.reCallData),
                    // 1. Value proposition + greeting
                    const SliverToBoxAdapter(child: HomeHeader()),
                    // 2. Search is the #1 intent in a directory → always visible
                    SliverPersistentHeader(pinned: true, delegate: HomeSearchBarDelegate(background: colors.background)),
                    // 2b. Dashboard banners: the slim strip and the poster
                    // carousel, both from NewListAds.
                    SliverToBoxAdapter(child: HomePromoSection(controller: controller)),
                    // 3. Categories: one row of chips
                    SliverPersistentHeader(
                      pinned: true,
                      delegate: CategoriesPinnedDelegate(controller: controller, background: colors.background),
                    ),
                    // 3b. Buy & sell: the marketplace entry, right after the
                    // categories so browsing and selling are both one tap away.
                    const SliverToBoxAdapter(child: BuySellEntryCard()),
                    // 4. Hero: best nearby place with distance, rating, mini map
                    SliverToBoxAdapter(child: RecommendedPlaceSection(controller: controller)),
                    // 5. Offers (urgency / marketing)
                    SliverToBoxAdapter(
                      child: HotDealsSection(
                        controller: controller,
                        onSeaAllPressed: () => widget.controller.animateTabsPages(3),
                      ),
                    ),
                    // 6. Featured places (paid placement)
                    SliverToBoxAdapter(
                      child: HomeSectionWidget(type: PlacesViewTypes.special, controller: controller),
                    ),
                    // 7. Places around you. "See all" was switched off here
                    // even though the row is usually the longest on the page;
                    // it now follows the same rule as every other section.
                    SliverToBoxAdapter(
                      child: HomeSectionWidget(
                        type: PlacesViewTypes.nearby,
                        controller: controller,
                      ),
                    ),
                    // 8. Supply-side growth: invite businesses to list
                    const SliverToBoxAdapter(child: AddBusinessBanner()),
                    // 9. Freshness: newest places
                    SliverToBoxAdapter(
                      child: HomeSectionWidget(type: PlacesViewTypes.latest, controller: controller),
                    ),
                    // Room for the floating bottom bar + FAB.
                    SliverToBoxAdapter(child: SizedBox(height: BuildHomePersistent.reservedSpace(context))),
                  ],
                ),
              );
            },
          ),
        ),
      ),
    );
  }
}
