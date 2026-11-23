part of 'reset_password_imports.dart';

class ResetPasswordController {
  TextEditingController password = TextEditingController();
  TextEditingController confirmPassword = TextEditingController();
  GlobalKey<CustomButtonState> btnKey = GlobalKey();
  GlobalKey<FormState> formKey = GlobalKey();
  final ObsValue<bool> passObs = ObsValue.withInit(true);
  final ObsValue<bool> confirmPassObs = ObsValue.withInit(true);




  void resetPassword(BuildContext context, String code, String userId ) async{
    if(formKey.currentState!.validate()){
      var params = _resetPasswordParams(userId, code);
      var result = await getIt<AuthRepository>().changePasswordByCode(params);
      result.when(
        isSuccess: (data) {
          AppSnackBar.showSimpleToast(
            msg: Translate.of(context).sentSuccessfully,
            type: ToastType.success,
          );
          AutoRouter.of(context).push(ProfileRoute(forLogin: true));
        },
        isError: (message) {
          return;
        },
      );
    }
  }

  ResetPasswordParams _resetPasswordParams(
    String userId,
    String code,
  ) {
    return ResetPasswordParams(
      userId: userId,
      code: code,
      newPassword: password.text,
    );
  }
}
