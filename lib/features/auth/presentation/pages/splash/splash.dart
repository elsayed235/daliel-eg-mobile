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
      backgroundColor: context.colors.background,
      body: Container(
        decoration: BoxDecoration(
          gradient: RadialGradient(
            radius: 0.9,
            colors: [context.colors.primarySoft, context.colors.background],
          ),
        ),
        child: Center(
          child: TweenAnimationBuilder<double>(
            tween: Tween(begin: 0.85, end: 1),
            duration: const Duration(milliseconds: 650),
            curve: Curves.easeOutBack,
            builder: (context, v, child) => Opacity(
              opacity: ((v - 0.85) / 0.15).clamp(0.0, 1.0),
              child: Transform.scale(scale: v, child: child),
            ),
            child: Hero(
              transitionOnUserGestures: true,
              tag: Res.logo,
              child: Image.asset(Res.logo, width: 140, height: 140),
            ),
          ),
        ),
      ),
    );
  }
}
