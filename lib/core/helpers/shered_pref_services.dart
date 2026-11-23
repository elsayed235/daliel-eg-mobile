import 'package:flutter_tdd/core/helpers/global_state.dart';
import 'package:injectable/injectable.dart';
import 'package:shared_preferences/shared_preferences.dart';

@lazySingleton
class SharedPrefServices {

  Future<void> saveString(String key, String value) async {
    final SharedPreferences prefs = await SharedPreferences.getInstance();
    prefs.setString(key, value);
  }

  Future<String?> getString(String key) async {
    final SharedPreferences prefs = await SharedPreferences.getInstance();
    return prefs.getString(key);
  }
  Future<void> clearUserData () async{
    final SharedPreferences prefs = await SharedPreferences.getInstance();
    prefs.clear();
    GlobalState.instance.set("token", null);
  }
}