// ignore_for_file: library_private_types_in_public_api

part of 'more_imports.dart';

@RoutePage(name: 'MoreRouter')
class More extends StatefulWidget {
  const More({super.key});

  @override
  _MoreState createState() => _MoreState();
}

class _MoreState extends State<More> {
  final MoreController controller = MoreController();

  @override
  void initState() {
    super.initState();
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: context.colors.background,
      body: SafeArea(
        bottom: false,
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.stretch,
          children: [
            MoreHeader(controller: controller),
            MoreItemList(controller: controller),
          ],
        ),
      ),
    );
  }
}
