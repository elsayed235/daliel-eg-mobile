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
    final t = Translate.of(context);
    return Scaffold(
      backgroundColor: colors.background,
      body: SafeArea(
        bottom: false,
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.stretch,
          children: [
            // Centered title with the settings gear at the end.
            SizedBox(
              height: 56,
              child: Stack(
                alignment: AlignmentDirectional.centerStart,
                children: [
                  Padding(
                    padding: const EdgeInsetsDirectional.only(start: 16),
                    child: Text(t.account_section, style: AppTextStyle.s24_w700(color: colors.ink)),
                  ),
                  PositionedDirectional(
                    end: 8,
                    child: IconButton(
                      tooltip: t.settings,
                      onPressed: () => showSettingsSheet(context),
                      icon: const AppIcon(AppIcons.settings, size: 21, color: Color(0xFF2F6FE0)),
                    ),
                  ),
                ],
              ),
            ),
            MoreItemList(controller: controller),
          ],
        ),
      ),
    );
  }
}
