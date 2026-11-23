part of 'active_account_imports.dart';

class ActiveAccountController {
  final TextEditingController pinCodeController = TextEditingController();
  final GlobalKey<CustomButtonState> btnKey = GlobalKey();
  String? code;
  final BaseBloc<bool> codeCubit = BaseBloc(false);

  void onComplete(String value) {
    codeCubit.successState(value.length == 4);
    code = value;
  }

  void validateCode(String rightCode, String userId, BuildContext context) {
    if (pinCodeController.text.trim() != rightCode.trim()) {
      AppSnackBar.showSimpleToast(
        msg: "Wrong security code",
        type: ToastType.error,
      );
      return;
    } else {
      AutoRouter.of(context).push(
        ResetPassword(
          userId: userId,
          code: code!,
        ),
      );
    }
  }
}
