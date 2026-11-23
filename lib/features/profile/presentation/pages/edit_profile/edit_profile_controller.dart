// ignore_for_file: prefer_null_aware_operators, use_build_context_synchronously

part of 'edit_profile_imports.dart';

class EditProfileController {
  final GlobalKey<CustomButtonState> btnKey = GlobalKey();
  final GlobalKey<FormState> formKey = GlobalKey();
  final TextEditingController name = TextEditingController();
  final TextEditingController phoneNumber = TextEditingController();
  final TextEditingController email = TextEditingController();
  final ObsValue<File?> image = ObsValue.withInit(null);

  void initUserData(){
    var context = getIt<GlobalContext>().context();
    var user = context.read<UserCubit>().state.model!;
    name.text = user.userName;
    phoneNumber.text = user.phone;
    email.text = user.email;
  }

  Future<void> saveChanges(BuildContext context) async {
    var params = _params();log(params.toJson().toString());
    var data = await getIt<ProfileRepository>().profile(params);
    data.when(
      isSuccess: (data) => _saveUpdatedData(data!, context),
      isError: (error) => AppSnackBar.showSimpleToast(
        msg: error.toString(),
        type: ToastType.error,
      ),
    );
  }

  Future<void> pickImage(BuildContext context) async {
    await getIt<Utilities>().getImageFile(context).then((data) {
      image.setValue(data);
    });
  }

  void _saveUpdatedData(UserModel userData, BuildContext context) async {
    var user = context.read<UserCubit>().state.model!;
    var token = user.token;
    context.read<UserCubit>().onUpdateUserData(userData.copyWith(token: token));
    SharedPreferences preferences = await SharedPreferences.getInstance();
    preferences.setString("user", json.encode(userData.copyWith(token: token).toJson()));
    AppSnackBar.showSimpleToast(
      msg: Translate.of(context).dataUpdatedSuccessfully,
      type: ToastType.success,
    );
    AutoRouter.of(context).pop(true);
  }

  UpdateProfileParams _params() => UpdateProfileParams(
        lang: getIt<GlobalContext>().context().read<DeviceCubit>().state.model.locale.languageCode,
        userName: name.text,
        email: email.text,
        phone: phoneNumber.text,
        imgProfile: image.getValue(),
      );
}
