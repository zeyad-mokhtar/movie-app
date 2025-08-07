import 'package:flutter/material.dart';
import 'package:injectable/injectable.dart';
import 'package:movie/domain/entity/movie_entity.dart';
import 'package:movie/domain/use_cases/browse_usecase.dart';

@injectable
class BrowseViewModel extends ChangeNotifier {
  BrowseUseCase browseUseCase;

  @factoryMethod
  BrowseViewModel({required this.browseUseCase});

  bool isLoading = false;
  String errorMessage = '';
  List<MovieEntity> listMovieOfGenre = [];
  String currentGenre = '';

  Future<void> loadMovieByGenre(String genre) async {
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
