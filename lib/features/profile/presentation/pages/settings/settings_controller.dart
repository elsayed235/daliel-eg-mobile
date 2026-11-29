// ignore_for_file: use_build_context_synchronously

part of 'settings_imports.dart';

class SettingsController {
  /// Push notifications on / off. `closeNotify` on the user record is the
  /// stored value, so the switch starts from whatever the account says.
  final ObsValue<bool> notifyObs = ObsValue.withInit(true);

  /// "Tell me about new jobs / properties". Per-user switches the app never
  /// offered, although the endpoints were always there.
  final ObsValue<bool> jobAlertsObs = ObsValue.withInit(false);
  final ObsValue<bool> realEstateAlertsObs = ObsValue.withInit(false);

  final ObsValue<List<Lang>> langObs = ObsValue.withInit([
    Lang(name: "العربية", code: "ar"),
    Lang(name: "English", code: "en"),
  ]);

  void getInitialNotify(BuildContext context) {
    final user = context.read<UserCubit>().state.model;
    if (user == null) return;
    notifyObs.setValue(!user.closeNotify);
    notifyObs.refresh();
  }

  Future<void> getInitialAlerts(BuildContext context) async {
    if (context.read<DeviceCubit>().state.model.auth != true) return;
    final jobs = await SubscriptionAlerts.isEnabled(AlertKind.jobs);
    final realEstate = await SubscriptionAlerts.isEnabled(AlertKind.realEstate);
    jobAlertsObs.setValue(jobs);
    jobAlertsObs.refresh();
    realEstateAlertsObs.setValue(realEstate);
    realEstateAlertsObs.refresh();
  }

  /// Same optimistic pattern as the notification switch.
  Future<void> onToggleAlert(AlertKind kind, bool value) async {
    final obs = kind == AlertKind.jobs ? jobAlertsObs : realEstateAlertsObs;
    obs.setValue(value);
    obs.refresh();
    final result = await SubscriptionAlerts.setEnabled(kind, value);
    result.when(
      isSuccess: (_) {},
      isError: (error) {
        obs.setValue(!value);
        obs.refresh();
        AppSnackBar.showSimpleToast(msg: error.message);
      },
    );
  }

  /// Flips the switch straight away and reverts it if the call fails, so the
  /// control never feels stuck on a slow connection.
  Future<void> onToggleNotify(bool value, BuildContext context) async {
    notifyObs.setValue(value);
    notifyObs.refresh();
    final lang = context.read<DeviceCubit>().state.model.locale.languageCode;
    final result = await getIt<NotificationsRepository>()
        .changeNotify(enabled: value, lang: lang);
    result.when(
      isSuccess: (_) => _persistNotify(value, context),
      isError: (error) {
        notifyObs.setValue(!value);
        notifyObs.refresh();
        AppSnackBar.showSimpleToast(msg: error.message);
      },
    );
  }

  Future<void> _persistNotify(bool enabled, BuildContext context) async {
    final prefs = await SharedPreferences.getInstance();
    final stored = prefs.getString("user");
    if (stored == null) return;
    final user = UserModel.fromJson(json.decode(stored));
    user.closeNotify = !enabled;
    if (context.mounted) context.read<UserCubit>().onUpdateUserData(user);
    prefs.setString("user", json.encode(user));
  }

  void getInitialLang(BuildContext context) {
    var lang = context.read<DeviceCubit>().state.model.locale.languageCode;
    if (lang == "ar") {
      var value = langObs.getValue();
      value.where((e) => e.code == "ar").map((e) => e.selected = true).toList();
      langObs.setValue(value);
      langObs.refresh();
    } else {
      var value = langObs.getValue();
      value.where((e) => e.code == "en").map((e) => e.selected = true).toList();
      langObs.setValue(value);
      langObs.refresh();
    }
  }

  void onUpdateLang(int index, BuildContext context) {
    var value = langObs.getValue();
    for (var e in value) {
      e.selected = false;
    }
    value[index].selected = !value[index].selected;
    langObs.setValue(value);
    langObs.refresh();
    context.read<DeviceCubit>().updateLanguage(Locale(value[index].code));
    saveLang(value[index].code, context);
  }

  void saveLang(String lang, BuildContext context) async {
    SharedPreferences prefs = await SharedPreferences.getInstance();
    var user = prefs.getString("user");
    if (user == null) return; // guest: nothing to persist on the account
    UserModel userData = UserModel.fromJson(json.decode(user));
    userData.lang = lang;
    context.read<UserCubit>().onUpdateUserData(userData);
    prefs.setString("user", json.encode(userData));
  }
}

class Lang {
  final String name;
  final String code;
  bool selected = false;

  Lang({required this.name, required this.code});
}
