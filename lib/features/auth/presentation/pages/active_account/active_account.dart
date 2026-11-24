part of 'active_account_imports.dart';

@RoutePage()
class ActiveAccount extends StatefulWidget {
  final String userId;
  final String code;

  const ActiveAccount({super.key, required this.userId, required this.code});

  @override
  State<StatefulWidget> createState() => _ActiveAccountState();
}

class _ActiveAccountState extends State<ActiveAccount> {
  final ActiveAccountController controller = ActiveAccountController();

  @override
  void initState() {
    super.initState();
    controller.init(widget.code, widget.userId);
  }

  @override
  void dispose() {
    controller.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: context.colors.surface,
      appBar: const AuthAppBarWidget(),
      body: ListView(
        padding: const EdgeInsets.fromLTRB(24, 16, 24, 32),
        children: [
          AuthHeader(
            title: Translate.of(context).verify_code,
            subtitle: Translate.of(context).verify_code_subtitle,
          ),
          const SizedBox(height: 28),
          PinFieldWidget(
            onComplete: controller.onComplete,
            pinCodeController: controller.pinCodeController,
          ),
          const SizedBox(height: 8),
          // "Didn't get the code? Resend" with a 60s countdown.
          ObsValueConsumer<int>(
            observable: controller.resendIn,
            builder: (context, seconds) {
              final colors = context.colors;
              final t = Translate.of(context);
              return Column(
                children: [
                  Text(t.didnt_get_code, style: AppTextStyle.s13_w500(color: colors.textColor).copyWith(fontWeight: FontWeight.w400)),
                  TextButton(
                    onPressed: seconds > 0 ? null : () => controller.resend(context),
                    style: TextButton.styleFrom(
                      backgroundColor: Colors.transparent,
                      disabledBackgroundColor: Colors.transparent,
                      minimumSize: const Size(44, 36),
                    ),
                    child: Text(
                      seconds > 0 ? t.resend_in(seconds) : t.resend_code,
                      style: AppTextStyle.s13_w500(color: seconds > 0 ? colors.grey : colors.primary).copyWith(
                        fontWeight: FontWeight.w600,
                        decoration: seconds > 0 ? null : TextDecoration.underline,
                        decorationColor: colors.primary,
                      ),
                    ),
                  ),
                ],
              );
            },
          ),
          BuildActiveButton(
            controller: controller,
            rightCode: controller.rightCode,
            userId: controller.userId,
          ),
        ],
      ),
    );
  }
}
