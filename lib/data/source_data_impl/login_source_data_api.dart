import 'package:dartz/dartz.dart';
import 'package:movie/apis_service/apis_service.dart';
import 'package:movie/data/models/login/user_login_request.dart';
import 'package:movie/data/models/login/user_login_response.dart';
import 'package:movie/data/source_data_concrete/login_source_data.dart';

class LoginSourceDataApiImpl implements LoginSourceData {
  ApisService apisService;

  LoginSourceDataApiImpl({required this.apisService});

  @override
  Future<Either<String, UserLoginResponse>> signIn(
      UserLoginRequest userLoginRequest) async {
    var result = await apisService.loginUser(userLoginRequest);
    return result;
  }
}
