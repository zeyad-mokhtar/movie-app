import 'package:dartz/dartz.dart';
import 'package:movie/data/models/register/user_regester_request.dart';
import 'package:movie/data/models/register/user_regester_response.dart';

abstract class RegisterRepository {
  Future<Either<String, UserRegisterResponse>> register(
      UserRegesterRequest request);
}
