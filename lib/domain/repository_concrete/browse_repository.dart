import 'package:dartz/dartz.dart';

import '../entity/movie_entity.dart';

abstract class BrowseRepository {

  Future<Either<String,List<MovieEntity>>>browseMovie(String genre);


}