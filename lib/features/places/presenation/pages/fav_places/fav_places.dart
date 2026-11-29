part of 'fav_profile_imports.dart';

/// Full-page favourites (opened from the profile).
@RoutePage(name: "FavPlacesRoute")
class FavPlaces extends StatefulWidget {
  const FavPlaces({super.key});

  @override
  State<FavPlaces> createState() => _FavPlacesState();
}

class _FavPlacesState extends State<FavPlaces> {
  late FavouritePLacesController controller;

  @override
  void initState() {
    controller = FavouritePLacesController();
    super.initState();
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(centerTitle: false, title: Text(Translate.of(context).favourites)),
      body: _FavBody(controller: controller, onBrowse: () => AutoRouter.of(context).maybePop()),
    );
  }
}

/// Favourites as a bottom-bar tab: no back arrow, room under the floating
/// bar, a sign-in prompt for guests, and a silent refresh every time the tab
/// is opened (it stays alive, so it would otherwise go stale).
class FavPlacesTab extends StatefulWidget {
  final VoidCallback onBrowse;

  /// Ticks every time the tab is opened from the bottom bar. Favourites are
  /// added on other screens, and this tab stays alive, so without a signal
  /// it kept showing the list it loaded the first time — usually empty.
  final ValueNotifier<int>? refreshTick;

  const FavPlacesTab({super.key, required this.onBrowse, this.refreshTick});

  @override
  State<FavPlacesTab> createState() => _FavPlacesTabState();
}

class _FavPlacesTabState extends State<FavPlacesTab> {
  FavouritePLacesController? _controller;
  bool _wasVisible = false;

  @override
  void initState() {
    super.initState();
    widget.refreshTick?.addListener(_reload);
  }

  @override
  void dispose() {
    widget.refreshTick?.removeListener(_reload);
    super.dispose();
  }

  void _reload() => _controller?.getFavouritePlaces();

  @override
  void didChangeDependencies() {
    super.didChangeDependencies();
    final visible = TickerMode.of(context);
    if (visible && !_wasVisible && _controller != null) _controller!.getFavouritePlaces();
    _wasVisible = visible;
  }

  @override
  Widget build(BuildContext context) {
    final colors = context.colors;
    final t = Translate.of(context);
    final auth = context.select<DeviceCubit, bool>((c) => c.state.model.auth);
    if (auth) _controller ??= FavouritePLacesController();
    return Scaffold(
      backgroundColor: colors.background,
      appBar: AppBar(
        automaticallyImplyLeading: false,
        centerTitle: false,
        title: Text(t.favourites, style: AppTextStyle.s24_w700(color: colors.ink)),
      ),
      body: !auth
          ? EmptyStateView(
              icon: AppIcons.heart,
              title: t.loginForContinue,
              message: t.fav_guest_msg,
              actionLabel: t.visLogin,
              onAction: () => AutoRouter.of(context).push(ProfileRoute(forLogin: true)),
            )
          : _FavBody(controller: _controller!, onBrowse: widget.onBrowse, bottomSpace: 110),
    );
  }
}

class _FavBody extends StatelessWidget {
  final FavouritePLacesController controller;
  final VoidCallback onBrowse;
  final double bottomSpace;

  const _FavBody({required this.controller, required this.onBrowse, this.bottomSpace = 0});

  @override
  Widget build(BuildContext context) {
    final colors = context.colors;
    return RefreshIndicator(
      color: colors.primary,
      onRefresh: controller.getFavouritePlaces,
      child: RequesterConsumer<List<PlaceModel>>(
        requester: controller.getFavPlacesRequester,
        // Used to print the raw exception text to users.
        failureBuilder: (context, error, callback) => ListView(
          children: [const SizedBox(height: 24), EmptyStateView.error(onRetry: callback)],
        ),
        loadingBuilder: (context) => ListView.separated(
          physics: const NeverScrollableScrollPhysics(),
          padding: const EdgeInsets.fromLTRB(16, 8, 16, 16),
          itemCount: 3,
          separatorBuilder: (_, __) => const SizedBox(height: 14),
          itemBuilder: (context, index) => const PlaceItemShimmer(allWidth: true),
        ),
        successBuilder: (context, data, isLoading) {
          if (data.isEmpty) {
            return ListView(
              physics: const AlwaysScrollableScrollPhysics(),
              children: [
                SizedBox(height: MediaQuery.sizeOf(context).height * 0.12),
                EmptyStateView(
                  icon: AppIcons.heart,
                  title: Translate.of(context).noFavouritePlaces,
                  actionLabel: Translate.of(context).browse_categories,
                  onAction: onBrowse,
                  actionIsText: true,
                ),
              ],
            );
          }
          return ListView.separated(
            physics: const AlwaysScrollableScrollPhysics(),
            padding: EdgeInsets.fromLTRB(16, 8, 16, 32 + bottomSpace),
            itemCount: data.length,
            separatorBuilder: (_, __) => const SizedBox(height: 14),
            itemBuilder: (context, index) => PlaceItemWidget(
              key: ValueKey(data[index].id),
              model: data[index],
              isMyPlace: false,
              onTap: () => controller.removeFavourite(data[index], context),
              onRecallData: controller.getFavouritePlaces,
            ),
          );
        },
      ),
    );
  }
}
