import 'dart:convert';

import 'package:flutter/material.dart';
import 'package:injectable/injectable.dart';
import 'package:movie/domain/entity/profile_entity.dart';
import 'package:movie/domain/use_cases/profile_usecase.dart';
import 'package:shared_preferences/shared_preferences.dart';

import '../../data/source_data_impl/history_shared_prefs_local_datasource.dart';
import '../../domain/entity/movie_entity.dart';

@injectable
class ProfileViewModel extends ChangeNotifier {
  String messageError = '';
  bool isLoading = false;
  ProfileEntity? profile;
  List<MovieEntity> listOfAllFavMovies = [];
  List<Map<String, dynamic>> movieHistory = [];
  ProfileUseCase profileUseCase;

  @factoryMethod
  ProfileViewModel({required this.profileUseCase});

  Future<void> loadProfile(String token) async {
    isLoading = true;
    notifyListeners();
    var result = await profileUseCase.getProfile(token);
    result.fold(
      (error) {
        isLoading = false;
        messageError = error;
        notifyListeners();
      },
      (data) {
        isLoading = false;
        profile = data;
        notifyListeners();
      },
    );
  }

  Future<void> loadAllFavouriteMovies(String token) async {
    isLoading = true;
    notifyListeners();
    var result = await profileUseCase.getFavouriteMovie(token);

    result.fold(
      (error) {
        isLoading = false;
        messageError = error;
        notifyListeners();
      },
      (movieData) {
        isLoading = false;
        listOfAllFavMovies = movieData;

        notifyListeners();
      },
    );
  }

  Future<void> getMovieHistory() async {
    final prefs = await SharedPreferences.getInstance();
    final history = prefs.getStringList('movie_history') ?? [];

    movieHistory = history
        .map((item) => jsonDecode(item) as Map<String, dynamic>).toList();

    notifyListeners();
  }

  Future<void> addMovieToHistory({
    required int id,
    required String title,
    required double rating,
    required String image,
  }) async {
    await History.saveMovieToHistory(
      id: id,
      title: title,
      rating: rating,
      image: image,
    );

    await getMovieHistory();
  }

  Future<String> removeAccount(String token) async {
    return await profileUseCase.removeAccount(token);
  }

  Future<String> updateProfileData(
      String token, String name, int avatarId, String phone) async {
    return await profileUseCase.updateData(token, name, avatarId, phone);
  }
}
