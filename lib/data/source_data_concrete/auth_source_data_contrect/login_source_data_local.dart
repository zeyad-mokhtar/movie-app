abstract class LoginSourceDataLocal {
  Future<void> saveToken(String token);

  Future<String> getToken();
}
