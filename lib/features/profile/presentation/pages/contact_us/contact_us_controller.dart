part of 'contact_us_imports.dart';

class ContactUsController {
  final btnKey = GlobalKey<CustomButtonState>();
  final formKey = GlobalKey<FormState>();
  final TextEditingController name = TextEditingController();
  final TextEditingController phone = TextEditingController();
  final TextEditingController subject = TextEditingController();
  final BaseBloc<SettingsModel> settingBloc = BaseBloc<SettingsModel>();

  Future<void> getSettings ()async {
    settingBloc.loadingState();
    var result = await getIt<ProfileRepository>().getSettings();
    result.when(
      isSuccess: (data) {
        settingBloc.successState(data);
      },
      isError: (error) {
        return;
      },
    );
  }

  void getUserData (BuildContext context) {
    var isAuth = context.read<DeviceCubit>().state.model.auth;
    if(isAuth == true){
      var user = context.read<UserCubit>().state.model!;
      name.text = user.userName;
      phone.text = user.email;
    }
  }

  Future<void> setContactUs(BuildContext context) async {
    var params = _params();
    if (formKey.currentState!.validate()) {
        var result = await getIt<ProfileRepository>().contactUs(params);
        result.when(
          isSuccess: (data) {
            AppSnackBar.showSimpleToast(msg: Translate.of(context).sentSuccessfully, type: ToastType.success);
            AutoRouter.of(context).pop();
            name.text = "";
            phone.text = "";
            subject.text = "";
          },
          isError: (error) {
            return;
          },
        );

    }
  }

  ContactUsParams _params() => ContactUsParams(
      userName: name.text, email: phone.text, msg: subject.text);
}
