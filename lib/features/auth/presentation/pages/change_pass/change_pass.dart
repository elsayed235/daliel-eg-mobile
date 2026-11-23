part of 'change_pass_imports.dart';

@RoutePage(name: 'ChangePassRoute')
class ChangePass extends StatefulWidget {
  const ChangePass({super.key});

  @override
  State<ChangePass> createState() => _ChangePassState();
}

class _ChangePassState extends State<ChangePass> {
  final ChangePassController controller = ChangePassController();

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: const AppBarWidget(),
      body: ListView(
        padding: const EdgeInsets.symmetric(
          horizontal: 16,
          vertical: 15,
        ),
        physics: const BouncingScrollPhysics(
          parent: AlwaysScrollableScrollPhysics(),
        ),
        children: [
          ChangePassForm(controller: controller),
          SaveBtnWidget(controller: controller),
        ],
      ),
    );
  }
}
