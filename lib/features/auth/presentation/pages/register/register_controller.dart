// ignore_for_file: use_build_context_synchronously

part of 'register_imports.dart';

class RegisterController {
  final ObsValue<int> gender = ObsValue.withInit(1);
  final GlobalKey<CustomButtonState> btnKey = GlobalKey();
  final GlobalKey<FormState> formKey = GlobalKey();
  final TextEditingController name = TextEditingController();
  final TextEditingController phoneNumber = TextEditingController();
  final TextEditingController email = TextEditingController();
  final TextEditingController password = TextEditingController();
  final TextEditingController passwordConfirm = TextEditingController();
  final ObsValue<bool> passObs = ObsValue.withInit(true);
  final ObsValue<bool> confirmPassObs = ObsValue.withInit(true);


  void register(BuildContext context) async {
    if (validateForm()) {
      var params = await _registerParams(context);
      getIt<AuthRepository>().register(params).then((value) {
        _handleRegisterResponse(context, value);
      });
    }
  }

  void _handleRegisterResponse(
      BuildContext context, MyResult<UserModel> response) {
    response.when(
      isSuccess: (userModel) {
        AutoRouter.of(context).push(ProfileRoute(forLogin: true));
      },
      isError: (error) {
     
      },
    );
  }

  bool validateForm() {
    return formKey.currentState!.validate();
  }

  Future<RegisterParams> _registerParams(BuildContext context) async =>
      RegisterParams(
        userName: name.text.trim(),
        phone: phoneNumber.text.trim(),
        password: password.text.trim(),
        email: "${phoneNumber.text.trim()}@gmail.com",
        deviceId: await getIt<GetDeviceId>().deviceId,
        deviceType: "android",
        lang: context.read<DeviceCubit>().state.model.locale.languageCode,
        projectName: "demo",
      );
}
