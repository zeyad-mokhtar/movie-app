import 'package:flutter/cupertino.dart';
import 'package:movie/domain/entity/hometab_entity.dart';

import '../../domain/use_cases/home_usecase.dart';

class HomeViewModel extends ChangeNotifier {
  HomeTabUseCase homeTabUseCase;

  HomeViewModel({required this.homeTabUseCase});

  List<HomeTabEntity> movie = [];
  List<HomeTabEntity> movieDependOnGenre = [];
  String? errorMessage;
  String? errorMessageDependOnGenre;
  bool isLoading = false;
  bool isLoadingDependOnGenre = false;
  int categoryIndex = 0;

  Future<void> getMovies() async {
    isLoading = true;
    var result = await homeTabUseCase.invoke(limit: 10, sortedBy: 'year');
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

  Future<void> getMovieDependOnGenre({String genre = ''}) async {
    isLoadingDependOnGenre = true;
    var result = await homeTabUseCase.invoke(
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
