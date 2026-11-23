// ignore_for_file: use_build_context_synchronously, avoid_dynamic_calls

part of 'splash_imports.dart';

class SplashController {
  static Location location = Location();

  void manipulateSaveData(BuildContext context) async {
    SharedPreferences preferences = await SharedPreferences.getInstance();
    var cachedUserData = preferences.getString("user");
    try {
      location.requestPermission().then((_) {
        var value = location.getLocation().then((value) {
          context.read<CurrentLocCubit>().onUpdateLocation(
                lat: value.latitude ?? 0,
                lng: value.longitude ?? 0,
              );
        });
      });
    } catch (e) {
      AppSnackBar.showSimpleToast(msg: "open location");
    }
    if (cachedUserData != null) {
      try {
        _setUserData(context, UserModel.fromJson(json.decode(cachedUserData)));
      } catch (e) {
        _handleCachedData(context);
      }
    } else {
      _handleCachedData(context);
    }
  }

  void _handleCachedData(BuildContext context) async {
    await Future.delayed(const Duration(seconds: 2));
    context.read<DeviceCubit>().updateUserAuth(false);
    AutoRouter.of(context).push( Home(initialIndex: 0));
  }

  void updateLang(BuildContext context, String lang) {
    context.read<DeviceCubit>().updateLanguage(Locale(lang));
  }

  void _setUserData(BuildContext context, UserModel? data) async {
    SharedPreferences prefs = await SharedPreferences.getInstance();
    context.read<DeviceCubit>().updateUserAuth(true);
    context.read<UserCubit>().onUpdateUserData(data!);
    updateLang(context, data.lang);
    prefs.setString("token", data.token);
    GlobalState.instance.set('token', data.token);
    await Future.delayed(const Duration(seconds: 4));
    AutoRouter.of(context).push( Home(initialIndex: 0));
  }
}
