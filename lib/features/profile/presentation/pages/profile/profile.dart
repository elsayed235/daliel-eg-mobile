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
    return WillPopScope(
      child: ObsValueConsumer(
        observable: controller.introPageBloc,
        builder: (context, data) {
          return AnimatedSwitcher(
            duration: const Duration(seconds: 1),
            child: controller.introScreens()[data.index],
          );
        },
      ),
      onWillPop: () async => await SystemNavigator.pop().then((value) => true),
    );
  }
}
