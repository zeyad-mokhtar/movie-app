import 'package:dartz/dartz.dart';
import 'package:movie/data/models/login/user_login_request.dart';
import 'package:movie/data/models/login/user_login_response.dart';

abstract class LoginRepository {
  Future<Either<String, UserLoginResponse>> login(
      UserLoginRequest userLoginRequest);


  Future<void> saveToken(String token);
  Future<String> getToken();
}
