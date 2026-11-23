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
  final GetAdsRequester adsRequester = GetAdsRequester();
  final TextEditingController searchByLocation = TextEditingController();
  final PagingController<int, PlaceModel> pagingController = PagingController(firstPageKey: 1);
  String deviceId = "";

  Future<void> getAds() async {
    adsRequester.setLoadingState();
    adsRequester.request(fromRemote: false);
    adsRequester.request(fromRemote: true);
  }

  void onFavourite(
      BuildContext context, Requester<List<PlaceModel>> requester, int index, String lang) async {
    bool isAuth = context.read<DeviceCubit>().state.model.auth == true;
    if (isAuth) {
      // requester.data![index].isFav = !requester.data![index].isFav;
      // requester.successState(requester.data??[]);
      await addToFavourites(
          !requester.data![index].isFav, requester.data![index].id!, lang, context);
      requester.data![index].isFav = !requester.data![index].isFav;
      requester.successState(requester.data??[]);
      requester.request(fromRemote: true);
    } else {
      Utilities.showAuthDialog(context);
    }
  }

  Future<void> addToFavourites(bool isFav, int placeId, String lang, BuildContext context) async {
    var params = AddToFavParams(placeId: placeId);
    var data = await getIt<HomeRemoteDataSource>().favourite(params);
    data.when(
      isSuccess: (data) => AppSnackBar.showSimpleToast(
          msg: isFav
              ? Translate.of(context).itemDeletedFromFav
              : Translate.of(context).itemAddedToFav,
          type: ToastType.success),
      isError: (error) => AppSnackBar.showSimpleToast(
        msg: error.message,
      ),
    );
  }

  MainScreenController() {
    scrollController.addListener(scrollListener);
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
        position: LatLng(double.parse(e.lat ?? "0"), double.parse(e.lng ?? "0")),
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
          markerId: MarkerId(model.distance.toString()),
          position: LatLng(double.parse(model.lat ?? "0"), double.parse(model.lng ?? "0")),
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

  void reCallData() {
    getCats(loading: false);
    specialPlacesRequester.request();
    latestPlacesRequester.request();
    nearByPlacesRequester.request();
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
        return Translate.of(context).top_rating;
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
            locBusinessesBloc.getValue()?.latitude ?? 25.276987,
            locBusinessesBloc.getValue()?.longitude ?? 55.296249,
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
          lat: loc?.latitude ?? 24.774265,
          lng: loc?.longitude ?? 46.738586,
          address: "",
        ),
      );
      EasyLoading.dismiss();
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
