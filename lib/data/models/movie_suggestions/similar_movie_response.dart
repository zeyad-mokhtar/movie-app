import 'package:movie/data/models/movie_suggestions/similar_movie_model.dart';
class SimilarMoviesResponse {
  final String status;
  final String statusMessage;
  final List<SimilarMovieModel> moviesSimlar;

  SimilarMoviesResponse({
    required this.status,
    required this.statusMessage,
    required this.moviesSimlar,
  });

  factory SimilarMoviesResponse.fromJson(Map<String, dynamic> json) {
    final moviesJson = json['data']?['movies'] as List<dynamic>? ?? [];

    return SimilarMoviesResponse(
      status: json['status'] ?? '',
      statusMessage: json['status_message'] ?? '',
      moviesSimlar: moviesJson
          .map((movieJson) => SimilarMovieModel.fromJson(movieJson))
          .toList(),
    );
  }

}