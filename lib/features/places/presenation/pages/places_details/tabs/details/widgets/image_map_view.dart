part of 'reviews_w_imports.dart';

class ImageMapView extends StatefulWidget {
  final double longitude;
  final double latitude;
  final bool? withSliver;
  final double? height;
  final double? borderRadius;
  final EdgeInsetsGeometry? margin;

  const ImageMapView({
    super.key,
    required this.longitude,
    required this.latitude,
    this.withSliver = false,
    this.height,
    this.margin,
    this.borderRadius,
  });

  @override
  State<ImageMapView> createState() => _ImageMapViewState();
}

class _ImageMapViewState extends State<ImageMapView> {
  @override
  Widget build(BuildContext context) {
    bool isTablet = context.watch<DeviceCubit>().state.model.isTablet;
    MapController controller = MapController(
      location: LatLng(widget.latitude, widget.longitude),
    );
    if (widget.withSliver == true) {
      return SliverToBoxAdapter(child: _buildContainer(isTablet, controller));
    } else {
      return _buildContainer(isTablet, controller);
    }
  }

  Container _buildContainer(bool isTablet, IMap.MapController controller) {
    return Container(
      height: widget.height ?? (isTablet ? 180.spMin : 90.spMin),
      margin: widget.margin,
      child: MapLayout(
        controller: controller,
        builder: (context, transformer) {
          return GestureDetector(
            behavior: HitTestBehavior.deferToChild,
            onTap: () => getIt<Utilities>().navigateToMapWithDirection(
              lat: widget.latitude,
              lon: widget.longitude,
            ),
            child: ClipRRect(
              borderRadius: BorderRadius.circular(widget.borderRadius ?? 12),
              child: Stack(
                children: [
                  IMap.Map(
                    controller: controller,
                    builder: (context, x, y, z) {
                      final url =
                          'https://www.google.com/maps/vt/pb=!1m4!1m3!1i$z!2i$x!3i$y!2m3!1e0!2sm!3i420120488!3m7!2sen!5e1105!12m4!1e68!2m2!1sset!2sRoadmap!4e0!5m1!1e0!23i4111425';
                      return ClipRRect(
                        borderRadius: BorderRadius.circular(10),
                        child: CachedImage(
                          alignment: Alignment.center,
                          url: url,
                          borderRadius: BorderRadius.circular(10),
                        ),
                      );
                    },
                  ),
                  Center(
                    child: AvatarGlow(
                      glowColor: context.colors.primary.withOpacity(.2),
                      endRadius: 65.0,
                      duration: const Duration(milliseconds: 2000),
                      repeat: true,
                      repeatPauseDuration: const Duration(milliseconds: 2000),
                      child: Container(
                        height: 30,
                        width: 30,
                        alignment: Alignment.center,
                        decoration: BoxDecoration(
                          shape: BoxShape.circle,
                          color: context.colors.primary,
                        ),
                        child: SvgPicture.asset(Res.locationIcon),
                      ),
                    ),
                  ),
                ],
              ),
            ),
          );
        },
      ),
    );
  }
}
