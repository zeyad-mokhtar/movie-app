


import 'movie_data_model.dart';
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
    final moviesJson = json['data']['movies'] as List? ?? [];

    return MovieResponse(
      status: json['status'] as String,
      statusMessage: json['status_message'] as String,
      movies: moviesJson
          .map((movie) => MovieDataModel.fromJson(movie as Map<String, dynamic>))
          .toList(),
    );
  }
}
