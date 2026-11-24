// ignore_for_file: use_build_context_synchronously

part of 'settings_imports.dart';

class SettingsController {
  final ObsValue<List<Lang>> langObs = ObsValue.withInit([
    Lang(name: "العربية", code: "ar"),
    Lang(name: "English", code: "en"),
  ]);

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
