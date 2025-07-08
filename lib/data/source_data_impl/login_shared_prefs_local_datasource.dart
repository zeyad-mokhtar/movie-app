import 'package:shared_preferences/shared_preferences.dart';

import '../source_data_concrete/auth_source_data_contrect/login_source_data_local.dart';

class LoginSharedPrefsLocalDatasource implements LoginSourceDataLocal {

  @override
  void saveToken(String token) async {
    SharedPreferences sharedPrefs = await SharedPreferences.getInstance();
    await sharedPrefs.setString("token", token);
  }

  @override
  Future<String> getToken() async {
    SharedPreferences sharedPrefs = await SharedPreferences.getInstance();
    return sharedPrefs.getString("token")??'';
  }
}
