import 'package:dartz/dartz.dart';
import 'package:movie/data/models/home_tab/movie_data_model.dart';

abstract class HomeTabDataSource {
  Future<Either<String, List<MovieDataModel>>> getHomeMovie(
      {String genre = '', int limit = 20, String sortedby = ''});
}
