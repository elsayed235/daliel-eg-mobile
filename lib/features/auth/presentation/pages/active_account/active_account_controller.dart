part of 'active_account_imports.dart';

class ActiveAccountController {
  final TextEditingController pinCodeController = TextEditingController();
  final GlobalKey<CustomButtonState> btnKey = GlobalKey();
  String? code;
  final BaseBloc<bool> codeCubit = BaseBloc(false);

  /// Seconds until "resend" is allowed again.
  final ObsValue<int> resendIn = ObsValue.withInit(60);
  Timer? _timer;

  /// Current expected code / user id (replaced when a new code is sent).
  late String rightCode;
  late String userId;

  void init(String code, String user) {
    rightCode = code;
    userId = user;
    _startCountdown();
  }

  void dispose() => _timer?.cancel();

  void _startCountdown() {
    _timer?.cancel();
    resendIn.setValue(60);
    _timer = Timer.periodic(const Duration(seconds: 1), (t) {
      final left = resendIn.getValue() - 1;
      resendIn.setValue(left < 0 ? 0 : left);
      if (left <= 0) t.cancel();
    });
  }

  /// Requests a new code for the same phone (forgot-password endpoint).
  Future<void> resend(BuildContext context) async {
    final phone = OtpSession.phone;
    if (phone == null || phone.isEmpty || resendIn.getValue() > 0) return;
    final result = await getIt<AuthRepository>().forgetPassword(ForgetPassParams(phone: phone));
    if (!context.mounted) return;
    result.when(
      isSuccess: (data) {
        if (data != null) {
          rightCode = data.code.toString();
          userId = data.userId;
        }
        pinCodeController.clear();
        codeCubit.successState(false);
        AppSnackBar.showSimpleToast(msg: Translate.of(context).sentSuccessfully, type: ToastType.success);
        _startCountdown();
      },
      isError: (error) => AppSnackBar.showSimpleToast(msg: error.message),
    );
  }

  void onComplete(String value) {
    codeCubit.successState(value.length == 4);
    code = value;
  }

  void validateCode(String _, String __, BuildContext context) {
    if (pinCodeController.text.trim() != rightCode.trim()) {
      AppSnackBar.showSimpleToast(
        msg: Translate.of(context).wrong_code,
        type: ToastType.error,
      );
      return;
    }
    AutoRouter.of(context).push(ResetPassword(userId: userId, code: code!));
  }
}
