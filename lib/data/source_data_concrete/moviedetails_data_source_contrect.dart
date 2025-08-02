import 'package:dartz/dartz.dart';

import '../models/favourite_model/favourite_movie_model.dart';
import '../models/movie_details/movie_details_model.dart';
import '../models/movie_suggestions/similar_movie_model.dart';

abstract class MovieDetailsDataSource {
  Future<Either<String, MovieDetailsModel>> getMovieDetails(
      int movieId, bool withImage, bool withCast);

  Future<Either<String, List<SimilarMovieModel>>> getMovieSimilar(
    int movieId,
  );

  Future<Either<String, FavouriteMovieModel>> addMovieToWishList(
      String token, FavouriteMovieModel movieRequest);

  Future<String> removeMovie(
      String token, String movieId);

  Future<bool>  isMovieFavourite(
      String token, String movieId);
}
