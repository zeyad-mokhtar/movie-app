import 'package:dartz/dartz.dart';
import 'package:injectable/injectable.dart';
import 'package:movie/data/models/login/user_login_request.dart';

import '../../data/models/login/user_login_response.dart';
import '../repository_concrete/login_repository.dart';

@injectable
class LoginUseCase {
  LoginRepository repository;

  @factoryMethod
  LoginUseCase({required this.repository});

  Future<Either<String, UserLoginResponse>> invoke(
      UserLoginRequest userLoginRequest) {
    return repository.login(userLoginRequest);
  }
  Future<void> saveToken(String token)async{
   await repository.saveToken(token) ;
  }


}
