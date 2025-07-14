import 'dart:developer';

import 'package:flutter/material.dart';
import 'package:movie/data/apis_service/apis_service.dart';
import 'package:movie/data/models/movie_details/movie_details_model.dart';

import '../../data/models/movie_suggestions/similar_movie_model.dart';

class MovieDetailsViewModel extends ChangeNotifier {
  bool isLoading = false;
  String errorMessage = '';
  MovieDetailsModel? movie;
  String errorMessageOfSimilarMovie = '';
  List<SimilarMovieModel> movieSimilarList = [];

  loadMovieDetails(int movieId) async {
    isLoading = true;
    var result = await ApisService.getMovieDetails(
        movieId: movieId, withImage: true, withCast: true);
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

  loadMovieSuggestions(int movieId) async {
    var result = await ApisService.getMovieSimilar(movieId);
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
}
