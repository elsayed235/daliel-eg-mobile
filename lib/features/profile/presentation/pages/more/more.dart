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
  Widget build(BuildContext context) {
    final colors = context.colors;
    return Scaffold(
      backgroundColor: colors.background,
      body: SafeArea(
        bottom: false,
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.stretch,
          children: [
            Padding(
              padding: const EdgeInsets.symmetric(vertical: 14),
              child: Text(
                Translate.of(context).account_section,
                textAlign: TextAlign.center,
                style: AppTextStyle.s18_w700(color: colors.ink),
              ),
            ),
            MoreItemList(controller: controller),
          ],
        ),
      ),
    );
  }
}
