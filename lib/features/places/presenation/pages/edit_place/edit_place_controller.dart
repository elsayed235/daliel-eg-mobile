// ignore_for_file: use_build_context_synchronously

part of 'edit_place_imports.dart';

class EditPlacesController {
  final ObsValue<int> tabObs = ObsValue.withInit(0);
  final ObsValue<bool> subCatsObs = ObsValue.withInit(false);
  final TextEditingController timeTo = TextEditingController();
  final TextEditingController timeFrom = TextEditingController();
  final TextEditingController name = TextEditingController();
  final TextEditingController address = TextEditingController();
  final TextEditingController location = TextEditingController();
  final TextEditingController facebook = TextEditingController();
  final TextEditingController twitter = TextEditingController();
  final TextEditingController instagram = TextEditingController();
  final TextEditingController whatsUp = TextEditingController();
  final TextEditingController description = TextEditingController();
  final GlobalKey<FormState> formKey = GlobalKey();
  final ObsValue<File?> image = ObsValue<File?>.withInit(null);
  final ObsValue<List<ImgModel>> placeImagesObs = ObsValue.withInit([]);
  final ObsValue<List<OfferModel>> placeOffersObs = ObsValue.withInit([]);
  final ObsValue<String> timeFromObs = ObsValue<String>.withInit('');
  final ObsValue<String> timeToObs = ObsValue<String>.withInit('');

  String? placeImage;

  final ObsValue<List<TextEditingController>> phonesObs =
      ObsValue<List<TextEditingController>>.withInit([]);
  final LocationCubit locationCubit = LocationCubit();
  List<CatModel> selectedCats = [];
  List<CatModel> selectedSubCats = [];
  late BaseOptionsRequester<CatModel, String> subCatsRequester;
  final GetCatsRequester catsRequester = GetCatsRequester();

  EditPlacesController(PlaceModel model) {
    initEditPlace(model);
    initSubCatsRequester();
  }

  void appendCats(PlaceModel model) {
    selectedCats.add(
      CatModel(
        id: model.id!,
        name: model.catName ?? "",
        img: "",
        isFollow: false,
        type: 0,
      ),
    );
  }

  void appendOffers(PlaceModel model) {
    placeOffersObs.setValue(model.listOffer??[]);
    placeOffersObs.refresh();
  }

  void appendPhones(PlaceModel model) {
    var phones = phonesObs.getValue();
    var phonesWithoutQuotes =
        model.phoneNumbers!.map((e) => e.replaceAll('"', ''));
    phonesWithoutQuotes
        .map(
          (e) => phones.add(
            TextEditingController(
              text: e.replaceAll('"', ''),
            ),
          ),
        )
        .toList();
  }

  void initEditPlace(PlaceModel place) {
    name.text = place.name;
    placeImage = place.img;
    address.text = place.address ?? "";
    location.text = place.location ?? "";
    whatsUp.text = place.whatsUp ?? "";
    facebook.text = place.facebook ?? "";
    twitter.text = place.twitter ?? "";
    instagram.text = place.instagram ?? "";
    description.text = place.description ?? "";
    locationCubit.onLocationUpdated(
      LocationEntity(
        lat: double.parse(place.lat ?? "0.0"),
        lng: double.parse(place.lng ?? "0.0"),
        address: place.location!,
      ),
    );
    getTimeFrom(place.time!);
    getTimeTo(place.time!);
    appendPhones(place);
    // appendPlaceImages(place.listImg);
    appendOffers(place);
  }

  void appendPlaceImages(List<ImgModel> images) {
    placeImagesObs.setValue(images);
    placeImagesObs.refresh();
  }

  void getTimeFrom(String time) {
    try {
      if(time.contains("-")){
        timeFrom.text =  time.split("-")[0];
      }else {
        timeFrom.text = "${time.split(":")[0]}:${time.split(":")[1]}";
      }
    } catch (e) {
      timeFrom.text = "";
    }
  }

  void getTimeTo(String time) {
    try {
      if(time.contains("-")){
        timeTo.text = time.split("-")[1];
      }else {
        timeTo.text = "${time.split(":")[2]}:${time.split(":")[3]}";
      }
    } catch (e) {
      timeTo.text = "";
    }
  }

  Future<void> getImages(BuildContext context, int placeId) async {
    var images = await getIt<Utilities>().getImages();
    if (images.isNotEmpty) {
      await addImages(images, placeId, context);
    }
  }

  void setStartTime(BuildContext context) async {
    TimeOfDay? pikedTime = await showTimePicker(
      initialTime: TimeOfDay.now(),
      context: context,
      builder: (context, child) {
        return Theme(
          data: ThemeData(
            colorScheme: ColorScheme.light(
              primary: context.colors.primary,
              onPrimary: const Color(0XFFF4CB4B),
            ),
          ),
          child: child!,
        );
      },
    );
    if (pikedTime != null) {
      timeFromObs.setValue(formatTimeOfDay(pikedTime));
      timeFrom.text = timeFromObs.getValue();
    }
  }

  void setFinishTime(BuildContext context) async {
    TimeOfDay? pickedTime = await showTimePicker(
      context: context,
      initialTime: TimeOfDay.now(),
      builder: (context, child) {
        return Theme(
          data: ThemeData(
            colorScheme: ColorScheme.light(
              primary: context.colors.primary,
              onPrimary: const Color(0XFFF4CB4B),
            ),
          ),
          child: child!,
        );
      },
    );
    if (pickedTime != null) {
      timeToObs.setValue(formatTimeOfDay(pickedTime));
      timeTo.text = timeToObs.getValue();
    }
  }

  String formatTimeOfDay(TimeOfDay timeOfDay) {
    final now = DateTime.now();
    final time = DateTime(
        now.year, now.month, now.day, timeOfDay.hour, timeOfDay.minute);
    final formatter = DateFormat('hh:mm a'); // "h:mm a" format
    return formatter.format(time);
  }

  Future<void> navigateToAddOffer(BuildContext context, int placeId) async {
    OfferModel? result = await AutoRouter.of(context).push<OfferModel>(
      AddOfferRoute(id: placeId),
    );
    if (result != null) {
      var value = placeOffersObs.getValue();
      value.add(result);
      placeOffersObs.setValue(value);
      placeOffersObs.refresh();
    }
  }

  void addPhoneItem() {
    var value = phonesObs.getValue();
    value.add(TextEditingController());
    phonesObs.setValue(value);
    phonesObs.refresh();
  }

  void initSubCatsRequester() {
    subCatsRequester = BaseOptionsRequester<CatModel, String>(
      isRemotelySearch: false,
      immediatelyRequestOptions: false,
      optionMatcher:
          StringOptionMatcher(stringGetter: (item) => item.id.toString()),
      fetcher: (c) =>
          getIt<HomeRepository>().getSubCats(_subCatsParams(getMainCatId())),
    );
  }

  int getMainCatId() {
    if (selectedCats.isNotEmpty) {
      return selectedCats.first.id;
    } else {
      return 0;
    }
  }

  SubCatsParams _subCatsParams(int id) => SubCatsParams(
        id: id.toString(),
      );

  void removePhoneItem(int index) {
    if (phonesObs.getValue().length != 1) {
      var value = phonesObs.getValue();
      value.removeAt(index);
      phonesObs.setValue(value);
      phonesObs.refresh();
    }
  }

  Future<void> pickImage(BuildContext context) async {
    await getIt<Utilities>().getImageFile(context).then(
          (data) => image.setValue(data),
        );
  }

  void onLocationClick(BuildContext context) async {
    getIt<LoadingHelper>().showLoadingDialog();
    var loc = await getIt<Utilities>().getCurrentLocation(context);
    locationCubit.onLocationUpdated(
      LocationEntity(
        lat: loc?.latitude ?? 31.4175,
        lng: loc?.longitude ?? 31.8144,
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

  Future<void> addImages(
      List<File> images, int placeId, BuildContext context) async {
    getIt<LoadingHelper>().showLoadingDialog();
    var result = await getIt<PlacesRepository>().addImages(
      AddImagesParams(
        images: images,
        placeId: placeId,
      ),
    );
    result.when(
      isSuccess: (data) {
        placeImagesObs.setValue(data!);
        placeImagesObs.refresh();
        getIt<LoadingHelper>().dismissDialog();
        AppSnackBar.showSimpleToast(
            msg: Translate.of(context).itemAdded, type: ToastType.success);
      },
      isError: (error) {
        AppSnackBar.showSimpleToast(msg: error.message);
      },
    );
  }

  Future<void> setEditPlace(BuildContext context, PlaceModel place) async {
    if (selectedCats.isNotEmpty && selectedSubCats.isEmpty) {
      AppSnackBar.showSimpleToast(
          msg: Translate.of(context).selSubCat, type: ToastType.error);
      return;
    } else {
      var params = _editPlaceParams(place);
      var result = await getIt<PlacesRepository>().editPlace(params);
      result.when(isSuccess: (data) {
        AppSnackBar.showSimpleToast(
            msg: Translate.of(context).placeEditedSuccessfully,
            type: ToastType.success);
        AutoRouter.of(context).pop(true);
      }, isError: (error) {
        AppSnackBar.showSimpleToast(msg: error.message, type: ToastType.error);
      });
    }
  }

  EditPlaceParams _editPlaceParams(PlaceModel model) {
    return EditPlaceParams(
      phone: phonesObs.getValue().first.text,
      name: name.text,
      subCatId: selectedSubCats.isNotEmpty
          ? selectedSubCats.first.id
          : model.subCatId,
      location: address.text,
      lat: locationCubit.state.model?.lat.toString() ?? model.lat,
      lng: locationCubit.state.model?.lng.toString() ?? model.lng,
      lang: locationCubit.state.model!.address,
      time: "${timeFrom.text}:${timeTo.text}",
      whatsUp: whatsUp.text,
      facebook: facebook.text,
      twitter: twitter.text,
      instagram: instagram.text,
      description: description.text,
      img: image.getValue(),
      catId: selectedCats.isNotEmpty ? selectedCats.first.id : model.catId,
      id: model.id,
    );
  }


  void confirmDeleteOffer( int id,BuildContext context, int index) {
    cupertino.showCupertinoDialog(
      context: context,
      builder: (context) {
        return ConfirmDialog(
          danger: true,
          onPressed: () =>
              deleteOffer(id, context, index),
          confirmText: Translate.of(context).areYouSureDeleteOffer,
        );
      },
    );
  }
  void confirmDeleteImage( int id,BuildContext context, int index) {
    cupertino.showCupertinoDialog(
      context: context,
      builder: (context) {
        return ConfirmDialog(
          danger: true,
          onPressed: () =>
              deleteImage(id, context, index),
          confirmText: Translate.of(context).areYouSureDeleteOffer,
        );
      },
    );
  }

  Future<void> deleteOffer(int id, BuildContext context, int index) async {
    var result = await getIt<PlacesRepository>().deleteOffer(id);
    result.when(
      isSuccess: (data) async {
        placeOffersObs.getValue().removeAt(index);
        var value = placeOffersObs.getValue();
        placeOffersObs.setValue(value);
        placeOffersObs.refresh();
        AppSnackBar.showSimpleToast(
            msg: Translate.of(context).deletedSuccessfully,
            type: ToastType.success);
      },
      isError: (error) {
        AppSnackBar.showSimpleToast(msg: error.message);
      },
    );
  }

  Future<void> deleteImage(int id, BuildContext context, int index) async {
    var result = await getIt<PlacesRepository>().deleteImage(id);
    result.when(
      isSuccess: (data) async {
        placeImagesObs.getValue().removeAt(index);
        placeImagesObs.refresh();
        AppSnackBar.showSimpleToast(
            msg: Translate.of(context).deletedSuccessfully,
            type: ToastType.success);
      },
      isError: (error) {
        AppSnackBar.showSimpleToast(msg: error.message);
      },
    );
  }
}
