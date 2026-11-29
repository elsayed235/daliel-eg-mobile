import 'dart:ui' as ui;

import 'package:auto_route/auto_route.dart';
import 'package:flutter/material.dart';
import 'package:flutter/services.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:flutter_svg/flutter_svg.dart';
import 'package:flutter_tdd/core/bloc/device_cubit/device_cubit.dart';
import 'package:flutter_tdd/core/constants/map_style.dart';
import 'package:flutter_tdd/core/widgets/sections/empty_state_view.dart';
import 'package:flutter_tdd/features/places/presenation/widgets/place_item_shimmer.dart';
import 'package:flutter_tdd/features/places/presenation/widgets/place_item_widget.dart';
import 'package:flutter_tdd/core/helpers/contact_actions.dart';
import 'package:flutter_tdd/core/localization/translate.dart';
import 'package:flutter_tdd/core/requester/requester.dart';
import 'package:flutter_tdd/core/requester/state/requester_state.dart';
import 'package:flutter_tdd/core/routes/router_imports.gr.dart';
import 'package:flutter_tdd/core/theme/colors/colors_extension.dart';
import 'package:flutter_tdd/core/theme/text/app_text_style.dart';
import 'package:flutter_tdd/core/theme/themes/app_theme.dart';
import 'package:flutter_tdd/core/widgets/CachedImage.dart';
import 'package:flutter_tdd/core/widgets/app_icon.dart';
import 'package:flutter_tdd/core/widgets/sections/pressable_scale.dart';
import 'package:flutter_tdd/core/widgets/shimmers/base_shimmer_widget.dart';
import 'package:flutter_tdd/features/auth/presentation/manager/current_loc_cubit/current_loc_cubit.dart';
import 'package:flutter_tdd/features/home/data/models/cat_model/cat_model.dart';
import 'package:flutter_tdd/features/home/data/models/place_model/place_model.dart';
import 'package:flutter_tdd/features/home/presentation/pages/home/tabs/main_screen/main_screen_imports.dart';
import 'package:flutter_tdd/features/home/presentation/pages/home/widgets/home_w_imports.dart';
import 'package:google_maps_flutter/google_maps_flutter.dart';

typedef _PlacesState = RequesterState<List<PlaceModel>>;

/// Explore map: full-screen map of nearby places with a search pill and
/// category chips on top and a swipeable card carousel at the bottom that
/// stays in sync with the markers.
///
/// Opens instantly: the camera starts at the last known location and the
/// places come from the home controller (already loaded), so there is no
/// blocking spinner; only the carousel shows a skeleton while loading.
class ExploreMap extends StatefulWidget {
  final MainScreenController controller;

  const ExploreMap({super.key, required this.controller});

  @override
  State<ExploreMap> createState() => _ExploreMapState();
}

class _ExploreMapState extends State<ExploreMap> with AutomaticKeepAliveClientMixin {
  static const double _cardHeight = 124;

  GoogleMapController? _map;
  final PageController _pager = PageController(viewportFraction: 0.86);

  /// Marker bitmaps, drawn on demand and cached: one per category icon, plus
  /// the labelled "selected" variant per place.
  final Map<String, _MarkerBitmap> _bitmaps = {};
  final Set<String> _drawing = {};
  int? _catId;
  int _selected = 0;
  /// List mode swaps the map for a plain vertical list of the same places.
  bool _listMode = false;

  /// The map fades in only after its style is applied, so the first tiles
  /// never show default (or stale cached) colours.
  bool _mapReady = false;

  @override
  bool get wantKeepAlive => true;

  @override
  void dispose() {
    _pager.dispose();
    _map?.dispose();
    super.dispose();
  }

  // ---------------------------------------------------------------- markers

  static String _iconFor(PlaceModel p) =>
      CategoryIcons.forName(p.catName) ?? CategoryIcons.forName(p.subCatName) ?? AppIcons.store;

  static String _key(PlaceModel p, bool selected) => selected ? "sel|${p.id}|${p.name}" : "pin|${_iconFor(p)}";

  /// Draws any bitmap the current markers need that isn't cached yet.
  void _ensureBitmaps(List<PlaceModel> places) {
    final needed = <String, (PlaceModel, bool)>{};
    for (var i = 0; i < places.length; i++) {
      final sel = i == _selected;
      final k = _key(places[i], sel);
      if (!_bitmaps.containsKey(k) && !_drawing.contains(k)) needed[k] = (places[i], sel);
      // Pre-draw the normal pin too so deselecting never flashes.
      final n = _key(places[i], false);
      if (!_bitmaps.containsKey(n) && !_drawing.contains(n)) needed[n] = (places[i], false);
    }
    if (needed.isEmpty) return;
    _drawing.addAll(needed.keys);
    final colors = context.colors;
    final dpr = MediaQuery.devicePixelRatioOf(context);
    Future.wait(needed.entries.map((e) async {
      final (place, sel) = e.value;
      final bmp = await _MarkerPainter.draw(
        asset: _iconFor(place),
        dpr: dpr,
        selected: sel,
        label: sel ? place.name : null,
        brand: colors.primary,
        ink: colors.ink,
      );
      return MapEntry(e.key, bmp);
    })).then((entries) {
      if (!mounted) return;
      setState(() {
        _bitmaps.addEntries(entries);
        _drawing.removeAll(needed.keys);
      });
    });
  }

  static LatLng? _latLng(PlaceModel p) {
    final lat = double.tryParse(p.lat ?? '');
    final lng = double.tryParse(p.lng ?? '');
    if (lat == null || lng == null || (lat == 0 && lng == 0)) return null;
    return LatLng(lat, lng);
  }

  List<PlaceModel> _visible(List<PlaceModel> all) =>
      all.where((p) => _latLng(p) != null && (_catId == null || p.catId == _catId)).toList();

  Set<Marker> _markers(List<PlaceModel> places) {
    WidgetsBinding.instance.addPostFrameCallback((_) {
      if (mounted) _ensureBitmaps(places);
    });
    final markers = <Marker>{};
    for (var i = 0; i < places.length; i++) {
      final sel = i == _selected;
      // Fall back to the plain pin while the labelled one is being drawn.
      final bmp = _bitmaps[_key(places[i], sel)] ?? _bitmaps[_key(places[i], false)];
      if (bmp == null) continue;
      markers.add(Marker(
        markerId: MarkerId("place-${places[i].id ?? i}"),
        position: _latLng(places[i])!,
        icon: bmp.descriptor,
        anchor: bmp.anchor,
        zIndexInt: sel ? 2 : 1,
        onTap: () => _select(i, fromMarker: true, places: places),
      ));
    }
    return markers;
  }

  // -------------------------------------------------------------- actions

  void _select(int index, {required List<PlaceModel> places, bool fromMarker = false}) {
    if (index < 0 || index >= places.length) return;
    HapticFeedback.selectionClick();
    setState(() => _selected = index);
    final target = _latLng(places[index]);
    if (target != null) _map?.animateCamera(CameraUpdate.newLatLng(target));
    if (fromMarker && _pager.hasClients) {
      _pager.animateToPage(index, duration: const Duration(milliseconds: 320), curve: Curves.easeOutCubic);
    }
  }

  void _setCategory(int? id) {
    if (_catId == id) return;
    HapticFeedback.selectionClick();
    setState(() {
      _catId = id;
      _selected = 0;
    });
    if (_pager.hasClients) _pager.jumpToPage(0);
    final places = _visible(widget.controller.nearByPlacesRequester.data ?? []);
    _fitTo(places);
  }

  void _toggleList() {
    HapticFeedback.selectionClick();
    setState(() {
      _listMode = !_listMode;
      // The map is removed from the tree in list mode; it fades in again on return.
      _map = null;
      _mapReady = false;
    });
  }

  Widget _buildList(BuildContext context, List<PlaceModel> all, bool loading, bool failed, double top,
      double bottomInset) {
    final t = Translate.of(context);
    final items = all.where((p) => _catId == null || p.catId == _catId).toList();
    final lang = context.read<DeviceCubit>().state.model.locale.languageCode;
    final topPad = top + 134;
    final Widget body;
    if (loading && all.isEmpty) {
      body = ListView.separated(
        physics: const NeverScrollableScrollPhysics(),
        padding: EdgeInsets.fromLTRB(16, topPad, 16, 16),
        itemCount: 3,
        separatorBuilder: (_, __) => const SizedBox(height: 14),
        itemBuilder: (_, __) => const PlaceItemShimmer(allWidth: true),
      );
    } else if (failed && all.isEmpty) {
      body = ListView(
        padding: EdgeInsets.only(top: topPad),
        children: [
          EmptyStateView.error(
            onRetry: () => widget.controller.nearByPlacesRequester.request(),
            error: widget.controller.nearByPlacesRequester.error,
          )
        ],
      );
    } else if (items.isEmpty) {
      body = ListView(
        padding: EdgeInsets.only(top: topPad),
        children: [
          EmptyStateView(
            icon: AppIcons.searchOff,
            title: t.no_places_here,
            actionLabel: t.show_all_places,
            onAction: () => _setCategory(null),
          ),
        ],
      );
    } else {
      body = ListView.separated(
        physics: const AlwaysScrollableScrollPhysics(),
        padding: EdgeInsets.fromLTRB(16, topPad, 16, bottomInset + 16),
        itemCount: items.length,
        separatorBuilder: (_, __) => const SizedBox(height: 14),
        itemBuilder: (context, i) {
          final p = items[i];
          return PlaceItemWidget(
            key: ValueKey(p.id),
            model: p,
            isMyPlace: false,
            onTap: () => widget.controller.onFavourite(
              context,
              widget.controller.nearByPlacesRequester,
              all.indexOf(p),
              lang,
            ),
            onRecallData: widget.controller.refreshPlaces,
          );
        },
      );
    }
    // Quick fade + rise when switching from the map.
    return TweenAnimationBuilder<double>(
      tween: Tween(begin: 0, end: 1),
      duration: const Duration(milliseconds: 240),
      curve: Curves.easeOutCubic,
      builder: (context, v, child) =>
          Opacity(opacity: v, child: Transform.translate(offset: Offset(0, (1 - v) * 14), child: child)),
      child: body,
    );
  }

  void _goToMe() {
    final loc = context.read<CurrentLocCubit>().state;
    HapticFeedback.selectionClick();
    _map?.animateCamera(CameraUpdate.newLatLngZoom(LatLng(loc.lat, loc.lng), 14.5));
  }

  /// Frames all visible places (or the user) after a filter change.
  void _fitTo(List<PlaceModel> places) {
    final points = places.map(_latLng).whereType<LatLng>().toList();
    if (_map == null || points.isEmpty) return;
    if (points.length == 1) {
      _map!.animateCamera(CameraUpdate.newLatLngZoom(points.first, 15));
      return;
    }
    var south = points.first.latitude, north = south, west = points.first.longitude, east = west;
    for (final p in points) {
      south = p.latitude < south ? p.latitude : south;
      north = p.latitude > north ? p.latitude : north;
      west = p.longitude < west ? p.longitude : west;
      east = p.longitude > east ? p.longitude : east;
    }
    _map!.animateCamera(CameraUpdate.newLatLngBounds(
      LatLngBounds(southwest: LatLng(south, west), northeast: LatLng(north, east)),
      64,
    ));
  }

  // ------------------------------------------------------------------ UI

  @override
  Widget build(BuildContext context) {
    super.build(context);
    final colors = context.colors;
    final loc = context.read<CurrentLocCubit>().state;
    final top = MediaQuery.paddingOf(context).top;
    final bottomInset = BuildHomePersistent.reservedSpace(context);

    return AnnotatedRegion<SystemUiOverlayStyle>(
      value: (Theme.of(context).brightness == Brightness.dark ? SystemUiOverlayStyle.light : SystemUiOverlayStyle.dark)
          .copyWith(statusBarColor: Colors.transparent, systemNavigationBarColor: Colors.transparent),
      child: Scaffold(
        backgroundColor: colors.background,
        body: BlocBuilder<Requester<List<PlaceModel>>, _PlacesState>(
          bloc: widget.controller.nearByPlacesRequester,
          builder: (context, state) {
            final all = widget.controller.nearByPlacesRequester.data ?? const <PlaceModel>[];
            final places = _visible(all);
            if (_selected >= places.length) _selected = 0;
            final loading = state.maybeWhen(loading: () => true, init: () => true, orElse: () => false);
            final failed = state.maybeWhen(failure: (_, __) => true, orElse: () => false);

            return Stack(
              children: [
                if (!_listMode) ...[
                Positioned.fill(child: ColoredBox(color: const Color(0xFFFAF5EA))),
                Positioned.fill(
                  child: AnimatedOpacity(
                  opacity: _mapReady ? 1 : 0,
                  duration: const Duration(milliseconds: 280),
                  curve: Curves.easeOut,
                  child: GoogleMap(
                    initialCameraPosition: CameraPosition(target: LatLng(loc.lat, loc.lng), zoom: 14.5),
                    style: ExploreMapStyle.forBrightness(Theme.of(context).brightness),
                    myLocationEnabled: true,
                    myLocationButtonEnabled: false,
                    zoomControlsEnabled: false,
                    mapToolbarEnabled: false,
                    compassEnabled: false,
                    // 3D building blocks ignore the map style and read as heavy grey.
                    buildingsEnabled: false,
                    // Keeps the Google logo and the camera centre clear of the
                    // floating search bar and the card carousel.
                    padding: EdgeInsets.only(top: top + 120, bottom: bottomInset + _cardHeight + 8),
                    markers: _markers(places),
                    onMapCreated: (c) {
                      _map = c;
                      // Give the styled tiles a moment to render before showing.
                      Future.delayed(const Duration(milliseconds: 350), () {
                        if (mounted) setState(() => _mapReady = true);
                      });
                    },
                  ),
                  ),
                ),
                ],
                if (_listMode)
                  Positioned.fill(
                    child: _buildList(context, all, loading, failed, top, bottomInset),
                  ),
                // Solid backdrop so list rows never scroll under the search/chips.
                if (_listMode)
                  Positioned(
                    top: 0,
                    left: 0,
                    right: 0,
                    height: top + 128 + 18,
                    // Solid under the search + chips, then fades out so list
                    // rows slide away softly instead of hitting a hard edge.
                    child: DecoratedBox(
                      decoration: BoxDecoration(
                        gradient: LinearGradient(
                          begin: Alignment.topCenter,
                          end: Alignment.bottomCenter,
                          colors: [colors.background, colors.background, colors.background.withOpacity(0)],
                          stops: [0, (top + 128) / (top + 146), 1],
                        ),
                      ),
                    ),
                  ),
                // ---- top: search + view switch + category chips
                Positioned(
                  top: top + 8,
                  left: 0,
                  right: 0,
                  child: Column(
                    children: [
                      Padding(
                        padding: const EdgeInsets.symmetric(horizontal: 16),
                        child: Row(
                          children: [
                            const Expanded(child: _MapSearchPill()),
                            const SizedBox(width: 10),
                            _RoundButton(
                              icon: _listMode ? AppIcons.map : AppIcons.list,
                              label: _listMode
                                  ? Translate.of(context).view_as_map
                                  : Translate.of(context).view_as_list,
                              onTap: _toggleList,
                            ),
                          ],
                        ),
                      ),
                      const SizedBox(height: 10),
                      _MapCategoryChips(
                        controller: widget.controller,
                        selected: _catId,
                        onSelect: _setCategory,
                      ),
                    ],
                  ),
                ),
                // ---- my location (map mode only)
                if (!_listMode)
                  PositionedDirectional(
                    start: 16,
                    bottom: bottomInset + _cardHeight + 16,
                    child: _RoundButton(
                      icon: AppIcons.myLocation,
                      label: Translate.of(context).selectLocation,
                      onTap: _goToMe,
                    ),
                  ),
                // ---- bottom: carousel / skeleton / empty / error
                if (!_listMode)
                Positioned(
                  left: 0,
                  right: 0,
                  bottom: bottomInset - 8,
                  height: _cardHeight,
                  child: loading && all.isEmpty
                      ? const _CarouselSkeleton()
                      : failed && all.isEmpty
                          ? _InfoCard(
                              icon: AppIcons.wifiOff,
                              text: Translate.of(context).places_couldnt_load,
                              action: Translate.of(context).retry,
                              onAction: () => widget.controller.nearByPlacesRequester.request(),
                            )
                          : places.isEmpty
                              ? _InfoCard(
                                  icon: AppIcons.searchOff,
                                  text: Translate.of(context).no_places_here,
                                  action: Translate.of(context).show_all_places,
                                  onAction: () => _setCategory(null),
                                )
                              : PageView.builder(
                                  controller: _pager,
                                  itemCount: places.length,
                                  onPageChanged: (i) => _select(i, places: places),
                                  itemBuilder: (context, i) => Padding(
                                    padding: const EdgeInsets.symmetric(horizontal: 6),
                                    child: _MapPlaceCard(
                                      place: places[i],
                                      selected: i == _selected,
                                      onRecallData: widget.controller.refreshPlaces,
                                    ),
                                  ),
                                ),
                ),
              ],
            );
          },
        ),
      ),
    );
  }
}

class _MapSearchPill extends StatelessWidget {
  const _MapSearchPill();

  @override
  Widget build(BuildContext context) {
    final colors = context.colors;
    return PressableScale(
      semanticLabel: Translate.of(context).search_hint_home,
      onTap: () => AutoRouter.of(context).push(const FilterRoute()),
      child: Container(
        height: 50,
        padding: const EdgeInsetsDirectional.only(start: 16, end: 16),
        decoration: BoxDecoration(
          color: colors.surface,
          borderRadius: BorderRadius.circular(AppRadius.pill),
          boxShadow: [BoxShadow(color: Colors.black.withOpacity(0.10), blurRadius: 16, offset: const Offset(0, 4))],
        ),
        child: Row(
          children: [
            AppIcon(AppIcons.search, size: 20, color: colors.ink),
            const SizedBox(width: 10),
            Expanded(
              child: Text(
                Translate.of(context).search_hint_short,
                maxLines: 1,
                overflow: TextOverflow.ellipsis,
                style: AppTextStyle.s14_w400(color: colors.grey),
              ),
            ),
          ],
        ),
      ),
    );
  }
}

class _RoundButton extends StatelessWidget {
  final String icon;
  final String label;
  final VoidCallback onTap;
  final bool active;

  const _RoundButton({required this.icon, required this.label, required this.onTap, this.active = false});

  @override
  Widget build(BuildContext context) {
    final colors = context.colors;
    return Semantics(
      button: true,
      label: label,
      child: Material(
        color: Colors.transparent,
        shape: const CircleBorder(),
        child: InkWell(
          customBorder: const CircleBorder(),
          onTap: onTap,
          child: AnimatedContainer(
            duration: const Duration(milliseconds: 220),
            curve: Curves.easeOut,
            width: 50,
            height: 50,
            decoration: BoxDecoration(
              color: active ? colors.primary : colors.surface,
              shape: BoxShape.circle,
              boxShadow: [BoxShadow(color: Colors.black.withOpacity(0.10), blurRadius: 16, offset: const Offset(0, 4))],
            ),
            alignment: Alignment.center,
            child: AppIcon(icon, size: 22, color: active ? Colors.white : colors.ink),
          ),
        ),
      ),
    );
  }
}

/// Dark-when-selected pill chips (like the reference "Courtyards / Views").
class _MapCategoryChips extends StatelessWidget {
  final MainScreenController controller;
  final int? selected;
  final ValueChanged<int?> onSelect;

  const _MapCategoryChips({required this.controller, required this.selected, required this.onSelect});

  @override
  Widget build(BuildContext context) {
    return SizedBox(
      height: 40,
      child: BlocBuilder<Requester<List<CatModel>>, RequesterState<List<CatModel>>>(
        bloc: controller.catsRequester,
        builder: (context, _) {
          final cats = controller.catsRequester.data ?? const <CatModel>[];
          return ListView.separated(
            clipBehavior: Clip.none,
            padding: const EdgeInsets.symmetric(horizontal: 16),
            scrollDirection: Axis.horizontal,
            itemCount: cats.length + 1,
            separatorBuilder: (_, __) => const SizedBox(width: 8),
            itemBuilder: (context, i) {
              if (i == 0) {
                return _Chip(
                  label: Translate.of(context).all_categories,
                  icon: AppIcon(
                    AppIcons.grid,
                    size: 16,
                    color: selected == null ? Colors.white : context.colors.primary,
                  ),
                  selected: selected == null,
                  onTap: () => onSelect(null),
                );
              }
              final cat = cats[i - 1];
              // The real category artwork from the dashboard, same as the home
              // chips — a drawn icon never matched what the categories are.
              return _Chip(
                label: cat.name ?? '',
                discColor: cat.tint,
                icon: CachedImage(
                  width: 19,
                  height: 19,
                  zoomImage: false,
                  haveRadius: false,
                  fit: BoxFit.contain,
                  bgColor: Colors.transparent,
                  url: cat.img ?? '',
                  placeHolder: AppIcon(AppIcons.shapes, color: context.colors.primary, size: 16),
                ),
                selected: selected == cat.id,
                onTap: () => onSelect(cat.id),
              );
            },
          );
        },
      ),
    );
  }
}

class _Chip extends StatelessWidget {
  final String label;
  final Widget icon;
  final bool selected;
  final Color? discColor;
  final VoidCallback onTap;

  const _Chip({
    required this.label,
    required this.icon,
    required this.selected,
    required this.onTap,
    this.discColor,
  });

  @override
  Widget build(BuildContext context) {
    final colors = context.colors;
    final fg = selected ? colors.onInverseSurface : colors.ink;
    return Semantics(
      selected: selected,
      button: true,
      label: label,
      child: GestureDetector(
        onTap: onTap,
        child: AnimatedContainer(
          duration: const Duration(milliseconds: 200),
          padding: const EdgeInsetsDirectional.fromSTEB(5, 5, 14, 5),
          decoration: BoxDecoration(
            color: selected ? colors.inverseSurface : colors.surface,
            borderRadius: BorderRadius.circular(AppRadius.pill),
            boxShadow: [BoxShadow(color: Colors.black.withOpacity(0.06), blurRadius: 12, offset: const Offset(0, 3))],
          ),
          child: Row(
            mainAxisSize: MainAxisSize.min,
            children: [
              Container(
                width: 28,
                height: 28,
                alignment: Alignment.center,
                decoration: BoxDecoration(
                  color: selected ? Colors.white.withOpacity(0.12) : (discColor ?? colors.primarySoft),
                  shape: BoxShape.circle,
                ),
                child: icon,
              ),
              const SizedBox(width: 7),
              Text(
                label,
                maxLines: 1,
                style: AppTextStyle.s13_w500(color: fg).copyWith(fontWeight: FontWeight.w600, height: 1.2),
              ),
            ],
          ),
        ),
      ),
    );
  }
}

/// Compact horizontal place card: photo, name, category · distance, rating,
/// and a directions button.
class _MapPlaceCard extends StatelessWidget {
  final PlaceModel place;
  final bool selected;
  final VoidCallback onRecallData;

  const _MapPlaceCard({required this.place, required this.selected, required this.onRecallData});

  Future<void> _open(BuildContext context) async {
    if (place.id == null) return;
    await AutoRouter.of(context).push<bool>(PlaceDetailsRoute(id: place.id!, isMyPlace: false));
    onRecallData();
  }

  @override
  Widget build(BuildContext context) {
    final colors = context.colors;
    final d = place.distance.toDouble();
    final distance = !(d > 0 && d < 300)
        ? ''
        : d < 1
            ? "${(d * 1000).round()} ${Translate.of(context).meter_short}"
            : "${d.toStringAsFixed(d < 10 ? 1 : 0)} ${Translate.of(context).km}";
    final category = place.subCatName ?? place.catName ?? '';
    final rate = (place.rate ?? 0).toDouble();
    return PressableScale(
      onTap: () => _open(context),
      semanticLabel: place.name,
      child: AnimatedContainer(
        duration: const Duration(milliseconds: 200),
        padding: const EdgeInsets.all(8),
        decoration: BoxDecoration(
          color: colors.surface,
          borderRadius: BorderRadius.circular(AppRadius.xl),
          border: Border.all(color: selected ? colors.primary : Colors.transparent, width: 1.5),
          boxShadow: [BoxShadow(color: Colors.black.withOpacity(0.12), blurRadius: 12, offset: const Offset(0, 4))],
        ),
        child: Row(
          children: [
            ClipRRect(
              borderRadius: BorderRadius.circular(AppRadius.lg),
              child: CachedImage(
                width: 104,
                height: 104,
                zoomImage: false,
                haveRadius: false,
                url: place.img ?? '',
                fit: BoxFit.cover,
                bgColor: colors.primarySoft,
                placeHolder: AppIcon(AppIcons.store, size: 34, color: colors.primary.withOpacity(0.5)),
              ),
            ),
            const SizedBox(width: 12),
            Expanded(
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                mainAxisAlignment: MainAxisAlignment.center,
                children: [
                  Text(
                    place.name,
                    maxLines: 1,
                    overflow: TextOverflow.ellipsis,
                    style: AppTextStyle.s16_w700(color: colors.ink).copyWith(height: 1.3),
                  ),
                  const SizedBox(height: 2),
                  Text(
                    [category, distance].where((e) => e.isNotEmpty).join(' · '),
                    maxLines: 1,
                    overflow: TextOverflow.ellipsis,
                    style: AppTextStyle.s12_w500(color: colors.textColor).copyWith(height: 1.3),
                  ),
                  const SizedBox(height: 10),
                  Row(
                    children: [
                      if (rate > 0) ...[
                        AppIcon(AppIcons.starFill, size: 15, color: colors.star),
                        const SizedBox(width: 4),
                        Text(
                          rate.toStringAsFixed(1),
                          style: AppTextStyle.s13_w500(color: colors.ink).copyWith(fontWeight: FontWeight.w700),
                        ),
                        const SizedBox(width: 3),
                        Text(
                          "(${place.totalRatings})",
                          style: AppTextStyle.s12_w400(color: colors.textColor),
                        ),
                      ],
                      const Spacer(),
                      _DirectionsButton(place: place),
                    ],
                  ),
                ],
              ),
            ),
          ],
        ),
      ),
    );
  }
}

class _DirectionsButton extends StatelessWidget {
  final PlaceModel place;

  const _DirectionsButton({required this.place});

  @override
  Widget build(BuildContext context) {
    final colors = context.colors;
    return Semantics(
      button: true,
      label: Translate.of(context).directions,
      child: Material(
        color: colors.primary,
        borderRadius: BorderRadius.circular(AppRadius.pill),
        child: InkWell(
          borderRadius: BorderRadius.circular(AppRadius.pill),
          onTap: () => ContactActions.directions(lat: place.lat, lng: place.lng, label: place.name),
          child: Padding(
            padding: const EdgeInsets.symmetric(horizontal: 12, vertical: 7),
            child: Row(
              mainAxisSize: MainAxisSize.min,
              children: [
                const AppIcon(AppIcons.directions, size: 16, color: Colors.white),
                const SizedBox(width: 5),
                Text(
                  Translate.of(context).directions,
                  style: const AppTextStyle.s12_w600(color: Colors.white).copyWith(height: 1.2),
                ),
              ],
            ),
          ),
        ),
      ),
    );
  }
}

class _CarouselSkeleton extends StatelessWidget {
  const _CarouselSkeleton();

  @override
  Widget build(BuildContext context) {
    final width = MediaQuery.sizeOf(context).width;
    return BaseShimmerWidget(
      child: ListView.separated(
        physics: const NeverScrollableScrollPhysics(),
        scrollDirection: Axis.horizontal,
        padding: EdgeInsets.symmetric(horizontal: width * 0.07),
        itemCount: 2,
        separatorBuilder: (_, __) => const SizedBox(width: 12),
        itemBuilder: (_, __) => SkeletonBox(width: width * 0.86 - 12, height: 124, radius: AppRadius.xl),
      ),
    );
  }
}

class _InfoCard extends StatelessWidget {
  final String icon;
  final String text;
  final String action;
  final VoidCallback onAction;

  const _InfoCard({required this.icon, required this.text, required this.action, required this.onAction});

  @override
  Widget build(BuildContext context) {
    final colors = context.colors;
    return Padding(
      padding: const EdgeInsets.symmetric(horizontal: 16),
      child: Container(
        padding: const EdgeInsets.all(16),
        decoration: BoxDecoration(
          color: colors.surface,
          borderRadius: BorderRadius.circular(AppRadius.xl),
          boxShadow: [BoxShadow(color: Colors.black.withOpacity(0.12), blurRadius: 12, offset: const Offset(0, 4))],
        ),
        child: Row(
          children: [
            Container(
              width: 48,
              height: 48,
              decoration: BoxDecoration(color: colors.primarySoft, shape: BoxShape.circle),
              alignment: Alignment.center,
              child: AppIcon(icon, size: 22, color: colors.primary),
            ),
            const SizedBox(width: 12),
            Expanded(
              child: Text(
                text,
                maxLines: 2,
                overflow: TextOverflow.ellipsis,
                style: AppTextStyle.s14_w500(color: colors.ink).copyWith(height: 1.4),
              ),
            ),
            const SizedBox(width: 8),
            TextButton(onPressed: onAction, child: Text(action)),
          ],
        ),
      ),
    );
  }
}

class _MarkerBitmap {
  final BitmapDescriptor descriptor;
  final Offset anchor;

  const _MarkerBitmap(this.descriptor, this.anchor);
}

/// Draws a category marker: a white disc with the orange category icon, or
/// (selected) a bigger orange disc with a white icon and the place name in a
/// pill beside it, like the labelled pins in the reference.
class _MarkerPainter {
  static final Map<String, PictureInfo> _svgCache = {};

  static Future<PictureInfo> _svg(String asset) async =>
      _svgCache[asset] ??= await vg.loadPicture(SvgAssetLoader(asset), null);

  static Future<_MarkerBitmap> draw({
    required String asset,
    required double dpr,
    required bool selected,
    required Color brand,
    required Color ink,
    String? label,
  }) async {
    final disc = selected ? 46.0 : 36.0;
    final iconSize = selected ? 22.0 : 18.0;

    // Google Maps hit-tests a marker by its bitmap rectangle, so the tap
    // target was the 36dp disc plus 4dp of shadow room — under the 48dp
    // minimum, which is why a pin often had to be tapped two or three times.
    // The extra padding is fully transparent: the pin looks identical and the
    // anchor is computed from the centre, so nothing moves.
    const shadowPad = 4.0;
    const touchPad = 10.0;
    const pad = shadowPad + touchPad;

    TextPainter? text;
    if (label != null && label.trim().isNotEmpty) {
      final rtl = RegExp(r'[؀-ۿ]').hasMatch(label);
      text = TextPainter(
        text: TextSpan(
          text: label.trim(),
          style: TextStyle(
            fontFamily: AppTheme.fontFamily,
            fontSize: 13,
            fontWeight: FontWeight.w700,
            color: ink,
          ),
        ),
        textDirection: rtl ? TextDirection.rtl : TextDirection.ltr,
        maxLines: 1,
        ellipsis: '…',
      )..layout(maxWidth: 150);
    }
    final labelW = text == null ? 0.0 : text.width + 20;
    final labelH = 28.0;
    final w = pad * 2 + disc + (text == null ? 0 : 6 + labelW);
    final h = pad * 2 + disc;

    final recorder = ui.PictureRecorder();
    final canvas = Canvas(recorder)..scale(dpr);
    final center = Offset(pad + disc / 2, pad + disc / 2);
    final shadow = Paint()
      ..color = Colors.black.withOpacity(0.18)
      ..maskFilter = const MaskFilter.blur(BlurStyle.normal, 3);

    // Label pill (behind / beside the disc).
    if (text != null) {
      final rect = RRect.fromRectAndRadius(
        Rect.fromLTWH(pad + disc - 4, center.dy - labelH / 2, labelW + 10, labelH),
        Radius.circular(labelH / 2),
      );
      canvas.drawRRect(rect.shift(const Offset(0, 1.5)), shadow);
      canvas.drawRRect(rect, Paint()..color = Colors.white);
      text.paint(canvas, Offset(pad + disc + 10, center.dy - text.height / 2));
    }

    // Disc.
    canvas.drawCircle(center.translate(0, 1.5), disc / 2 - 1, shadow);
    canvas.drawCircle(center, disc / 2 - 1, Paint()..color = selected ? brand : Colors.white);
    if (!selected) {
      canvas.drawCircle(
        center,
        disc / 2 - 1.5,
        Paint()
          ..style = PaintingStyle.stroke
          ..strokeWidth = 1.5
          ..color = brand.withOpacity(0.35),
      );
    }

    // Category icon, tinted.
    final svg = await _svg(asset);
    final scale = iconSize / svg.size.width;
    canvas.save();
    canvas.translate(center.dx - iconSize / 2, center.dy - iconSize / 2);
    canvas.scale(scale);
    canvas.saveLayer(
      Offset.zero & svg.size,
      Paint()..colorFilter = ColorFilter.mode(selected ? Colors.white : brand, BlendMode.srcIn),
    );
    canvas.drawPicture(svg.picture);
    canvas.restore();
    canvas.restore();

    final image = await recorder.endRecording().toImage((w * dpr).ceil(), (h * dpr).ceil());
    final bytes = await image.toByteData(format: ui.ImageByteFormat.png);
    return _MarkerBitmap(
      BitmapDescriptor.bytes(bytes!.buffer.asUint8List(), imagePixelRatio: dpr),
      // Anchor on the disc centre so the label never shifts the position.
      Offset(center.dx / w, 0.5),
    );
  }
}
