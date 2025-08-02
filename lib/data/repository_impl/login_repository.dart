import 'package:dartz/dartz.dart';
import 'package:injectable/injectable.dart';
import 'package:movie/data/models/login/user_login_request.dart';
import 'package:movie/data/models/login/user_login_response.dart';
import 'package:movie/data/source_data_concrete/auth_source_data_contrect/login_source_data_local.dart';

import '../../domain/repository_concrete/login_repository.dart';
import '../source_data_concrete/login_source_data_remote.dart';

@Injectable(as: LoginRepository)
class LoginRepositoryImpl implements LoginRepository {
  LoginSourceData loginSourceData;
  LoginSourceDataLocal loginSourceDataLocal;

  @factoryMethod
  LoginRepositoryImpl(
      {required this.loginSourceData, required this.loginSourceDataLocal});

  @override
  Future<Either<String, UserLoginResponse>> login(
      UserLoginRequest userLoginRequest) async {
    var result = await loginSourceData.signIn(userLoginRequest);
    return result;
  }

  @override
  Future<void> saveToken(String token) {
    return loginSourceDataLocal.saveToken(token);
  }

  @override
  Future<String> getToken() {
    return loginSourceDataLocal.getToken();
  }
}
