

import 'package:movie/data/models/Movies.dart';

class MovieResponse {
  final String status;
  final String statusMessage;
  final List<MovieDataModel> movies;

  MovieResponse({
    required this.status,
    required this.statusMessage,
    required this.movies,
  });

  factory MovieResponse.fromJson(Map<String, dynamic> json) {
    return MovieResponse(
      status: json['status'] as String,
      statusMessage: json['status_message'] as String,
      movies: (json['data']['movies'] as List)
          .map((movie) => MovieDataModel.fromJson(movie as Map<String, dynamic>))
          .toList(),
    );
  }
}