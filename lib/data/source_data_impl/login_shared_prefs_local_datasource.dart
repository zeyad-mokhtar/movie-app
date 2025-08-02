import 'package:injectable/injectable.dart';
import 'package:shared_preferences/shared_preferences.dart';

import '../source_data_concrete/auth_source_data_contrect/login_source_data_local.dart';

@LazySingleton(as: LoginSourceDataLocal)
class LoginSharedPrefsLocalDatasource implements LoginSourceDataLocal {
  @override
  Future<void> saveToken(String token) async {
    SharedPreferences sharedPrefs = await SharedPreferences.getInstance();
    await sharedPrefs.setString("token", token);
  }

  @override
  Future<String> getToken() async {
    SharedPreferences sharedPrefs = await SharedPreferences.getInstance();
    return sharedPrefs.getString("token") ?? '';
  }
}
