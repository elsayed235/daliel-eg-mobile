part of 'settings_imports.dart';

@RoutePage(name: 'SettingsRoute')
class Settings extends StatefulWidget {
  const Settings({super.key});

  @override
  State<Settings> createState() => _SettingsState();
}

class _SettingsState extends State<Settings> {
  final SettingsController controller = SettingsController();

  @override
  void initState() {
    controller.getInitialLang(context);
    super.initState();
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        centerTitle: false,
        title: Text(
          Translate.of(context).settings,
          style: AppTextStyle.s14_w600(color: context.colors.black),
        ),
        backgroundColor: Colors.transparent,
        elevation: 0,
        leading: BuildAppBarIcon(
          onTab: () {
            Navigator.of(context).pop();
          },
          icon: AppIcon(
            AppIcons.back,
            color: context.colors.white,
          ),
        ),
      ),
      body: Padding(
        padding: const EdgeInsets.symmetric(horizontal: 15.0),
        child: ObsValueConsumer(
          observable: controller.langObs,
          builder: (context, langaugesObs) => Column(children: [
            InputHeaderWidget(
              title: Translate.of(context).label_app_language,
            ),
            ...List.generate(
              langaugesObs.length,
              (index) => LangCard(
                lang: langaugesObs[index],
                onRefresh: () => controller.onUpdateLang(index, context),
              ),
            )
          ]),
        ),
      ),
    );
  }
}
