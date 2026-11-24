// ignore_for_file: use_build_context_synchronously

part of 'register_imports.dart';

class RegisterController {
  final ObsValue<int> gender = ObsValue.withInit(1);
  final GlobalKey<CustomButtonState> btnKey = GlobalKey();
  final GlobalKey<FormState> formKey = GlobalKey();
  final ObsValue<bool> termsObs = ObsValue.withInit(false);
  final TextEditingController name = TextEditingController();
  final TextEditingController phoneNumber = TextEditingController();
  final TextEditingController email = TextEditingController();
  final TextEditingController password = TextEditingController();
  final TextEditingController passwordConfirm = TextEditingController();
  final ObsValue<bool> passObs = ObsValue.withInit(true);
  final ObsValue<bool> confirmPassObs = ObsValue.withInit(true);


  /// [onSuccess] switches the profile tab to the login form. It used to push
  /// a second Profile screen on top of the stack.
  void register(BuildContext context, {VoidCallback? onSuccess}) async {
    FocusScope.of(context).unfocus();
    if (!validateForm()) return;
    if (!termsObs.getValue()) {
      AppSnackBar.showSimpleToast(msg: Translate.s.accept_terms_first);
      return;
    }
    btnKey.currentState?.animateForward();
    var params = await _registerParams(context);
    final value = await getIt<AuthRepository>().register(params);
    btnKey.currentState?.animateReverse();
    if (!context.mounted) return;
    _handleRegisterResponse(context, value, onSuccess);
  }

  void _handleRegisterResponse(BuildContext context, MyResult<UserModel> response, VoidCallback? onSuccess) {
    response.when(
      isSuccess: (userModel) {
        if (onSuccess != null) {
          onSuccess();
        } else {
          AutoRouter.of(context).push(ProfileRoute(forLogin: true));
        }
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
        // Was hard-coded "android", so iOS users were recorded as Android.
        deviceType: Platform.isIOS ? "ios" : "android",
        lang: context.read<DeviceCubit>().state.model.locale.languageCode,
        projectName: "demo",
      );
}
