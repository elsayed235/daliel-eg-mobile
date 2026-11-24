part of 'forget_password_imports.dart';

class ForgetPasswordController {
  GlobalKey<FormState> formKey = GlobalKey();
  final phone = TextEditingController();
  GlobalKey<CustomButtonState> btnKey = GlobalKey();

  final BaseBloc<String> phoneCubit = BaseBloc("");

  void onChangePhone(String value) {
    phoneCubit.successState(value);
  }

  Future<void> forgetPass(BuildContext context) async {
    if (formKey.currentState!.validate()) {
      OtpSession.phone = phone.text.trim();
      var result = await getIt<AuthRepository>().forgetPassword(ForgetPassParams(phone: phone.text));
      result.when(
        isSuccess: (data) {
          AppSnackBar.showSimpleToast(
            msg: Translate.of(context).sentSuccessfully,
            type: ToastType.success,
          );
          AutoRouter.of(context).push(
            ActiveAccount(
              userId: data!.userId,
              code: data.code.toString(),
            ),
          );
        },
        isError: (message) {
          return;
        },
      );
    }
  }
}
