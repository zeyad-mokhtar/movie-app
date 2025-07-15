import 'package:flutter/material.dart';
import 'package:movie/data/models/home_tab/movie_data_model.dart';
import 'package:movie/domain/repository_concrete/search_repository.dart';

class SearchViewModel extends ChangeNotifier {
  final SearchRepository searchRepository;

  List<MovieDataModel> movie = [];
  bool isLoading = false;
  String messageError = '';

  SearchViewModel({required this.searchRepository});

  void search(String query) async {
    isLoading = true;
    notifyListeners();

    final result = await searchRepository.search(query);

    result.fold(
      (error) {
        isLoading = false;
        messageError = error;
        notifyListeners();
      },
      (data) {
        isLoading = false;
        movie = data;
        messageError = '';
        notifyListeners();
      },
    );
  }
}
