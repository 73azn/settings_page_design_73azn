import 'package:shared_preferences/shared_preferences.dart';

abstract class Helper {
  static SharedPreferences? pref;
  static saveTheme(String theme) async {
    await pref?.setString("theme", theme);
  }

  static String loadTheme() {
    return pref?.getString("theme") ?? 'dark';
  }

  static Future<void> init() async {
    pref = await SharedPreferences.getInstance();
  }
}
