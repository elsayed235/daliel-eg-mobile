part of 'place_details_w_imports.dart';

/// Collapsing photo header → identity (name, category, rating) → quick
/// actions (call / WhatsApp / directions / rate) → tabs.
class PlaceDetailsSuccessStateView extends StatelessWidget {
  final PlaceModel model;
  final PlaceDetailsController controller;
  final int id;
  final bool isMyPlace;

  const PlaceDetailsSuccessStateView({
    super.key,
    required this.model,
    required this.controller,
    required this.id,
    required this.isMyPlace,
  });

  static const double _expanded = 340;

  @override
  Widget build(BuildContext context) {
    final colors = context.colors;
    return CustomScrollView(
      controller: controller.scrollController,
      physics: const BouncingScrollPhysics(parent: AlwaysScrollableScrollPhysics()),
      slivers: [
        ObsValueConsumer<bool>(
          observable: controller.appBarBgObs,
          builder: (context, collapsed) => SliverAppBar(
            pinned: true,
            stretch: true,
            // No photo: the header shrinks to a plain bar instead of a tall
            // empty frame. The dashboard can add a real photo later.
            expandedHeight: model.hasImage ? _expanded : kToolbarHeight + 8,
            backgroundColor: colors.surface,
            surfaceTintColor: Colors.transparent,
            automaticallyImplyLeading: false,
            systemOverlayStyle: collapsed && Theme.of(context).brightness != Brightness.dark
                ? SystemUiOverlayStyle.dark
                : SystemUiOverlayStyle.light,
            titleSpacing: 0,
            leading: Padding(
              padding: const EdgeInsetsDirectional.only(start: 8),
              child: _CircleAction(
                icon: AppIcons.back,
                label: Translate.of(context).back,
                flat: collapsed,
                onTap: () => AutoRouter.of(context).pop(true),
              ),
            ),
            title: AnimatedOpacity(
              opacity: collapsed ? 1 : 0,
              duration: const Duration(milliseconds: 180),
              child: Text(
                model.name,
                maxLines: 1,
                overflow: TextOverflow.ellipsis,
                style: AppTextStyle.s16_w700(color: colors.ink),
              ),
            ),
            actions: [
              _CircleAction(
                icon: AppIcons.share,
                label: Translate.of(context).share,
                flat: collapsed,
                onTap: () => ContactActions.sharePlace(
                  name: model.name,
                  phone: _primaryPhone(model),
                  address: model.address,
                  lat: model.lat,
                  lng: model.lng,
                ),
              ),
              const SizedBox(width: 8),
              RequesterConsumer<PlaceModel>(
                requester: controller.getPlacesByIdRequester,
                loadingBuilder: (_) => const SizedBox.shrink(),
                failureBuilder: (_, __, ___) => const SizedBox.shrink(),
                successBuilder: (context, data, _) => _CircleAction(
                  icon: data.isFav ? AppIcons.heartFill : AppIcons.heart,
                  iconColor: data.isFav ? const Color(0xFFE75F10) : null,
                  label: data.isFav ? Translate.of(context).itemDeletedFromFav : Translate.of(context).itemAddedToFav,
                  flat: collapsed,
                  onTap: () {
                    HapticFeedback.lightImpact();
                    controller.addToFavourites(data.id!, context, data.isFav);
                  },
                ),
              ),
              const SizedBox(width: 8),
            ],
            flexibleSpace: !model.hasImage
                ? null
                : FlexibleSpaceBar(
              stretchModes: const [StretchMode.zoomBackground],
              background: GestureDetector(
                onTap: () {
                  if ((model.img ?? '').isNotEmpty) {
                    AutoRouter.of(context).push(ImageZoomRoute(images: [model.img!], position: 0));
                  }
                },
                child: Stack(
                  fit: StackFit.expand,
                  children: [
                    CachedImage(
                      url: model.img ?? '',
                      fit: BoxFit.cover,
                      haveRadius: false,
                      bgColor: colors.primarySoft,
                      placeHolder: AppIcon(AppIcons.store, size: 64, color: colors.primary.withOpacity(0.45)),
                    ),
                    const DecoratedBox(
                      decoration: BoxDecoration(
                        gradient: LinearGradient(
                          begin: Alignment.topCenter,
                          end: Alignment.bottomCenter,
                          // Only a soft top shade so the white header buttons and status
                          // bar stay readable on bright photos.
                          stops: [0, 0.3],
                          colors: [Color(0x59000000), Color(0x00000000)],
                        ),
                      ),
                    ),
                  ],
                ),
              ),
            ),
            // Rounded "sheet" edge that the content appears to slide out of.
            bottom: PreferredSize(
              preferredSize: const Size.fromHeight(20),
              child: Container(
                height: 20,
                decoration: BoxDecoration(
                  color: colors.background,
                  borderRadius: const BorderRadius.vertical(top: Radius.circular(24)),
                ),
              ),
            ),
          ),
        ),
        SliverToBoxAdapter(child: PlaceDetailsHeader(controller: controller)),
        // The products tab only exists once the place actually has listings,
        // so a place that sells nothing does not get an empty tab.
        SliverToBoxAdapter(
          // The requester is created only once the place id is known, so
          // until then the tab bar is drawn without the products tab. Passing
          // a null bloc to BlocBuilder would send it looking up the tree and
          // throw, since this one is not provided there.
          child: controller.placeProductsRequester == null
              ? TabBarWidget(businessDetailsController: controller)
              : BlocBuilder<GetPlaceProductsRequester,
                  RequesterState<List<ProductDetailsModel>>>(
                  bloc: controller.placeProductsRequester,
                  builder: (context, state) => TabBarWidget(
                    businessDetailsController: controller,
                    showProducts: _hasProducts,
                  ),
                ),
        ),
        SliverToBoxAdapter(
          child: ObsValueConsumer<int>(
            observable: controller.tabObs,
            builder: (context, tab) => Padding(
              padding: const EdgeInsets.only(bottom: 32),
              child: AnimatedSwitcher(
                duration: const Duration(milliseconds: 220),
                switchInCurve: Curves.easeOut,
                transitionBuilder: (child, animation) => FadeTransition(
                  opacity: animation,
                  child: SlideTransition(
                    position: Tween(begin: const Offset(0, 0.02), end: Offset.zero).animate(animation),
                    child: child,
                  ),
                ),
                child: KeyedSubtree(
                  key: ValueKey(tab),
                  child: _children()[tab.clamp(0, _children().length - 1)],
                ),
              ),
            ),
          ),
        ),
      ],
    );
  }

  bool get _hasProducts => (controller.placeProductsRequester?.data ?? const []).isNotEmpty;

  List<Widget> _children() {
    return [
      Details(model: model, controller: controller),
      Reviews(comments: model.listComment ?? [], controller: controller, placeId: id, model: model),
      Services(controller: controller),
      if (_hasProducts) PlaceProductsTab(requester: controller.placeProductsRequester!),
    ];
  }
}

/// First usable phone number of a place (phone, then the numbers list).
String? _primaryPhone(PlaceModel m) {
  if (ContactActions.isValidPhone(m.phone)) return m.phone;
  for (final p in m.phoneNumbers ?? const <String>[]) {
    if (ContactActions.isValidPhone(p)) return p;
  }
  return null;
}

String? _whatsAppNumber(PlaceModel m) =>
    ContactActions.isValidPhone(m.whatsUp) ? m.whatsUp : null;

/// Round header button: white disc over the photo, flat when collapsed.
class _CircleAction extends StatelessWidget {
  final String icon;
  final String label;
  final VoidCallback onTap;
  final bool flat;
  final Color? iconColor;

  const _CircleAction({required this.icon, required this.label, required this.onTap, this.flat = false, this.iconColor});

  @override
  Widget build(BuildContext context) {
    final colors = context.colors;
    return Center(
      child: Semantics(
        button: true,
        label: label,
        child: Material(
          color: flat ? colors.background : Colors.white.withOpacity(0.92),
          shape: const CircleBorder(),
          child: InkWell(
            customBorder: const CircleBorder(),
            onTap: onTap,
            child: SizedBox(
              width: 40,
              height: 40,
              child: AppIcon(icon, size: 21, color: iconColor ?? colors.ink),
            ),
          ),
        ),
      ),
    );
  }
}
