part of 'main_screen_w_imports.dart';

/// "Recommended for you": one hero place picked from the nearby places, shown
/// as a big photo with a distance / rating tile and a mini map beside it.
/// Inner pieces (photo, stats, mini map) sit 10px inside the 24px card, so
/// 14 keeps their corners concentric with it.
const double _innerRadius = 14;

/// The small stats tile and mini map read better with a tighter radius.
const double _smallRadius = 10;

class RecommendedPlaceSection extends StatelessWidget {
  final MainScreenController controller;

  const RecommendedPlaceSection({super.key, required this.controller});

  /// Best-rated nearby place; ratings are weighted by how many people rated
  /// so one 5-star review doesn't beat fifty 4.5s. Places with a photo win.
  static PlaceModel? pick(List<PlaceModel> places) {
    final all = ranked(places);
    return all.isEmpty ? null : all.first;
  }

  /// Nearby places, best recommendation first.
  static List<PlaceModel> ranked(List<PlaceModel> places) {
    if (places.isEmpty) return const [];
    double score(PlaceModel p) {
      final rate = (p.rate ?? 0).toDouble();
      final votes = p.totalRatings.toDouble();
      final photo = (p.img ?? '').trim().isNotEmpty ? 1.0 : 0.0;
      return rate * (votes / (votes + 5)) + photo * 2 + (p.isSpecial ? 0.5 : 0);
    }

    return List.of(places)..sort((a, b) => score(b).compareTo(score(a)));
  }

  static const int _carouselCount = 5;
  /// Card (10 + photo 92 + 8 + name/subtitle ~37 + 10 ≈ 158) + 12 for the
  /// shadow. Fitted to the card so no empty band is left under it.
  static const double _cardHeight = 166;

  void _openAll(BuildContext context, List<PlaceModel> ranked) {
    Navigator.of(context).push(
      MaterialPageRoute(
        builder: (_) => RecommendedPlacesPage(places: ranked, onRecallData: controller.refreshPlaces),
      ),
    );
  }

  @override
  Widget build(BuildContext context) {
    return RequesterConsumer<List<PlaceModel>>(
      requester: controller.nearByPlacesRequester,
      successBuilder: (context, data, isLoading) {
        final all = ranked(data);
        if (all.isEmpty) return const SizedBox.shrink();
        final shown = all.take(_carouselCount).toList();
        final single = shown.length == 1;
        return Column(
          mainAxisSize: MainAxisSize.min,
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            SectionHeader(
              title: Translate.of(context).recommended_for_you,
              // Same rule as the other rows: nothing more to see at three.
              onSeeAll: all.length > HomeSectionWidget.seeAllThreshold ? () => _openAll(context, all) : null,
            ),
            SizedBox(
              height: _cardHeight,
              // Carousel; the next card peeks in so it reads as a list.
              child: PageView.builder(
                controller: PageController(viewportFraction: single ? 1 : 0.93),
                padEnds: false,
                itemCount: shown.length,
                itemBuilder: (context, index) => Padding(
                  padding: EdgeInsetsDirectional.only(
                    start: index == 0 ? 16 : 6,
                    end: index == shown.length - 1 ? 16 : 6,
                    bottom: 8,
                  ),
                  child: Align(
                    alignment: Alignment.topCenter,
                    child: _RecommendedCard(place: shown[index], onRecallData: controller.refreshPlaces),
                  ),
                ),
              ),
            ),
          ],
        );
      },
      loadingBuilder: (context) => Column(
        mainAxisSize: MainAxisSize.min,
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          SectionHeader(title: Translate.of(context).recommended_for_you),
          const Padding(
            padding: EdgeInsets.symmetric(horizontal: 16),
            child: BaseShimmerWidget(child: SkeletonBox(width: double.infinity, height: 164, radius: AppRadius.xl)),
          ),
        ],
      ),
      failureBuilder: (context, error, callback) => const SizedBox.shrink(),
    );
  }
}

class _RecommendedCard extends StatelessWidget {
  final PlaceModel place;
  final VoidCallback onRecallData;

  const _RecommendedCard({required this.place, required this.onRecallData});

  static const double _sideWidth = 124;
  static const double _photoHeight = 92;

  Future<void> _open(BuildContext context) async {
    if (place.id == null) return;
    await AutoRouter.of(context).push<bool>(PlaceDetailsRoute(id: place.id!, isMyPlace: false));
    onRecallData();
  }

  @override
  Widget build(BuildContext context) {
    final colors = context.colors;
    final address = (place.address ?? place.governorateName ?? '').trim();
    return PressableScale(
      onTap: () => _open(context),
      semanticLabel: place.name,
      child: Container(
        padding: const EdgeInsets.all(10),
        decoration: BoxDecoration(
          color: colors.surface,
          borderRadius: BorderRadius.circular(AppRadius.xl),
          boxShadow: [BoxShadow(color: colors.shadowColor, blurRadius: 12, offset: const Offset(0, 4))],
        ),
        child: Stack(
          children: [
            Row(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            // Photo + name.
            Expanded(
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                mainAxisSize: MainAxisSize.min,
                children: [
                  SizedBox(height: _photoHeight, child: _Photo(place: place)),
                  const SizedBox(height: 8),
                  Padding(
                    padding: const EdgeInsetsDirectional.only(start: 4),
                    child: Text(
                      place.name,
                      maxLines: 1,
                      overflow: TextOverflow.ellipsis,
                      style: AppTextStyle.s15_w500(color: colors.ink).copyWith(fontWeight: FontWeight.w700, height: 1.3),
                    ),
                  ),
                  const SizedBox(height: 1),
                  Padding(
                    padding: const EdgeInsetsDirectional.only(start: 4),
                    child: Text(
                      [place.subCatName ?? place.catName ?? '', address].where((e) => e.isNotEmpty).join(" · "),
                      maxLines: 1,
                      overflow: TextOverflow.ellipsis,
                      style: AppTextStyle.s12_w500(color: colors.textColor).copyWith(height: 1.3),
                    ),
                  ),
                ],
              ),
            ),
            const SizedBox(width: 10),
            // Stats, mini map, open button.
            SizedBox(
              width: _sideWidth,
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.stretch,
                mainAxisSize: MainAxisSize.min,
                children: [
                  SizedBox(height: 52, child: _StatsTile(place: place)),
                  const SizedBox(height: 6),
                  SizedBox(height: 40, child: _MiniMap(place: place)),
                ],
              ),
            ),
          ],
        ),
            // Open button at the end corner of the card.
            PositionedDirectional(
              end: 0,
              bottom: 0,
              child: Semantics(
                button: true,
                label: Translate.of(context).open_place,
                child: Container(
                  width: 34,
                  height: 34,
                  decoration: BoxDecoration(color: colors.primary, shape: BoxShape.circle),
                  alignment: Alignment.center,
                  child: const AppIcon(AppIcons.arrowUpForward, color: Colors.white, size: 16),
                ),
              ),
            ),
          ],
        ),
      ),
    );
  }
}

/// Orange tile: distance + rating, the two facts people decide on.
class _StatsTile extends StatelessWidget {
  final PlaceModel place;

  const _StatsTile({required this.place});

  @override
  Widget build(BuildContext context) {
    final colors = context.colors;
    final d = place.distance.toDouble();
    final hasDistance = d > 0 && d < 300;
    final distance = !hasDistance
        ? "—"
        : d < 1
            ? "${(d * 1000).round()}"
            : d.toStringAsFixed(d < 10 ? 1 : 0);
    final unit = !hasDistance ? "" : (d < 1 ? Translate.of(context).meter_short : Translate.of(context).km);
    final rate = (place.rate ?? 0).toDouble();
    final white = Colors.white.withOpacity(0.85);
    return Container(
      padding: const EdgeInsets.fromLTRB(10, 6, 10, 6),
      decoration: BoxDecoration(
        color: colors.primary,
        borderRadius: BorderRadius.circular(_smallRadius),
      ),
      child: Row(
        children: [
          Expanded(
            child: _Stat(
              label: Translate.of(context).distance,
              value: distance,
              unit: unit,
              labelColor: white,
            ),
          ),
          Container(width: 1, height: 30, color: Colors.white.withOpacity(0.35)),
          const SizedBox(width: 8),
          Expanded(
            child: _Stat(
              label: Translate.of(context).rating,
              value: rate > 0 ? rate.toStringAsFixed(1) : "—",
              unit: rate > 0 ? "★" : "",
              labelColor: white,
            ),
          ),
        ],
      ),
    );
  }
}

class _Stat extends StatelessWidget {
  final String label;
  final String value;
  final String unit;
  final Color labelColor;

  const _Stat({required this.label, required this.value, required this.unit, required this.labelColor});

  @override
  Widget build(BuildContext context) {
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      mainAxisAlignment: MainAxisAlignment.center,
      children: [
        Text(label, maxLines: 1, style: AppTextStyle.s11_w500(color: labelColor).copyWith(height: 1.2)),
        const SizedBox(height: 2),
        FittedBox(
          fit: BoxFit.scaleDown,
          alignment: AlignmentDirectional.centerStart,
          child: Text.rich(
            TextSpan(
              children: [
                TextSpan(text: value, style: const AppTextStyle.s18_w700(color: Colors.white)),
                if (unit.isNotEmpty)
                  TextSpan(text: " $unit", style: const AppTextStyle.s12_w600(color: Colors.white)),
              ],
            ),
            style: const TextStyle(height: 1.2),
          ),
        ),
      ],
    );
  }
}

/// Static (lite mode) map of where the place is. Not interactive: taps go to
/// the card so the whole card opens the place.
class _MiniMap extends StatelessWidget {
  final PlaceModel place;

  const _MiniMap({required this.place});

  @override
  Widget build(BuildContext context) {
    final colors = context.colors;
    final lat = double.tryParse(place.lat ?? '');
    final lng = double.tryParse(place.lng ?? '');
    final valid = lat != null && lng != null && !(lat == 0 && lng == 0);
    return ClipRRect(
      borderRadius: BorderRadius.circular(_smallRadius),
      child: !valid
          ? ColoredBox(
              color: colors.offWhite,
              child: AppIcon(AppIcons.map, color: colors.grey, size: 32),
            )
          : IgnorePointer(
              child: GoogleMap(
                key: ValueKey("mini-map-${place.id}"),
                liteModeEnabled: true,
                zoomControlsEnabled: false,
                mapToolbarEnabled: false,
                myLocationButtonEnabled: false,
                compassEnabled: false,
                initialCameraPosition: CameraPosition(target: LatLng(lat, lng), zoom: 14.5),
                style: ExploreMapStyle.json,
                markers: {
                  Marker(
                    markerId: MarkerId("place-${place.id}"),
                    position: LatLng(lat, lng),
                    icon: BitmapDescriptor.defaultMarkerWithHue(BitmapDescriptor.hueOrange),
                  ),
                },
              ),
            ),
    );
  }
}

/// Full list of recommendations, best first (opened from "see all").
class RecommendedPlacesPage extends StatelessWidget {
  final List<PlaceModel> places;
  final VoidCallback onRecallData;

  const RecommendedPlacesPage({super.key, required this.places, required this.onRecallData});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        centerTitle: false,
        title: Text(Translate.of(context).recommended_for_you),
      ),
      body: ListView.separated(
        padding: EdgeInsets.fromLTRB(16, 8, 16, 24 + MediaQuery.paddingOf(context).bottom),
        itemCount: places.length,
        separatorBuilder: (_, __) => const SizedBox(height: 16),
        itemBuilder: (context, index) => _RecommendedCard(place: places[index], onRecallData: onRecallData),
      ),
    );
  }
}

/// Place photo (or branded placeholder) with a views badge.
class _Photo extends StatelessWidget {
  final PlaceModel place;

  const _Photo({required this.place});

  @override
  Widget build(BuildContext context) {
    final colors = context.colors;
    return ClipRRect(
      borderRadius: BorderRadius.circular(_innerRadius),
      child: Stack(
        fit: StackFit.expand,
        children: [
          CachedImage(
            zoomImage: false,
            haveRadius: false,
            url: place.img ?? '',
            fit: BoxFit.cover,
            height: _RecommendedCard._photoHeight,
            bgColor: colors.primarySoft,
            placeHolder: AppIcon(AppIcons.store, size: 40, color: colors.primary.withOpacity(0.45)),
          ),
          PositionedDirectional(
            top: 8,
            end: 8,
            child: Container(
              padding: const EdgeInsets.symmetric(horizontal: 8, vertical: 4),
              decoration: BoxDecoration(
                color: colors.surface,
                borderRadius: BorderRadius.circular(AppRadius.pill),
                boxShadow: const [BoxShadow(color: Color(0x14000000), blurRadius: 6, offset: Offset(0, 2))],
              ),
              child: Row(
                mainAxisSize: MainAxisSize.min,
                children: [
                  Text(
                    PlaceLocationNameWidget.compact(place.countView),
                    style: AppTextStyle.s12_w600(color: colors.ink).copyWith(height: 1.2),
                  ),
                  const SizedBox(width: 4),
                  AppIcon(AppIcons.eye, size: 14, color: colors.primary),
                ],
              ),
            ),
          ),
        ],
      ),
    );
  }
}
