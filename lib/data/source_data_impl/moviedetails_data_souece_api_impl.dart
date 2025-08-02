import 'package:dartz/dartz.dart';
import 'package:injectable/injectable.dart';
import 'package:movie/data/apis_service/apis_service.dart';
import 'package:movie/data/models/favourite_model/favourite_movie_model.dart';
import 'package:movie/data/models/movie_details/movie_details_model.dart';
import 'package:movie/data/models/movie_suggestions/similar_movie_model.dart';
import 'package:movie/data/source_data_concrete/moviedetails_data_source_contrect.dart';
@Injectable(as:MovieDetailsDataSource )
class MovieDetailsDataSourceApiImpl implements MovieDetailsDataSource {
  ApisService apisService;
@factoryMethod
  MovieDetailsDataSourceApiImpl({required this.apisService});

  @override
  Future<Either<String, FavouriteMovieModel>> addMovieToWishList(
      String token, FavouriteMovieModel movieRequest) async {
    return await apisService.addMovieToWishList(token, movieRequest);
  }

  @override
  Future<Either<String, MovieDetailsModel>> getMovieDetails(
      int movieId, bool withImage, bool withCast) async {
    return await apisService.getMovieDetails(movieId: movieId);
  }

  @override
  Future<Either<String, List<SimilarMovieModel>>> getMovieSimilar(
      int movieId) async {
    return await apisService.getMovieSimilar(movieId);
  }

  @override
  Future<bool> isMovieFavourite(String token, String movieId) async {
    return await apisService.isMovieFavorite(token, movieId);
  }

  @override
  Future<String> removeMovie(String token, String movieId) async {
    return await apisService.removeMovie(token, movieId);
  }
}
