// ignore_for_file: use_build_context_synchronously

part of 'change_pass_imports.dart';

class ChangePassController {
  final GlobalKey<CustomButtonState> btnKey = GlobalKey();
  final GlobalKey<FormState> formKey = GlobalKey<FormState>();
  final TextEditingController oldPass = TextEditingController();
  final TextEditingController newPass = TextEditingController();
  final TextEditingController newPassConfirm = TextEditingController();
  final ObsValue<bool> oldPassObs = ObsValue.withInit(true);
  final ObsValue<bool> newPassObs = ObsValue.withInit(true);
  final ObsValue<bool> confirmNewPassObs = ObsValue.withInit(true);

  void logout(BuildContext context) async {
    var params = await _logoutParams(context);
    var data = await getIt.get<ProfileRepository>().logout(params);
    data.when(
      isSuccess: (data) {
        removeUser(context);
      },
      isError: (error) {
        AppSnackBar.showSimpleToast(
          msg: error.message,
          type: ToastType.error,
        );
      },
    );
  }

  void removeUser(BuildContext context) {
    GlobalState.instance.set("token", null);
    SharedPrefServices().clearUserData();
    context.read<UserCubit>().onUpdateUserData(null);
    context.read<DeviceCubit>().updateUserAuth(false);
    AutoRouter.of(context).replace(ProfileRoute());
  }

  Future<LogoutParams> _logoutParams(BuildContext context) async {
    return LogoutParams(
      deviceId: await getIt.get<GetDeviceId>().deviceId,
      lang: context.read<DeviceCubit>().state.model.locale.languageCode,
    );
  }

  Future<void> changePassword(BuildContext context) async {
    if (formKey.currentState!.validate()) {
      var params = _changePassParams();
      await getIt<AuthRepository>().changePassword(params).then(
        (value) {
          value.when(
            isSuccess: (data) {
              AppSnackBar.showSimpleToast(
                msg: Translate.of(context).passChanged,
                type: ToastType.success,
              );
              logout(context);
            },
            isError: (error) {
              AppSnackBar.showErrorSnackBar(error: error);
            },
          );
        },
      );
    }
  }

  ChangePassParams _changePassParams() {
    return ChangePassParams(
      oldPass: oldPass.text,
      newPass: newPass.text,
    );
  }
}
