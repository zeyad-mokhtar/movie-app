import 'package:dartz/dartz.dart';
import 'package:movie/data/models/login/user_login_request.dart';
import 'package:movie/data/models/login/user_login_response.dart';
import 'package:movie/data/source_data_concrete/login_source_data.dart';
import 'package:movie/repository_concrete/login_repository.dart';

class LoginRepositoryImpl implements LoginRepository {
  LoginSourceData loginSourceData;

  LoginRepositoryImpl({required this.loginSourceData});

  @override
  Future<Either<String, UserLoginResponse>> login(
      UserLoginRequest userLoginRequest) async {
    var result = await loginSourceData.signIn(userLoginRequest);
    return result;
  }
}
