// ignore_for_file: use_build_context_synchronously

part of 'LocationAddressImports.dart';

class LocationAddressData {
  final GlobalKey<ScaffoldState> _scaffold = GlobalKey<ScaffoldState>();
  final Completer<GoogleMapController> controller = Completer();
  late LocationEntity locationModel;
  final apiKey = "AIzaSyDIBH6mfPQ13UnF9aZtmaUQtuu-mQcxxb0";

  void getLocationAddress(BuildContext context) async {
    LatLng loc = LatLng(locationModel.lat,locationModel.lng);
    String address = await getIt<Utilities>().getAddress(loc,context);
    locationModel.address=address;
    context.read<LocationCubit>().onLocationUpdated(locationModel);
  }


  Future<Uint8List> getBytesFromAsset(String path, int width) async {
    ByteData data = await rootBundle.load(path);
    ui.Codec codec = await ui.instantiateImageCodec(
      data.buffer.asUint8List(),
    );
    ui.FrameInfo fi = await codec.getNextFrame();
    return (await fi.image.toByteData(format: ui.ImageByteFormat.png))!
        .buffer
        .asUint8List();
  }

  void changeLocation(BuildContext context) async {
    if (locationModel.address.isEmpty) {
      AppSnackBar.showSimpleToast(msg: Translate.of(context).selectLocOnMap);
      return;
    }
    context.read<LocationCubit>().onLocationUpdated(locationModel);
    context.read<CurrentLocCubit>().onUpdateLocation(lat: locationModel.lat, lng: locationModel.lng);
    print(locationModel.lat, );
    print(context.read<CurrentLocCubit>().state.lat, );
    Navigator.pop(context);
  }

}
