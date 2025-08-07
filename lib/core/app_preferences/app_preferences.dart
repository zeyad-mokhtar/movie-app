import 'package:shared_preferences/shared_preferences.dart';

class AppPreferences {
  static const _onBoardingKey = 'onBoardingShown';
  static const _authKey = 'authShown';

  Future<bool> isOnBoardingShown() async {
    final prefs = await SharedPreferences.getInstance();
    return prefs.getBool(_onBoardingKey) ?? false;
  }

  Future<void> setOnBoardingShown() async {
    final prefs = await SharedPreferences.getInstance();
    await prefs.setBool(_onBoardingKey, true);
  }

  Future<bool> isAuthShown() async {
    final prefs = await SharedPreferences.getInstance();
    return prefs.getBool(_authKey) ?? false;
  }

  Future<void> setAuthShown() async {
    final prefs = await SharedPreferences.getInstance();
    await prefs.setBool(_authKey, true);
  }
}
