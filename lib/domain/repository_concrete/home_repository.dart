import 'package:dartz/dartz.dart';

import '../entity/movie_entity.dart';


abstract class HomeTabRepository {
  Future<Either<String, List<MovieEntity>>> getHomeMovie(
      {String genre = '', int limit = 20, String sortedby = ''});
}
