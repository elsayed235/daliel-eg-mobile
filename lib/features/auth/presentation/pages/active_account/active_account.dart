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
          BuildActiveButton(
            controller: controller,
            rightCode: widget.code,
            userId: widget.userId,
          ),
        ],
      ),
    );
  }
}
