import 'package:dartz/dartz.dart';
import 'package:movie/data/models/register/user_regester_request.dart';

import '../../data/models/register/user_regester_response.dart';
import '../../repository_concrete/register_repository.dart';

class RegisterUseCase {
  RegisterRepository repository;

  RegisterUseCase({required this.repository});

  Future<Either<String, UserRegisterResponse>> invoke(
      UserRegesterRequest registerRequest) {
    return repository.register(registerRequest);
  }
}
