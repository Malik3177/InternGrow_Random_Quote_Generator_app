import 'package:shared_preferences/shared_preferences.dart';


class ThemeService {

  static const String key = "dark_mode";


  Future<bool> getTheme() async {

    final prefs = await SharedPreferences.getInstance();

    return prefs.getBool(key) ?? false;

  }



  Future<void> saveTheme(bool value) async {

    final prefs = await SharedPreferences.getInstance();

    await prefs.setBool(key, value);

  }

}