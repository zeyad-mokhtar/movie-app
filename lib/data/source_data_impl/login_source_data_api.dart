import 'package:dartz/dartz.dart';
import 'package:injectable/injectable.dart';
import 'package:movie/data/models/login/user_login_request.dart';
import 'package:movie/data/models/login/user_login_response.dart';

import '../apis_service/apis_service.dart';
import '../source_data_concrete/login_source_data_remote.dart';

@Injectable(as: LoginSourceData)
class LoginSourceDataApiImpl implements LoginSourceData {
  ApisService apisService;

  @factoryMethod
  LoginSourceDataApiImpl({required this.apisService});

  @override
  Future<Either<String, UserLoginResponse>> signIn(
      UserLoginRequest userLoginRequest) async {
    var result = await apisService.login(userLoginRequest);
    return result;
  }
}
