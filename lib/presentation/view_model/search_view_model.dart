import 'package:flutter/material.dart';
import 'package:injectable/injectable.dart';
import 'package:movie/domain/use_cases/search_usecase.dart';

import '../../domain/entity/movie_entity.dart';
@injectable
class SearchViewModel extends ChangeNotifier {
  SearchUseCase searchUseCase;
@factoryMethod
  SearchViewModel({required this.searchUseCase});

  List<MovieEntity> movie = [];
  bool isLoading = false;
  String messageError = '';

  void search(String query) async {
    isLoading = true;
    notifyListeners();

    final result = await searchUseCase.invoke(query);

    result.fold(
      (error) {
        isLoading = false;
        messageError = error;
        notifyListeners();
      },
      (data) {
        isLoading = false;
        movie = data;
        messageError = data.isEmpty ? 'No results found' : '';
        notifyListeners();
      },
    );
  }
}
