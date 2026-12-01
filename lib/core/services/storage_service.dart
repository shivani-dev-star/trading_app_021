
import 'package:shared_preferences/shared_preferences.dart';

class StorageService {
  static late SharedPreferences _preferences;

  static Future<void> init() async {
    _preferences = await SharedPreferences.getInstance();
  }

  static String? getString(String key) {
    return _preferences.getString(key);
  }

  static Future<bool> setString(
    String key,
    String value,
  ) async {
    return _preferences.setString(key, value);
  }

  static Future<bool> setInt(
    String key,
    int value,
  ) async {
    return _preferences.setInt(key, value);
  }

  static int getInt(
    String key, {
    int defaultValue = 0,
  }) {
    return _preferences.getInt(key) ?? defaultValue;
  }
}
