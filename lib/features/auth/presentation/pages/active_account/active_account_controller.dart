part of 'active_account_imports.dart';

class ActiveAccountController {
  final TextEditingController pinCodeController = TextEditingController();
  final GlobalKey<CustomButtonState> btnKey = GlobalKey();
  String? code;
  final BaseBloc<bool> codeCubit = BaseBloc(false);

  /// Seconds until "resend" is allowed again.
  final ObsValue<int> resendIn = ObsValue.withInit(60);
  Timer? _timer;

  /// Who we are verifying. The code itself is never held here: the server
  /// sends it by SMS and checks it, so the app only carries the user id.
  late String userId;

  void init(String user) {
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

  /// Asks the server to send a new code to the same phone.
  Future<void> resend(BuildContext context) async {
    final phone = OtpSession.phone;
    if (phone == null || phone.isEmpty || resendIn.getValue() > 0) return;
    final result = await getIt<AuthRepository>().forgetPassword(ForgetPassParams(phone: phone));
    if (!context.mounted) return;
    result.when(
      isSuccess: (data) {
        if (data != null) userId = data.userId;
        pinCodeController.clear();
        codeCubit.successState(false);
        AppSnackBar.showSimpleToast(
          msg: Translate.of(context).sentSuccessfully,
          type: ToastType.success,
        );
        _startCountdown();
      },
      // The server refuses when it could not actually send the SMS, so the
      // user is told instead of waiting for a code that never arrives.
      isError: (error) => AppSnackBar.showSimpleToast(msg: error.message),
    );
  }

  void onComplete(String value) {
    codeCubit.successState(value.length == 4);
    code = value;
  }

  /// Moves on to the new-password step.
  ///
  /// The code is **not** checked here any more: it used to be compared against
  /// a value the API returned, which meant the code had to travel to the app
  /// at all — anyone who knew a phone number could read it from the response
  /// and take over the account. The server is now the only thing that knows
  /// the code, and it verifies it when the password is actually changed.
  void verify(BuildContext context) {
    final entered = pinCodeController.text.trim();
    if (entered.length < 4) {
      AppSnackBar.showSimpleToast(
        msg: Translate.of(context).wrong_code,
        type: ToastType.error,
      );
      return;
    }
    AutoRouter.of(context).push(ResetPassword(userId: userId, code: entered));
  }
}
