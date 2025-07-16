import 'package:dartz/dartz.dart';
import 'package:movie/data/models/home_tab/movie_data_model.dart';

abstract class BrowseDataSource {
  Future<Either<String, List<MovieDataModel>>> browseMovies(String genre);
}
