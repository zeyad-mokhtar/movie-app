import 'package:flutter/material.dart';
import 'package:movie/data/apis_service/apis_service.dart';
import 'package:movie/data/models/home_tab/movie_data_model.dart';

class BrowseViewModel extends ChangeNotifier {
  bool isLoading = false;
  String errorMessage = '';
  List<MovieDataModel> listMovieOfGenre = [];
String  currentGenre='';
  loadMovieByGenre(String genre) async {
    if(currentGenre==genre&&listMovieOfGenre.isNotEmpty)return;

    isLoading = true;
    notifyListeners();
    var result = await ApisService.getMovie(genre: genre);
    result.fold(
      (error) {
        isLoading = false;
        errorMessage = error;
        notifyListeners();
      },
      (movieGenre) {
        isLoading = false;
        listMovieOfGenre = movieGenre;
        currentGenre = genre;
        notifyListeners();
      },
    );
  }
}
