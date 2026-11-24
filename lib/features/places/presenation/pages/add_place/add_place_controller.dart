// ignore_for_file: use_build_context_synchronously

part of 'add_place_imports.dart';

class AddPlaceController {
  final ObsValue<List<TextEditingController>> phonesObs =
      ObsValue<List<TextEditingController>>.withInit([]);
  final ObsValue<String> timeFromObs = ObsValue<String>.withInit('');
  final ObsValue<String> timeToObs = ObsValue<String>.withInit('');
  final GlobalKey<FormState> formKey = GlobalKey<FormState>();
  final ObsValue<File?> image = ObsValue<File?>.withInit(null);
  final GetCatsRequester catsRequester = GetCatsRequester();
  late BaseOptionsRequester<CatModel, String> subCatsRequester;
  final LocationCubit locationCubit = LocationCubit();
  List<CatModel> selectedCats = [];
  ObsValue<List<CatModel>> selectedSubCatsObs =
      ObsValue<List<CatModel>>.withInit([]);
  final TextEditingController name = TextEditingController();
  final TextEditingController phone = TextEditingController();
  final TextEditingController address = TextEditingController();
  final TextEditingController location = TextEditingController();
  final TextEditingController timeFrom = TextEditingController();
  final TextEditingController timeTo = TextEditingController();
  final TextEditingController whatsUp = TextEditingController();
  final TextEditingController facebook = TextEditingController();
  final TextEditingController twitter = TextEditingController();
  final TextEditingController instagram = TextEditingController();
  final TextEditingController description = TextEditingController();

  AddPlaceController() {
    addPhoneItem();
    initSubCatsRequester();
  }

  void initSubCatsRequester() {
    subCatsRequester = BaseOptionsRequester<CatModel, String>(
      isRemotelySearch: false,
      immediatelyRequestOptions: false,
      fetcher: (c) =>
          getIt<HomeRepository>().getSubCats(_subCatsParams(getMainCatId())),
      optionMatcher:
          StringOptionMatcher(stringGetter: (item) => item.id.toString()),
    );
  }

  int getMainCatId() {
    if (selectedCats.isNotEmpty) {
      return selectedCats.first.id;
    } else {
      return 0;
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

  void removePhoneItem(int index) {
    if (phonesObs.getValue().length != 1) {
      var value = phonesObs.getValue();
      value.removeAt(index);
      phonesObs.setValue(value);
      phonesObs.refresh();
    }
  }

  void addPhoneItem() {
    var value = phonesObs.getValue();
    value.add(TextEditingController());
    phonesObs.setValue(value);
    phonesObs.refresh();
  }

  Future<void> pickImage(BuildContext context) async {
    await getIt<Utilities>().getImageFile(context).then(
          (data) => image.setValue(data),
        );
  }

  SubCatsParams _subCatsParams(int id) => SubCatsParams(
        id: id.toString(),
      );

  void validateData (){
   if(selectedCats.isEmpty){
    AppSnackBar.showSimpleToast(msg: 'من فضلك تأكد من إختيار القسم');
    return ;
   }
   if(selectedSubCatsObs.getValue().isEmpty){
    AppSnackBar.showSimpleToast(msg: 'من فضلك تأكد من أختيار القسم الفرعى');
    return ;
   }
   if(timeFromObs.getValue().isEmpty){
    AppSnackBar.showSimpleToast(msg: 'من فضلك تأكد من أختيار وقت بداية العمل');
    return ;
   }
   if(timeToObs.getValue().isEmpty){
    AppSnackBar.showSimpleToast(msg: 'من فضلك تأكد من أختيار وقت نهاية العمل');
    return ;
   }
  }

  Future<void> appPlace(BuildContext context) async {
    if(selectedCats.isEmpty){
      AppSnackBar.showSimpleToast(msg: 'من فضلك تأكد من إختيار القسم');
      return ;
    }
    if(selectedSubCatsObs.getValue().isEmpty){
      AppSnackBar.showSimpleToast(msg: 'من فضلك تأكد من أختيار القسم الفرعى');
      return ;
    }
    if(timeFromObs.getValue().isEmpty){
      AppSnackBar.showSimpleToast(msg: 'من فضلك تأكد من أختيار وقت بداية العمل');
      return ;
    }
    if(timeToObs.getValue().isEmpty){
      AppSnackBar.showSimpleToast(msg: 'من فضلك تأكد من أختيار وقت نهاية العمل');
      return ;
    }
    // Steps validate their own forms; the shared key is only attached in
    // the old single-page form.
    if (formKey.currentState?.validate() ?? true) {
      validateData();
      FocusScope.of(context).requestFocus(FocusNode());
      var params = _addPlaceParams();
      var data = await getIt<PlacesRepository>().addPlace(params);
      data.when(
        isSuccess: (data) {
          AutoRouter.of(context).popAndPush(const SuccessAddPlaceRoute());
        },
        isError: (error) {
          AppSnackBar.showSimpleToast(msg: error.message);
        },
      );
    }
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
    EasyLoading.dismiss();
    Navigator.of(context).push(
      CupertinoPageRoute(
        builder: (cxt) => BlocProvider.value(
          value: locationCubit,
          child: const LocationAddress(),
        ),
      ),
    );
  }

  AddPlaceParams _addPlaceParams() {
    return AddPlaceParams(
      phone: phonesObs.getValue().map((e) => e.text).toList().first,
      name: name.text,
      catId: getMainCatId(),
      subCategoryId: selectedSubCatsObs.getValue().firstOrNull?.id,
      facebook: facebook.text,
      img: image.getValue(),
      location: locationCubit.state.model?.address ?? "",
      instagram: instagram.text,
      address: address.text,
      lat: locationCubit.state.model?.lat.toString(),
      lng: locationCubit.state.model?.lng.toString(),
      lang: getLangCode(),
      time: "${timeFrom.text} : ${timeTo.text}",
      twitter: twitter.text,
      whatsUp: whatsUp.text,
      phoneNumbers: phonesObs.getValue().map((e) => e.text).toList().sublist(1),
      description: description.text,
    );
  }

  String getLangCode() {
    return getIt<GlobalContext>()
        .context()
        .read<DeviceCubit>()
        .state
        .model
        .locale
        .languageCode;
  }
}
