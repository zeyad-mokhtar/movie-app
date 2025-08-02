import 'package:dartz/dartz.dart';
import 'package:movie/data/models/login/user_login_request.dart';
import 'package:movie/data/models/login/user_login_response.dart';

abstract class LoginSourceData {
  Future<Either<String, UserLoginResponse>> signIn(
      UserLoginRequest userLoginRequest);





}
