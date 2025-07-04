import 'package:dartz/dartz.dart';

import '../models/register/user_regester_request.dart';
import '../models/register/user_regester_response.dart';

abstract class RegisterSourceData {
  Future<Either<String, UserRegisterResponse>> register(
      UserRegesterRequest userRegesterRequest);
}
