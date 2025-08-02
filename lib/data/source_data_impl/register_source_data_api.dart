import 'package:dartz/dartz.dart';
import 'package:injectable/injectable.dart';
import 'package:movie/data/models/register/user_regester_request.dart';
import 'package:movie/data/models/register/user_regester_response.dart';
import 'package:movie/data/source_data_concrete/register_source_data.dart';

import '../apis_service/apis_service.dart';

@Injectable(as: RegisterSourceData)
class RegisterSourceDataApiImpl implements RegisterSourceData {
  ApisService apisService;

  @factoryMethod
  RegisterSourceDataApiImpl({required this.apisService});

  @override
  Future<Either<String, UserRegisterResponse>> register(
      UserRegesterRequest userRegesterRequest) async {
    var result = await apisService.regesterUser(userRegesterRequest);
    return result;
  }
}
