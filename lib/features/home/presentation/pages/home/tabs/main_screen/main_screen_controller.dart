// ignore_for_file: invalid_use_of_protected_member

part of 'main_screen_imports.dart';

enum PlacesViewTypes { latest, special, nearby }

class MainScreenController {
  late GoogleMapController controllerMap;
  final ScrollController scrollController = ScrollController();
  final ObsValue<bool> scrollCubit = ObsValue.withInit(true);
  final ObsValue<LocationData?> locBusinessesBloc = ObsValue.withInit(null);
  final ObsValue<PlaceModel?> selectedMarkerOps = ObsValue.withInit(null);
  Completer<GoogleMapController> mapController = Completer();
  final ObsValue<List<Marker>> markersCubit = ObsValue.withInit([]);
  final GetCatsRequester catsRequester = GetCatsRequester();
  final GetSpecialPlacesRequester specialPlacesRequester = GetSpecialPlacesRequester();
  final GetLatestPlacesRequester latestPlacesRequester = GetLatestPlacesRequester();
  final GetNearByPlacesRequester nearByPlacesRequester = GetNearByPlacesRequester();
  final GetOffersRequester offersRequester = GetOffersRequester();
  final GetAdSectionsRequester adSectionsRequester = GetAdSectionsRequester();
  final TextEditingController searchByLocation = TextEditingController();
  final PagingController<int, PlaceModel> pagingController = PagingController(firstPageKey: 1);
  String deviceId = "";

  Future<void> getAds() async {
    adSectionsRequester.setLoadingState();
    // Sequential: running cache + remote in parallel let a slow cache read
    // overwrite fresh remote data.
    await adSectionsRequester.request(fromRemote: false);
    await adSectionsRequester.request(fromRemote: true);
  }

  /// Optimistic toggle: the heart flips instantly (with haptic feedback) and
  /// is reverted only if the API call fails. Previously the UI waited for the
  /// request, flipped even on failure, then re-downloaded the whole list.
  void onFavourite(BuildContext context, Requester<List<PlaceModel>> requester, int index, String lang) async {
    final isAuth = context.read<DeviceCubit>().state.model.auth == true;
    if (!isAuth) {
      Utilities.showAuthDialog(context);
      return;
    }
    final list = requester.data;
    if (list == null || index >= list.length || list[index].id == null) return;
    final place = list[index];
    final wasFav = place.isFav;
    HapticFeedback.lightImpact();
    place.isFav = !wasFav;
    requester.successState(List.of(list));
    final ok = await addToFavourites(wasFav, place.id!, lang, context);
    if (!ok) {
      place.isFav = wasFav;
      final current = requester.data;
      if (current != null) requester.successState(List.of(current));
    } else {
      _syncFavAcrossSections(place.id!, !wasFav, except: requester);
    }
  }

  /// The same place often appears in several home sections (featured,
  /// latest, top). Keep its heart state consistent everywhere.
  void _syncFavAcrossSections(int placeId, bool isFav, {Requester<List<PlaceModel>>? except}) {
    for (final r in [specialPlacesRequester, latestPlacesRequester, nearByPlacesRequester]) {
      if (identical(r, except)) continue;
      final items = r.data;
      if (items == null) continue;
      var changed = false;
      for (final p in items) {
        if (p.id == placeId && p.isFav != isFav) {
          p.isFav = isFav;
          changed = true;
        }
      }
      if (changed) r.successState(List.of(items));
    }
  }

  Future<bool> addToFavourites(bool isFav, int placeId, String lang, BuildContext context) async {
    var params = AddToFavParams(placeId: placeId);
    var data = await getIt<HomeRemoteDataSource>().favourite(params);
    if (!context.mounted) return data.when(isSuccess: (_) => true, isError: (_) => false);
    return data.when(
      isSuccess: (data) {
        return true;
      },
      isError: (error) {
        AppSnackBar.showSimpleToast(msg: error.message);
        return false;
      },
    );
  }

  MainScreenController() {
    // The scroll listener used to push a state update on every scroll frame
    // although nothing listened to it; removed to keep scrolling smooth.
    getCats();
    getAds();
    getOffers();
    getSpecialPlaces();
    getNearByPlaces();
    getLatestPlaces();
  }

  void setMarkers(BuildContext context) {
    final places = nearByPlacesRequester.data ?? [];
    final markers = places.map((e) {
      return Marker(
        onTap: () => selectedMarkerOps.setValue(e),
        markerId: MarkerId(e.id.toString()),
        position: LatLng(double.tryParse(e.lat ?? "") ?? 0, double.tryParse(e.lng ?? "") ?? 0),
        infoWindow: InfoWindow(title: e.name),
        icon: BitmapDescriptor.defaultMarkerWithHue(BitmapDescriptor.hueRed),
      );
    }).toList();
    markersCubit.setValue(markers);
    markersCubit.refresh();
  }

  void setMarkerWidgets(BuildContext context, List<PlaceModel> places) {
    MarkerGenerator(markerWidgets(), (bitmaps) {
      var markers = mapBitmapsToMarkers(bitmaps, places);
      markersCubit.setValue(markers);
    }).generate(context);
    markersCubit.refresh();
  }

  List<Marker> mapBitmapsToMarkers(List<Uint8List> bitmaps, List<PlaceModel> services) {
    List<Marker> markersList = [];
    bitmaps.asMap().forEach((i, bmp) {
      final model = services[i];
      markersList.add(
        Marker(
          // onTap: () => onMarkerClick(model),
          markerId: MarkerId("${model.id ?? i}"),
          position: LatLng(double.tryParse(model.lat ?? "") ?? 0, double.tryParse(model.lng ?? "") ?? 0),
          icon: BitmapDescriptor.fromBytes(bmp),
        ),
      );
    });
    return markersList;
  }

  Widget _getMarkerWidget(PlaceModel model) {
    return MyCustomMarker(place: model);
  }

  List<Widget> markerWidgets() {
    return nearByPlacesRequester.data?.map((c) => _getMarkerWidget(c)).toList() ?? [];
  }

  /// Pull-to-refresh: refreshes *every* home section (ads and offers were
  /// skipped before) and completes only when they finish, so the refresh
  /// spinner reflects real progress instead of disappearing instantly.
  Future<void> reCallData() async {
    await Future.wait([
      catsRequester.request(),
      adSectionsRequester.request(),
      offersRequester.request(),
      specialPlacesRequester.request(),
      latestPlacesRequester.request(),
      nearByPlacesRequester.request(),
    ]);
  }

  /// Language changed: every section was fetched in the old language, so show
  /// the skeletons and pull fresh data straight from the network (the cache
  /// has nothing for the new language yet).
  Future<void> reloadForLanguage() async {
    catsRequester.setLoadingState();
    adSectionsRequester.setLoadingState();
    offersRequester.setLoadingState();
    specialPlacesRequester.setLoadingState();
    latestPlacesRequester.setLoadingState();
    nearByPlacesRequester.setLoadingState();
    await reCallData();
  }

  /// Only the location-dependent sections.
  Future<void> refreshPlaces() async {
    await Future.wait([
      specialPlacesRequester.request(),
      latestPlacesRequester.request(),
      nearByPlacesRequester.request(),
    ]);
  }

  void dispose() {
    scrollController.dispose();
    searchByLocation.dispose();
    pagingController.dispose();
  }

  Requester<List<PlaceModel>> getPlacesRequester(PlacesViewTypes type) {
    switch (type) {
      case PlacesViewTypes.latest:
        return latestPlacesRequester;
      case PlacesViewTypes.special:
        return specialPlacesRequester;
      case PlacesViewTypes.nearby:
        return nearByPlacesRequester;
    }
  }

  String getPlacesTitle(PlacesViewTypes type, BuildContext context) {
    switch (type) {
      case PlacesViewTypes.latest:
        return Translate.of(context).recently_added;
      case PlacesViewTypes.special:
        return Translate.of(context).special;
      case PlacesViewTypes.nearby:
        return Translate.of(context).near_you;
    }
  }

  Future<void> getOffers() async {
    offersRequester.setLoadingState();
    await offersRequester.request(fromRemote: false);
    await offersRequester.request();
  }

  Future<void> getCats({bool loading = true}) async {
    if (loading) catsRequester.setLoadingState();
    await catsRequester.request(fromRemote: false);
    await catsRequester.request();
  }

  Future<void> getNearByPlaces() async {
    nearByPlacesRequester.setLoadingState();
    await nearByPlacesRequester.request(fromRemote: false);
    await nearByPlacesRequester.request();
  }

  Future<void> getSpecialPlaces() async {
    specialPlacesRequester.setLoadingState();
    await specialPlacesRequester.request(fromRemote: false);
    await specialPlacesRequester.request();
  }

  Future<void> getLatestPlaces() async {
    latestPlacesRequester.setLoadingState();
    await latestPlacesRequester.request(fromRemote: false);
    await latestPlacesRequester.request();
  }

  void moveCamera(BuildContext context) {
    controllerMap.animateCamera(
      CameraUpdate.newCameraPosition(
        CameraPosition(
          target: LatLng(
            locBusinessesBloc.getValue()?.latitude ?? 31.4175,
            locBusinessesBloc.getValue()?.longitude ?? 31.8144,
          ),
          zoom: 14,
          bearing: 30.0,
          tilt: 45.0,
        ),
      ),
    );
  }

  void moveCameraIntoSelectedLoc() {
    controllerMap.animateCamera(
      CameraUpdate.newCameraPosition(
        CameraPosition(
          target: LatLng(
            locationCubit.state.model!.lat,
            locationCubit.state.model!.lng,
          ),
          zoom: 16,
          bearing: 30.0,
          tilt: 45.0,
        ),
      ),
    );
  }

  final LocationCubit locationCubit = LocationCubit();

  void onLocationClick(BuildContext context) async {
    if (locationCubit.state is LocationInitial) {
      var loc = await getIt<Utilities>().getCurrentLocation(context);
      locationCubit.onLocationUpdated(
        LocationEntity(
          lat: loc?.latitude ?? 31.4175,
          lng: loc?.longitude ?? 31.8144,
          address: "",
        ),
      );
      getIt<LoadingHelper>().dismissDialog();
    }
    // ignore: use_build_context_synchronously
    await Navigator.of(context).push(
      CupertinoPageRoute(
        builder: (cxt) => BlocProvider.value(value: locationCubit, child: const LocationAddress()),
      ),
    );
    moveCameraIntoSelectedLoc();
  }

  void onMapCreated(GoogleMapController controller) {
    controller.setMapStyle(json.encode(MapStyle.server));
    if (!mapController.isCompleted) {
      controllerMap = controller;
      mapController.complete(controller);
    }
  }

  bool _checkBottomList() {
    return (scrollController.position.pixels == scrollController.position.maxScrollExtent);
  }

  void scrollListener() {
    var userScroll = scrollController.position.userScrollDirection;
    if (userScroll != ScrollDirection.forward && !_checkBottomList()) {
      if (scrollCubit.getValue()) {
        scrollCubit.setValue(false);
      }
    } else {
      scrollCubit.setValue(true);
    }
    scrollCubit.refresh();
  }
}
