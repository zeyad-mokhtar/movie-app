
import 'package:dartz/dartz.dart';

import '../../data/models/favourite_model/favourite_movie_model.dart';
import '../../data/models/movie_details/movie_details_model.dart';
import '../entity/movie_entity.dart';

abstract class MovieDetailsRepository {
  Future<Either<String, MovieDetailsModel>> getMovieDetails(
      int movieId, bool withImage, bool withCast);

  Future<Either<String, List<MovieEntity>>> getMovieSimilar(
      int movieId,
      );

  Future<Either<String, MovieEntity>> addMovieToWishList(
      String token, FavouriteMovieModel movieRequest);

  Future<String> removeMovie(
      String token, String movieId);

  Future<bool>  isMovieFavourite(
      String token, String movieId);
}
