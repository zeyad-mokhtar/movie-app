import 'package:dartz/dartz.dart';
import 'package:injectable/injectable.dart';
import 'package:movie/data/models/favourite_model/favourite_movie_model.dart';
import 'package:movie/data/models/movie_details/movie_details_model.dart';
import 'package:movie/data/source_data_concrete/moviedetails_data_source_contrect.dart';
import 'package:movie/domain/repository_concrete/moviedetails_repository.dart';

import '../../domain/entity/movie_entity.dart';
@Injectable(as:MovieDetailsRepository )
class MovieDetailsRepositoryImpl implements MovieDetailsRepository {
  MovieDetailsDataSource movieDetailsDataSource;
@factoryMethod
  MovieDetailsRepositoryImpl({required this.movieDetailsDataSource});
  @override
  Future<Either<String, MovieEntity>> addMovieToWishList(
      String token, FavouriteMovieModel movieRequest) async {
    var result =
        await movieDetailsDataSource.addMovieToWishList(token, movieRequest);
    return result.map(
      (model) {
        return MovieEntity(
          id: int.tryParse(model.movieId ?? '') ?? 0,
          image: model.imageUrl ?? '',
          rating: model.rating ?? 0.0,
        );
      },
    );
  }

  @override
  Future<Either<String, MovieDetailsModel>> getMovieDetails(
      int movieId, bool withImage, bool withCast) async {
    return await movieDetailsDataSource.getMovieDetails(
        movieId, withImage, withCast);
  }

  @override
  Future<Either<String, List<MovieEntity>>> getMovieSimilar(int movieId) async {
    var result = await movieDetailsDataSource.getMovieSimilar(movieId);

    return result.map((similarMovieList) =>
        similarMovieList.map((model) {
          return MovieEntity(
            id: model.id ?? 0,
            image: model.coverImage ?? '',
            rating: model.rating ?? 0.0,
          );
        }).toList()
    );
  }

  @override
  Future<bool> isMovieFavourite(String token, String movieId) async {
    return await movieDetailsDataSource.isMovieFavourite(token, movieId);
  }

  @override
  Future<String> removeMovie(String token, String movieId) async {
    return await movieDetailsDataSource.removeMovie(token, movieId);
  }
}
