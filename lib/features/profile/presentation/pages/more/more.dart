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
                    end: 16,
                    child: Material(
                      color: colors.surface,
                      shape: CircleBorder(side: BorderSide(color: colors.borderColor)),
                      child: InkWell(
                        customBorder: const CircleBorder(),
                        onTap: () => showSettingsSheet(context),
                        child: SizedBox(
                          width: 38,
                          height: 38,
                          child: Center(
                            child: AppIcon(AppIcons.settings, size: 19, color: colors.ink),
                          ),
                        ),
                      ),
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
