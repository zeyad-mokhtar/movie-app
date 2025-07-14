import 'dart:developer';

import 'package:flutter/cupertino.dart';
import 'package:movie/data/apis_service/apis_service.dart';

import '../../data/models/home_tab/movie_data_model.dart';

class HomeViewModel extends ChangeNotifier {
  List<MovieDataModel> movie = [];
  List<MovieDataModel> movieDependOnGenre = [];
  String? errorMessage;
  String? errorMessageDependOnGenre;
  bool isLoading = false;
  bool isLoadingDependOnGenre  = false;
  int categoryIndex = 0;

  void getMovies() async {
    isLoading = true;
    var result = await ApisService.getMovie(sortedby: 'year', limit: 10);
    result.fold(
          (error) {
        isLoading = false;
        errorMessage = error;
        notifyListeners();
      },
          (movieList) {

            isLoading = false;
        movie = movieList;
        notifyListeners();
      },
    );


  }

  getMovieDependOnGenre({String genre = ''}) async {
    isLoadingDependOnGenre=true;
    var result = await ApisService.getMovie(
      limit: 30,
      genre: genre,
    );
    result.fold(
          (error) {
        isLoadingDependOnGenre = false;
        errorMessageDependOnGenre = error;
        notifyListeners();
      },
          (listMoviesDependOnGenre) {

        isLoadingDependOnGenre = false;
        movieDependOnGenre = listMoviesDependOnGenre;
        notifyListeners();
      },
    );

  }

  void increment() {
    categoryIndex++;
    if (categoryIndex > 19) {
      categoryIndex = 0;
    }
  }
}
