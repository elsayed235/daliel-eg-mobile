// ignore_for_file: use_build_context_synchronously, void_checks

part of 'login_imports.dart';

class LoginController {
  final GlobalKey<FormState> formKey = GlobalKey();
  final GlobalKey<CustomButtonState> btnKey = GlobalKey();
  final TextEditingController phone = TextEditingController();
  final TextEditingController password = TextEditingController();
  final ObsValue<bool> passObs = ObsValue.withInit(true);

  Future<void> login(BuildContext context) async {
    FocusScope.of(context).unfocus();
    if (!validateForm()) return;
    // The button never showed its loader before (btnKey was unused), so taps
    // felt ignored and users pressed again.
    btnKey.currentState?.animateForward();
    var params = await _loginParams();
    var data = await getIt.get<AuthRepository>().login(params);
    btnKey.currentState?.animateReverse();
    if (!context.mounted) return;
    _handleLoginResponse(context, data);
  }

  void _handleLoginResponse(
    BuildContext context,
    MyResult<UserModel> response,
  ) {
    response.when(
      isSuccess: (userModel) => UserServicesHelper().cashAndRoute(context, userModel, Translate.of(context).loginSuccess, false),
      isError: (error) {

      },
    );
  }

  Future<LoginParams> _loginParams() async => LoginParams(
        phone: phone.text,
        pass: password.text,
        token: await getIt<GetDeviceId>().deviceId,
        deviceId: await getIt<GetDeviceId>().deviceId,
      );

  bool validateForm() {
    return formKey.currentState!.validate();
  }
}
