import 'package:dartz/dartz.dart';
import 'package:injectable/injectable.dart';
import 'package:movie/data/models/register/user_regester_request.dart';
import 'package:movie/data/models/register/user_regester_response.dart';

import '../../domain/repository_concrete/register_repository.dart';
import '../source_data_concrete/register_source_data.dart';

@Injectable(as: RegisterRepository)
class RegisterRepositoryImpl implements RegisterRepository {
  RegisterSourceData dataSource;

  @factoryMethod
  RegisterRepositoryImpl({required this.dataSource});

  @override
  Future<Either<String, UserRegisterResponse>> register(
      UserRegesterRequest request) async {
    var result = await dataSource.register(request);
    return result;
  }
}
