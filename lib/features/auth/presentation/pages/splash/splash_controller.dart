// ignore_for_file: use_build_context_synchronously, avoid_dynamic_calls

part of 'splash_imports.dart';

class SplashController {
  static Location location = Location();

  /// Short brand moment only. The splash used to block for 2s (guests) and
  /// 4s (logged-in users) on top of app start-up – a big reason people
  /// abandoned the app on first open.
  static const Duration _minSplash = Duration(milliseconds: 900);

  void manipulateSaveData(BuildContext context) async {
    final started = DateTime.now();
    final locCubit = context.read<CurrentLocCubit>();

    // Use the last known location immediately so home requests have real
    // coordinates and a stable cache key, then refresh GPS in the background.
    await locCubit.restoreLastKnown();
    _refreshLocationInBackground(locCubit);

    // First launch plays the onboarding film: open it now, while the splash
    // is still up, so its first frame is ready when the page appears.
    final firstLaunch = await Onboarding.shouldShow();
    if (firstLaunch) OnboardingVideo.warmUp();

    SharedPreferences preferences = await SharedPreferences.getInstance();
    var cachedUserData = preferences.getString("user");
    if (cachedUserData != null) {
      try {
        await _setUserData(context, UserModel.fromJson(json.decode(cachedUserData)));
      } catch (e) {
        context.read<DeviceCubit>().updateUserAuth(false);
      }
    } else {
      context.read<DeviceCubit>().updateUserAuth(false);
    }

    final elapsed = DateTime.now().difference(started);
    if (elapsed < _minSplash) await Future.delayed(_minSplash - elapsed);
    if (!context.mounted) return;
    // First launch: onboarding first (it goes to home when finished).
    if (firstLaunch) {
      // Never longer than a beat: the film is local, this only covers a slow
      // decoder start.
      await OnboardingVideo.warmUp().timeout(const Duration(milliseconds: 1200), onTimeout: () {});
      if (!context.mounted) return;
      // Pushed, not pushReplacement: the onboarding is an imperative route
      // that sits above the router's own pages, and finishing it pops back to
      // whatever the router points at by then. Replacing the splash left
      // nothing underneath, so the finish button had nowhere to go.
      Navigator.of(context).push(
        PageRouteBuilder(
          transitionDuration: const Duration(milliseconds: 400),
          pageBuilder: (_, __, ___) => const OnboardingVideo(),
          transitionsBuilder: (_, a, __, child) => FadeTransition(opacity: a, child: child),
        ),
      );
      return;
    }
    if (!context.mounted) return;
    // replace (not push) so the splash is not kept underneath home.
    AutoRouter.of(context).replaceAll([Home(initialIndex: 0)]);
  }

  void _refreshLocationInBackground(CurrentLocCubit locCubit) {
    // Errors here are asynchronous; a sync try/catch never caught them.
    location.requestPermission().then((status) async {
      if (status == PermissionStatus.granted || status == PermissionStatus.grantedLimited) {
        final value = await location.getLocation();
        if (value.latitude != null && value.longitude != null) {
          locCubit.onUpdateLocation(lat: value.latitude!, lng: value.longitude!);
        }
      }
    }).catchError((_) {});
  }

  void updateLang(BuildContext context, String lang) {
    context.read<DeviceCubit>().updateLanguage(Locale(lang));
  }

  Future<void> _setUserData(BuildContext context, UserModel? data) async {
    SharedPreferences prefs = await SharedPreferences.getInstance();
    context.read<DeviceCubit>().updateUserAuth(true);
    context.read<UserCubit>().onUpdateUserData(data!);
    updateLang(context, data.lang);
    await prefs.setString("token", data.token);
    GlobalState.instance.set('token', data.token);
    // A restored session counts too: the token may have rotated while the
    // app was closed.
    PushTokenSync.start();
  }
}
