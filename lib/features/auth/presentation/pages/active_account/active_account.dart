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
      backgroundColor: context.colors.white,
      appBar: const AuthAppBarWidget(),
      body: ListView(
        padding: const EdgeInsets.symmetric(horizontal: 15, vertical: 20),
        children: [
          AuthHeaderTitleWidget(
            title: Translate.of(context).enterSecurityCode,
            subTitle: "",
          ),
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
