

import 'favourite_movie_model.dart';

class FavouriteMovieResponse {
  final String message;
  final FavouriteMovieModel data;

  FavouriteMovieResponse({
    required this.message,
    required this.data,
  });

  factory FavouriteMovieResponse.fromJson(Map<String, dynamic> json) {
    return FavouriteMovieResponse(
      message: json['message'],
      data: FavouriteMovieModel.fromJson(json['data']),
    );
  }
}