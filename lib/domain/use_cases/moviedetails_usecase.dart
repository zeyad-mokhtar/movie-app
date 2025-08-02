import 'package:dartz/dartz.dart';
import 'package:injectable/injectable.dart';
import 'package:movie/data/models/movie_details/movie_details_model.dart';

import 'package:movie/domain/repository_concrete/moviedetails_repository.dart';

import '../../data/models/favourite_model/favourite_movie_model.dart';
import '../entity/movie_entity.dart';
@injectable
class MovieDetailsUseCase {
  MovieDetailsRepository repository;
@factoryMethod
  MovieDetailsUseCase({required this.repository});

  Future<Either<String, MovieDetailsModel>> getMovieDetails(
      int movieId, bool withImage, bool withCast) {
    return repository.getMovieDetails(movieId, withImage, withCast);
  }

  Future<Either<String, List<MovieEntity>>> getMovieSimilar(
    int movieId,
  ) {
    return repository.getMovieSimilar(movieId);
  }

  Future<Either<String, MovieEntity>> addMovieToWishList(
      String token, FavouriteMovieModel movieRequest) {
    return repository.addMovieToWishList(token, movieRequest);
  }

  Future<String> removeMovie(String token, String movieId) {
    return repository.removeMovie(token, movieId);
  }

  Future<bool> isMovieFavourite(String token, String movieId) {
    return repository.isMovieFavourite(token, movieId);
  }
}
