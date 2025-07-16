import 'package:flutter/material.dart';
import 'package:movie/data/apis_service/apis_service.dart';
import 'package:movie/data/models/home_tab/movie_data_model.dart';
import 'package:movie/domain/entity/hometab_entity.dart';
import 'package:movie/domain/use_cases/browse_usecase.dart';

class BrowseViewModel extends ChangeNotifier {
  BrowseUseCase browseUseCase;

  BrowseViewModel({required this.browseUseCase});

  bool isLoading = false;
  String errorMessage = '';
  List<HomeTabEntity> listMovieOfGenre = [];
  String currentGenre = '';

  loadMovieByGenre(String genre) async {
    if (currentGenre == genre && listMovieOfGenre.isNotEmpty) return;

    isLoading = true;
    notifyListeners();
    var result = await browseUseCase.invoke(genre);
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
