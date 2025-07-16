import 'package:flutter/material.dart';
import 'package:movie/domain/entity/hometab_entity.dart';
import 'package:movie/domain/use_cases/search_usecase.dart';

class SearchViewModel extends ChangeNotifier {
  SearchUseCase searchUseCase;

  SearchViewModel({required this.searchUseCase});

  List<HomeTabEntity> movie = [];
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
