part of 'profile_imports.dart';

@RoutePage(name: "ProfileRoute")
class Profile extends StatefulWidget {
  final bool? forLogin;

  const Profile({this.forLogin, super.key});

  @override
  State<Profile> createState() => _ProfileState();
}

class _ProfileState extends State<Profile> {
  ProfileController controller = ProfileController();

  @override
  void initState() {
    var context = getIt<GlobalContext>().context();
    if (context.read<DeviceCubit>().state.model.auth) {
      controller.introPageBloc.setValue(IntroScreens.more);
      controller.introPageBloc.refresh();
    }
    if (widget.forLogin == true) {
      controller.introPageBloc.setValue(IntroScreens.login);
    }
    controller.getInitialLang(context);
    super.initState();
  }

  @override
  Widget build(BuildContext context) {
    // No WillPopScope here: this tab lives inside Home, which already handles
    // back ("tap again to exit"). The old SystemNavigator.pop() exited the app
    // on the first back press from anywhere once this tab had been opened.
    return ObsValueConsumer(
      observable: controller.introPageBloc,
      builder: (context, data) {
        return AnimatedSwitcher(
          duration: AppMotion.slow,
          switchInCurve: AppMotion.enter,
          switchOutCurve: AppMotion.exit,
          child: KeyedSubtree(key: ValueKey(data), child: controller.introScreens()[data.index]),
        );
      },
    );
  }
}
