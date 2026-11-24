part of 'main_screen_w_imports.dart';

class MapViewWidget extends StatefulWidget {
  final MainScreenController controller ;
  const MapViewWidget({super.key, required this.controller, });

  @override
  State<MapViewWidget> createState() => _MapViewWidgetState();
}

class _MapViewWidgetState extends State<MapViewWidget> {
  @override
  void initState() {
    SystemChrome.setSystemUIOverlayStyle(const SystemUiOverlayStyle(statusBarBrightness: Brightness.light));
    _initLocation();
    super.initState();
  }

  Future<void> _initLocation() async {
    if (context.read<LocationCubit>().state.model?.lat == 0) {
      var loc = await getIt<Utilities>().getCurrentLocation(context);
      widget.controller.locBusinessesBloc.setValue(loc);
      getIt<LoadingHelper>().dismissDialog();
    } else {
      final LocationEntity loc = context.read<LocationCubit>().state.model!;
      widget.controller.locBusinessesBloc.setValue(LocationData.fromMap(loc.toMap()));
    }
    // ignore: use_build_context_synchronously
    widget.controller.moveCamera(context);
  }

  @override
  Widget build(BuildContext context) {
    var isTablet = context.watch<DeviceCubit>().state.model.isTablet;
    return RequesterConsumer<List<PlaceModel>>(
      loadingBuilder: (context) => _mapView(context, isTablet),
      requester: widget.controller.getPlacesRequester(PlacesViewTypes.nearby),
      failureBuilder: (context, error, callback) => _mapView(context, isTablet),
      successBuilder: (context, data, isLoading) {
        widget.controller.setMarkers(context);
        return Stack(
          children: [
            _mapView(context, isTablet),
            Positioned(child: BuildSelectedMarker(mainData: widget.controller)),
          ],
        );
      },
    );
  }

  Container _mapView(BuildContext context, bool isTablet) {
    return Container(
      color: context.colors.white,
      padding: EdgeInsets.fromLTRB(16.r, 16.r, 16.r, isTablet ? 100 : 70),
      child: ClipRRect(
        borderRadius: BorderRadius.circular(12).r,
        child: ObsValueConsumer(
            observable: widget.controller.locBusinessesBloc,
            builder: (_, locState) {
              return ObsValueConsumer(
                observable: widget.controller.markersCubit,
                builder: (_, state) {
                  CameraPosition initialPosition = _buildCameraPosition(locState);
                  return Stack(
                    children: [
                      GoogleMap(
                        compassEnabled: true,
                        myLocationEnabled: true,
                        mapToolbarEnabled: true,
                        zoomControlsEnabled: false,
                        zoomGesturesEnabled: true,
                        buildingsEnabled: false,
                        trafficEnabled: false,
                        tiltGesturesEnabled: true,
                        myLocationButtonEnabled: true,
                        initialCameraPosition: initialPosition,
                        markers: state.toSet(),
                        onMapCreated: widget.controller.onMapCreated,
                        onCameraIdle: () {},
                        onCameraMove: (position) {},
                      ),

                    ],
                  );
                },
              );
            }),
      ),
    );
  }

  CameraPosition _buildCameraPosition(LocationData? locState) {
    return CameraPosition(
      target: LatLng(locState?.latitude ?? 31.4175, locState?.longitude ?? 31.8144),
      zoom: 14,
    );
  }
}
