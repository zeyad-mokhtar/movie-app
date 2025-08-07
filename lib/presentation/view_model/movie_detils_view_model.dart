import 'package:flutter/material.dart';
import 'package:injectable/injectable.dart';
import 'package:movie/data/models/movie_details/movie_details_model.dart';
import 'package:movie/domain/use_cases/moviedetails_usecase.dart';

import '../../data/models/favourite_model/favourite_movie_model.dart';
import '../../domain/entity/movie_entity.dart';
@injectable
class MovieDetailsViewModel extends ChangeNotifier {
  bool isLoading = false;
  String errorMessage = '';
  MovieDetailsModel? movie;
  String errorMessageOfSimilarMovie = '';
  List<MovieEntity> movieSimilarList = [];
  MovieEntity? movieFavouriteData;
MovieDetailsUseCase movieDetailsUseCase;
@factoryMethod
 MovieDetailsViewModel({required this.movieDetailsUseCase});
  Future<void> loadMovieDetails(int movieId) async {
    isLoading = true;
    var result = await movieDetailsUseCase.getMovieDetails (
       movieId,true,  true);
    result.fold(
      (error) {
        isLoading = false;

        errorMessage = error;
        notifyListeners();
      },
      (r) {
        isLoading = false;
        movie = r;
        notifyListeners();
      },
    );
  }

  Future<void> loadMovieSuggestions(int movieId) async {
    var result = await
    movieDetailsUseCase.getMovieSimilar(movieId);
    result.fold(
      (error) {
        errorMessageOfSimilarMovie = error;
        notifyListeners();
      },
      (movieSimilar) {
        movieSimilarList = movieSimilar;
        notifyListeners();
      },
    );
  }

  Future<void> addMovie(String token, FavouriteMovieModel movieRequest) async {
    final result = await movieDetailsUseCase.addMovieToWishList(token, movieRequest);

    result.fold(
      (error) {
        errorMessage = error;
        notifyListeners();
      },
      (data) {
        movieFavouriteData = data;
        notifyListeners();
      },
    );
  }

  Future<String> deleteMovie(String token, String movieId) async {
     return  await  movieDetailsUseCase.removeMovie(token, movieId);
  }

  Future<bool> movieIsFavourite(String token, String movieId) async {
    return await  movieDetailsUseCase.isMovieFavourite(token, movieId);
  }
}
