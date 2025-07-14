import '../home_tab/movie_data_model.dart';

class MovieDataWrapper {
  final int movieCount;
  final int limit;
  final int pageNumber;
  final List<MovieDataModel> movies;

  MovieDataWrapper({
    required this.movieCount,
    required this.limit,
    required this.pageNumber,
    required this.movies,
  });

  factory MovieDataWrapper.fromJson(Map<String, dynamic> json) {
    return MovieDataWrapper(
      movieCount: json['movie_count'],
      limit: json['limit'],
      pageNumber: json['page_number'],
      movies: (json['movies'] as List)
          .map((e) => MovieDataModel.fromJson(e))
          .toList(),
    );
  }
}
