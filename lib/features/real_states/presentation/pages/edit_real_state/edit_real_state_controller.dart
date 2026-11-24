part of 'edit_real_state_imports.dart';

class EditRealStateController {
  final ObsValue<List<File>> imageObs = ObsValue.withInit([]);
  final ObsValue<EditImageModel> editImageObs =
      ObsValue.withInit(EditImageModel(existedItems: [], addedItems: []));
  final ObsValue<int> typeObs = ObsValue.withInit(0);
  final ObsValue<bool> isFurnishedApartment = ObsValue.withInit(false);
  final GlobalKey<FormState> formKey = GlobalKey();
  final LocationCubit locationCubit = LocationCubit();
  final TextEditingController location = TextEditingController();
  final TextEditingController titleController = TextEditingController();
  final TextEditingController descController = TextEditingController();
  final TextEditingController phoneController = TextEditingController();

  Future<void> removeExitedImage(ImageModel image) async {
    var result =
        await getIt<RealStateRepository>().removeRealStateImage(image.id);
    result.when(
      isSuccess: (data) {
        var value = editImageObs.getValue();
        value.existedItems.remove(image);
        editImageObs.setValue(value);
        editImageObs.refresh();
        AppSnackBar.showSimpleToast(msg: Translate.s.image_deleted);
      },
      isError: (error) {},
    );
  }

  void removeAddedImage(File image) {
    var value = editImageObs.getValue();
    value.addedItems.remove(image);
    editImageObs.setValue(value);
    editImageObs.refresh();
  }

  void setDefaultData(RealStateModel model) {
    editImageObs
        .setValue(editImageObs.getValue()..existedItems.addAll(model.images));
    typeObs.setValue(model.type);
    isFurnishedApartment.setValue(model.isFurnishedApartment);
    locationCubit.onLocationUpdated(
      LocationEntity(
        lng: double.parse(model.lng??"0.0"),
        lat: double.parse(model.lat??"0.0"),
        address: model.location ?? "",
      ),
    );
    location.text = model.location ?? "";
    titleController.text = model.title??"";
    descController.text = model.desc??"";
    phoneController.text = model.phoneNumber??"";
  }

  Future<void> pickImage(BuildContext context) async {
    await getIt<Utilities>().getImages().then(
          (data) => editImageObs
              .setValue(editImageObs.getValue()..addedItems.addAll(data)),
        );
    editImageObs.refresh();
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

  Future<void> editRealState(String id, BuildContext context) async {
    if (editImageObs.getValue().addedItems.isEmpty &&
        editImageObs.getValue().existedItems.isEmpty) {
      AppSnackBar.showSimpleToast(msg: Translate.of(context).plsAddRealEstateImage);
      return;
    }
    if (formKey.currentState!.validate()) {
      var params = _realStateParams(id);
      print("params : ${params.toJson()}");
      var result = await getIt<RealStateRepository>().editRealState(
        _realStateParams(id),
      );
      result.when(
        isSuccess: (data) {
          AppSnackBar.showSimpleToast(
              msg: Translate.of(context).placeEditedSuccessfully, type: ToastType.success);
          AutoRouter.of(context).pop();
        },
        isError: (error) {},
      );
    }
  }

  RealStateParams _realStateParams(String id) => RealStateParams(
        id: id,
        title: titleController.text,
        type: typeObs.getValue(),
        desc: descController.text,
        images: editImageObs.getValue().addedItems,
        lat: locationCubit.state.model?.lat.toString() ?? "",
        lng: locationCubit.state.model?.lng.toString() ?? "",
        location: locationCubit.state.model?.address ?? "",
        phoneNumber: phoneController.text,
        isFurnishedApartment: isFurnishedApartment.getValue(),
      );
}
