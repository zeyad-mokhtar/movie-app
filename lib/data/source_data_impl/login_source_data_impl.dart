import 'package:dartz/dartz.dart';
import 'package:injectable/injectable.dart';

import '../models/login/user_login_request.dart';
import '../models/login/user_login_response.dart';
import '../source_data_concrete/auth_source_data_contrect/login_source_data_local.dart';
import '../source_data_concrete/login_source_data_remote.dart';
// @LazySingleton(as: LoginSourceData)
class LoginSourceDataImpl implements LoginSourceData {
  final LoginSourceData remote;
  final LoginSourceDataLocal local;

  LoginSourceDataImpl({required this.remote, required this.local});

  @override
  Future<Either<String, UserLoginResponse>> signIn(UserLoginRequest request) async {
    final result = await remote.signIn(request);

    return await result.fold(
          (error) async => Left(error),
          (response) async {
         await local.saveToken(response.token!);
        return Right(response);
      },
    );
  }
}
