part of 'add_real_state_imports.dart';

class AddRealStateController {
  final ObsValue<List<File>> imageObs = ObsValue.withInit([]);
  final ObsValue<int> typeObs = ObsValue.withInit(0);
  final ObsValue<bool> isFurnishedApartment = ObsValue.withInit(false);
  final GlobalKey<FormState> formKey = GlobalKey();
  final LocationCubit locationCubit = LocationCubit();
  final TextEditingController location = TextEditingController();
  final TextEditingController titleController = TextEditingController();
  final TextEditingController descController = TextEditingController();
  final TextEditingController phoneController = TextEditingController();

  // Optional property details. Blank stays blank: the params leave an empty
  // field out of the body entirely.
  final TextEditingController priceController = TextEditingController();
  final TextEditingController areaController = TextEditingController();
  final TextEditingController roomsController = TextEditingController();
  final TextEditingController bathroomsController = TextEditingController();
  final TextEditingController floorController = TextEditingController();

  /// "12" -> 12, "" or rubbish -> null (so the field is not sent).
  num? _num(TextEditingController c) => num.tryParse(c.text.trim());

  int? _int(TextEditingController c) => int.tryParse(c.text.trim());

  Future<void> pickImage(BuildContext context) async {
    await getIt<Utilities>().getImages().then(
          (data) => imageObs.setValue(data),
        );
  }

  Future<void> addImages(BuildContext context) async {
    await getIt<Utilities>().getImages().then((data) {
      var value = imageObs.getValue();
      value.addAll(data);
      imageObs.setValue(value);
      imageObs.refresh();
    });
  }

  void onLocationClick(BuildContext context) async {
    getIt<LoadingHelper>().showLoadingDialog();
    var loc = await getIt<Utilities>().getCurrentLocation(context);
    locationCubit.onLocationUpdated(
      LocationEntity(
        lat: loc?.latitude ?? 24.774265,
        lng: loc?.longitude ?? 46.738586,
        address: "",
      ),
    );
    getIt<LoadingHelper>().dismissDialog();
    Navigator.of(context).push(
      CupertinoPageRoute(
        builder: (cxt) => BlocProvider.value(
          value: locationCubit,
          child: const LocationAddress(),
        ),
      ),
    );
  }

  Future<void> addRealState(BuildContext context) async {
    if (imageObs.getValue().isEmpty) {
      AppSnackBar.showSimpleToast(
        msg: Translate.of(context).plsAddRealEstateImage,
      );
      return;
    }
    if (formKey.currentState!.validate()) {
      var result = await getIt<RealStateRepository>().addRealState(
        _realStateParams(),
      );
      result.when(
        isSuccess: (data) {
          AppSnackBar.showSimpleToast(
            msg: Translate.of(context).realEstateAdded,
            type: ToastType.success,
          );
          AutoRouter.of(context).push(
            const MyRealEStateRouter(),
          );
        },
        isError: (error) {},
      );
    }
  }

  RealStateParams _realStateParams() => RealStateParams(
        title: titleController.text,
        type: typeObs.getValue(),
        desc: descController.text,
        images: imageObs.getValue(),
        lat: locationCubit.state.model?.lat.toString() ?? "",
        lng: locationCubit.state.model?.lng.toString() ?? "",
        location: locationCubit.state.model?.address ?? "",
        phoneNumber: phoneController.text,
        isFurnishedApartment: isFurnishedApartment.getValue(),
        price: _num(priceController),
        area: _int(areaController),
        rooms: _int(roomsController),
        bathrooms: _int(bathroomsController),
        floor: _int(floorController),
      );
}
