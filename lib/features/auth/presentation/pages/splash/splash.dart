part of 'splash_imports.dart';

@RoutePage(name: 'SplashRoute')
class Splash extends StatefulWidget {
  const Splash({super.key});

  @override
  // ignore: library_private_types_in_public_api
  _SplashState createState() => _SplashState();
}

class _SplashState extends State<Splash> {
  final SplashController controller = SplashController();

  @override
  void initState() {
    controller.manipulateSaveData(context);
    super.initState();
  }

  @override
  void didChangeDependencies() {
    precacheImage(const AssetImage(Res.logo), context);
    super.didChangeDependencies();
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      body: AnimatedContainer(
        color: context.colors.white,
        height: MediaQuery.of(context).size.height,
        duration: const Duration(milliseconds: 1000),
        child: Center(
          child: Hero(
            transitionOnUserGestures: true,
            tag: Res.logo,
            child: Image.asset(
              Res.logo,
              width: 150,
              height: 150,
            ),
          ),
        ),
      ),
    );
  }
}
