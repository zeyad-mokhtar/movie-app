import 'package:movie/data/models/movie_details/movie_details_model.dart';

class MovieDetailsResponse {
  late final String status;
  final String statusMessage;
  final MovieDetailsModel? movie;

  MovieDetailsResponse({
    required this.status,
    required this.statusMessage,
    required this.movie,
  });

  factory MovieDetailsResponse.fromJson(Map<String, dynamic> json) {
    final data = json['data'];
    final movieJson = data != null ? data['movie'] : null;

    return MovieDetailsResponse(
      status: json['status'] ?? '',
      statusMessage: json['status_message'] ?? '',
      movie: movieJson != null ? MovieDetailsModel.fromJson(movieJson) : null,
    );
  }}
