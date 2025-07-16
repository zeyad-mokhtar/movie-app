import 'package:dartz/dartz.dart';
import 'package:movie/domain/entity/hometab_entity.dart';

abstract class HomeTabRepository {
  Future<Either<String, List<HomeTabEntity>>> getHomeMovie(
      {String genre = '', int limit = 20, String sortedby = ''});
}
